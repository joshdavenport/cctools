#!/bin/sh
# Pipes the built ccgrep into the built ccrender, over an invented transcript.
set -eu
cd "$(dirname "$0")"

home=$(mktemp -d)
trap 'rm -rf "$home"' EXIT
session=11111111-aaaa-4000-8000-000000000001
project=$home/projects/-opt-tool
mkdir -p "$project"

record() { # TIME ID BODY
    printf '{%s,"uuid":"%s","timestamp":"2026-12-20T%s.000Z","cwd":"/opt/tool","sessionId":"%s"}\n' "$3" "$2" "$1" "$session"
}
{
    record 14:02:00 3f9a1c2e-1 '"type":"user","message":{"content":"fix the parser"},"origin":{"kind":"human"}'
    record 14:03:00 b01d77aa-2 '"type":"assistant","message":{"id":"msg_1","model":"claude-opus-5-6","content":[{"type":"text","text":"The parser is fixed."}],"usage":{"input_tokens":212000}}'
    record 14:04:00 c0ffee00-3 '"type":"user","message":{"content":"thanks"},"origin":{"kind":"human"}'
} >"$project/$session.jsonl"

# Each step gets only the environment named here, so the caller's settings can't change the output.
ccgrep() { env -i TZ=UTC CLAUDE_CONFIG_DIR="$home" bin/ccgrep "$@"; }
ccrender() { env -i TZ=UTC COLUMNS=60 bin/ccrender "$@"; }

check() { # EXPECTED ACTUAL
    [ "$1" = "$2" ] && return
    printf 'test-pipe: expected:\n%s\n\ngot:\n%s\n' "$1" "$2" >&2
    exit 1
}

title='━━ /opt/tool · 20 Dec 2026 · session 11111111 ━━━━━━━━━━━━━━'
found="$title

You  14:02  3f9a1c2e
  fix the parser

Claude  14:03  b01d77aa  opus-5-6  212k tokens
  The parser is fixed."

check "$found" "$(ccgrep --json parser | ccrender)"

# The message ID it prints finds the message again.
id=$(ccgrep --json fixed | ccrender | awk '/^Claude/ { print $3 }')
check "$title

Claude  14:03  b01d77aa  opus-5-6  212k tokens
  The parser is fixed." "$(ccgrep --json --id "$id" | ccrender)"

# Only on macOS can ccgrep tell what reads its output, and switch to JSON by itself.
if [ "$(uname)" = Darwin ]; then
    check "$found" "$(ccgrep parser | ccrender)"
fi

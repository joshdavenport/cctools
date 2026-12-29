# ccgrep

grep for Claude Code transcripts. Run it from any directory: it always searches
`~/.claude/projects` (or `$CLAUDE_CONFIG_DIR/projects`).

```sh
ccgrep -i 'rate limit' --since 1w           # what you and Claude said
ccgrep -d . -t tool-use 'git push'          # commands Claude ran in this project
ccgrep -C1 -t default,tool-result 'ENOENT'  # with the message either side
```

Headers and `-o` lines carry a short message ID, which fetches that message again:

```sh
ccgrep --id 3f9a1c2e         # its text, whatever its type
ccgrep --id 3f9a1c2e --json  # its original JSONL record
```

`--expand` adds the rest of a matching reply, with its tool calls and their results, or
the call behind a tool result. `--session` alone prints a whole conversation:

```sh
ccgrep --id 3f9a1c2e --expand
ccgrep --session 3f9a1c2e -t default,tool-use
```

Results read like a conversation: oldest first, with the most recently active session last. `--head`
and `--tail` keep the matches at one end, and `--reverse` prints newest first:

```sh
ccgrep --session 3f9a1c2e --tail 3            # the last 3 messages
ccgrep --session 3f9a1c2e --tail 3 --reverse  # the first 3, newest of them first
ccgrep -i 'rate limit' --reverse --head 5     # the last 5 matches, newest first
```

## Reading the results

Pipe into [ccrender](../ccrender/README.md) for formatted text, highlighted code, and tool results
under their calls:

```sh
ccgrep --id 3f9a1c2e --expand | ccrender                               # one message, with its tools
ccgrep --session 3f9a1c2e | ccrender                                   # a conversation
ccgrep --session 3f9a1c2e -t default,tool-use,tool-result | ccrender   # with tool calls and results
ccgrep --session 3f9a1c2e -t tool-use | ccrender                       # only the tool calls
ccgrep --session 3f9a1c2e -t system | ccrender                         # the system prompt
ccgrep -d . -lw 'test|lint' | xargs ccrender                           # every session here that mentions either
```

ccgrep prints JSONL when ccrender is reading its output. It can only tell on macOS, so add `--json`
elsewhere, except with `-l`.

## Differences from grep

`ccgrep --help` describes the options. The main differences:

- The unit is a message, not a line. Matching, `-A`/`-B`/`-C` and `-c` all count messages.
- `--head` and `--tail` replace `-m`, and count across all sessions instead of in each.
- Only text that people and Claude wrote is searched, unless `-t` says otherwise.
- A system prompt is found again only if it changed. Claude Code writes it several times per session.
- Subagents and the session running the command are skipped, unless asked for.
- A mistyped filter exits 2 instead of looking like "no matches".

There is no index. Each search reads every transcript in parallel, looks for a literal the
pattern requires in the raw bytes, and decodes JSON only for records that contain it.

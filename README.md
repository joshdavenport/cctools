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

`ccgrep --help` describes the options. The main differences from grep:

- The unit is a message, not a line. Matching, `-A`/`-B`/`-C`, `-m` and `-c` all count messages.
- Only text that people and Claude wrote is searched, unless `-t` says otherwise.
- Subagents and the session running the command are skipped, unless asked for.
- A mistyped filter exits 2 instead of looking like "no matches".

There is no index. Each search reads every transcript in parallel, looks for a literal the
pattern requires in the raw bytes, and decodes JSON only for records that contain it.

## Working on it

Needs [just](https://just.systems) (`brew install just`).

```sh
just verify      # typecheck, lint and test
just test since  # only tests whose name contains "since"
just install     # build and copy to ~/.local/bin
```

`just` lists the rest.

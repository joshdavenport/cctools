# ccgrep

grep for Claude Code transcripts. Run it from any directory: it always searches
`~/.claude/projects` (or `$CLAUDE_CONFIG_DIR/projects`).

```sh
ccgrep -i 'rate limit' --since 1w           # what you and Claude said
ccgrep -d . -t tool-use 'git push'          # commands Claude ran in this project
ccgrep -C1 -t default,tool-result 'ENOENT'  # with the message either side
```

`ccgrep --help` describes the options. The main differences from grep:

- The unit is a message, not a line. Matching, `-A`/`-B`/`-C`, `-m` and `-c` all count messages.
- Only text that people and Claude wrote is searched, unless `-t` says otherwise.
- Subagents and the session running the command are skipped, unless asked for.
- A mistyped filter exits 2 instead of looking like "no matches".

There is no index. Each search reads every transcript in parallel, looks for a literal the
pattern requires in the raw bytes, and decodes JSON only for records that contain it.

## Working on it

```sh
blood check && blood test
blood build ccgrep.main -o ./ccgrep --opt 3 && install -m 755 ccgrep ~/.local/bin/ccgrep
```

# cctools

Command-line tools for Claude Code transcripts, written in [Blood](https://github.com/anomalyco/blood).

- [ccgrep](ccgrep/README.md) searches them, much as grep would.
- [ccrender](ccrender/README.md) prints them for reading, or saves them as Markdown or HTML.

```sh
ccgrep -i 'rate limit' --since 1w                     # what you and Claude said about rate limits this week
ccgrep --session 3f9a1c2e | ccrender                  # read one of those conversations
ccgrep --session 3f9a1c2e | ccrender -o session.html  # save it as a page
```

The two work together by themselves on macOS. On other systems, add `--json` to a ccgrep command that
pipes into ccrender.

## Installing

You need Blood 0.0.19 and [just](https://just.systems) (`brew install just`).

```sh
blood pkg fetch  # download dependencies, once per clone
just install     # build both, and copy them to ~/.local/bin
```

## Working on it

```sh
just verify      # typecheck, lint and test
just test since  # only tests whose name contains "since"
```

A pull request needs `just verify` to pass on both Linux and macOS. CI runs it on Linux. A maintainer
runs it on a Mac with `just signoff`, which records the result on the pushed commit.

`just` lists the rest. Each tool has its own folder, which is also a Blood package. They share two
more packages: `transcript` knows the format of a transcript, and `options` reads a command line.

## License

[MIT](LICENSE)

# cctools

Command-line tools for Claude Code transcripts, written in [Blood](https://github.com/anomalyco/blood).

- [ccgrep](ccgrep/README.md) searches them, much as grep would.

```sh
ccgrep -i 'rate limit' --since 1w  # what you and Claude said about rate limits this week
```

## Installing

You need Blood 0.0.19 and [just](https://just.systems) (`brew install just`).

```sh
blood pkg fetch  # download dependencies, once per clone
just install     # build, and copy to ~/.local/bin
```

## Working on it

```sh
just verify      # typecheck, lint and test
just test since  # only tests whose name contains "since"
```

`just` lists the rest. Each tool has its own folder, which is also a Blood package. `transcript` is a package for them to share: it knows the format of a transcript.

## License

[MIT](LICENSE)

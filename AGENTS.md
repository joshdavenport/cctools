This is a Blood workspace (`workspace.blood`). Each tool is a package in its own folder (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.

Use the `just` recipes instead of calling `blood` for these; `just` lists them all.

- Run `just check` very frequently, after every small edit. It runs `blood check`, which catches syntax, type and borrow checker errors and is optimized to be _extremely fast_.
- `just test 'some words'` runs only the tests whose name contains that text.
- `just verify` (typecheck, lint, all tests, and both built tools piped together) before committing.
- `just signoff` after every push to a pull request's branch, and before opening one. It runs `just verify` on a clean checkout of the pushed commit and records the result on GitHub as `verify-macos`, which `main` requires.
  - The status belongs to that one commit, so another push needs another signoff.
  - Never post `verify-macos` any other way. If signoff fails, fix the cause, push and run it again; if it can't run, tell the user.
  - It runs the branch's code on this Mac, so for a pull request from a fork, ask the user first.
- `just install` replaces the `ccgrep` and `ccrender` on the user's PATH, so run it only when asked.

## Organisation

- Tools never import each other. Code that two tools need goes in a shared package; until then it stays in the tool that uses it.
- `transcript` is that package for what a transcript record holds, and `options` for reading a command line. The tools' tests cover them; they have none of their own.
- Test each tool through its command line: arguments and files in; stdout, stderr and exit code out.
- Each tool has its own README. The one at the root introduces them all.

## Agent skills

### Issue tracker

Issues and specs live in GitHub Issues on `joshdavenport/cctools`, through the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

The five default roles, each label named after its role. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` and `docs/adr/` at the root, shared by every tool. See `docs/agents/domain.md`. Before writing on-screen text, read its Labels section.

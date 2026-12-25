This is a Blood workspace (`workspace.blood`). Each tool is a package in its own folder (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.

Use the `just` recipes instead of calling `blood` for these; `just` lists them all.

- Run `just check` very frequently, after every small edit. It runs `blood check`, which catches syntax, type and borrow checker errors and is optimized to be _extremely fast_.
- `just test 'some words'` runs only the tests whose name contains that text.
- `just verify` (typecheck, lint, all tests) before committing.
- `just install` replaces the `ccgrep` on the user's PATH, so run it only when asked.

## Organisation

- Tools never import each other. Code that two tools need goes in a shared package; until then it stays in the tool that uses it.
- Test each tool through its command line: arguments and files in; stdout, stderr and exit code out.
- Each tool has its own README. The one at the root introduces them all.

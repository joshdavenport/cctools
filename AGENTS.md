This is a Blood package (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.

Use the `just` recipes instead of calling `blood` for these; `just` lists them all.

- `just check` after each edit, and `just test 'some words'` to run only the tests whose name contains that text.
- `just verify` (typecheck, lint, all tests) before committing.
- `just install` replaces the `ccgrep` on the user's PATH, so run it only when asked.

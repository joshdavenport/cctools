# Domain Docs

How the engineering skills should consume this repo's domain documentation when exploring the codebase.

## Before exploring, read these

- **`GLOSSARY.md`** at the repo root, or
- **`GLOSSARY-MAP.md`** at the repo root if it exists: it points at one `GLOSSARY.md` per context. Read each one relevant to the topic.
- **`docs/adr/`**: read ADRs that touch the area you're about to work in. In multi-context repos, also check `src/<context>/docs/adr/` for context-scoped decisions.

If any of these files don't exist, **proceed silently**. Don't flag their absence; don't suggest creating them upfront. The `/domain-modeling` skill (reached via `/grill-with-docs` and `/improve-codebase-architecture`) creates them lazily when terms or decisions actually get resolved.

## File structure

This is a single-context repo. Every tool shares one glossary and one set of ADRs:

```
/
├── GLOSSARY.md
├── docs/adr/
└── <tool>/        ← one package per tool, e.g. ccgrep/
```

Terms used by only one tool go under a heading for that tool in `GLOSSARY.md`. Split into per-tool glossaries, with a `GLOSSARY-MAP.md`, only when two tools need the same word to mean different things.

## Use the glossary's vocabulary

When your output names a domain concept (in an issue title, a refactor proposal, a hypothesis, a test name), use the term as defined in `GLOSSARY.md`. Don't drift to synonyms the glossary explicitly avoids.

If the concept you need isn't in the glossary yet, that's a signal: either you're inventing language the project doesn't use (reconsider) or there's a real gap (note it for `/domain-modeling`).

## Flag ADR conflicts

If your output contradicts an existing ADR, surface it explicitly rather than silently overriding:

> _Contradicts ADR-0007 (event-sourced orders), but worth reopening because…_

## Labels

A glossary term may carry a **label**, its `_Shown as_` line: the word the UI shows users in
place of the term, chosen to be familiar to them rather than precise. The term stays the name
for the concept everywhere else.

- On-screen text uses the label. Code identifiers, test titles, issues and developer docs use
  the term.
- Put a label under an identifier named after its term (`deadLetter: { label: 'Failed' }`).
  Where no such identifier is near, as in a sentence of copy, mark the text with a
  `Glossary Term: <Term>` comment.
- On-screen text writes terms and labels in sentence case: "3 failed deliveries", "blocking
  composition warnings". Capitalise one only where it stands alone as a name or status: a page,
  tab or heading, or a badge such as "Failed" or "Partial". Capitals for terms belong to our own
  writing: sessions, docs and code.
- A label only has to be clear on the screen it appears on, so it may be a generic word, and
  two terms may share one.
- A term's `_Avoid_` line governs our language, so a label may be one of its avoided words.
- Grep a term to find everywhere it is shown; grep a label in the glossary to find its term.
- When you write on-screen text, name each concept the way the product's users would. Where a
  term has no label and would read as jargon to them, propose one for the glossary.

# ccrender

Prints Claude Code transcripts for reading, in the terminal or as Markdown or HTML. It takes
transcript JSONL from files, or from standard input, usually from [ccgrep](../ccgrep/README.md).

```sh
ccgrep -i 'rate limit' --since 1w | ccrender       # read what a search found
ccgrep --session 3f9a1c2e | ccrender               # read a whole conversation
ccrender --show tools=short session.jsonl          # add one line for each tool call and result
ccrender --color always session.jsonl | less -R    # page through it
```

On macOS, ccgrep sees that ccrender is reading and sends it JSONL. On other systems, add `--json`
to the ccgrep command. What `ccgrep --reverse` finds stays newest first, but each reply still reads
from start to end. The [ccgrep README](../ccgrep/README.md#reading-the-results) has more examples.

From a file, ccrender shows what you and Claude wrote. From standard input it shows everything it's
given, so choose with ccgrep's `-t`. `--show` changes either. `ccrender --help` describes the options.

## Saving and sharing

The extension chooses the format:

```sh
ccgrep --session 3f9a1c2e | ccrender -o notes.md     # Markdown, ready to paste
ccgrep --session 3f9a1c2e | ccrender -o session.html # one page, which loads nothing from elsewhere
```

**Secrets aren't hidden.** A transcript can hold keys, tokens, private file contents and paths, above
all in tool calls and results. Read what you've saved before you share it. In HTML, long calls and
results start collapsed, so open those too, or use `--no-limit` to have them open already.

## Styling the HTML

`--css FILE` adds your styles after the built-in ones:

```css
:root {
  --cc-claude: #c2410c;
  --cc-width: 60rem;
}
[data-type="thinking"] { display: none }
[data-tool="Bash"] { font-size: 0.9em }
```

```sh
ccrender --css my.css -o session.html session.jsonl
```

The variables and attributes below are the supported way to restyle a page. Class names and the rest
of the markup can change at any time.

| Variable | Sets |
| --- | --- |
| `--cc-font` | font of the text |
| `--cc-font-code` | font of code, and of what tools were given and gave back |
| `--cc-size` | size of the text, which other sizes follow |
| `--cc-space` | space between paragraphs, which other spaces follow |
| `--cc-width` | the widest that the conversation gets |
| `--cc-background` | the page |
| `--cc-surface` | behind code and tools |
| `--cc-border` | lines, such as those of tables |
| `--cc-text` | color of the text |
| `--cc-dim` | thinking, and details such as times |
| `--cc-link` | links |
| `--cc-user` | the names You and Prompt |
| `--cc-claude` | the name Claude |
| `--cc-failed` | tool calls that failed |
| `--cc-keyword`, `--cc-string`, `--cc-number`, `--cc-type`, `--cc-function`, `--cc-comment` | highlighted code |
| `--cc-added`, `--cc-removed` | lines of a diff |

| Attribute | On | Value |
| --- | --- | --- |
| `data-type` | every block | `user`, `assistant`, `thinking`, `tool-use`, `tool-result`, `system` or `meta` |
| `data-tool` | each `tool-use` block | the tool's name, such as `Bash` |

A variable set on `:root` applies in light and dark mode. To set one for dark mode alone, put it in
`@media (prefers-color-scheme: dark)`. The page can't load anything, so fonts and images in your
styles have to be `data:` URLs.

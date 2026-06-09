# Import solution

`AGENTS.md` is the real file. `CLAUDE.md` is a one-line file that imports it.

```
import-solution/
├── AGENTS.md      # the one real file
└── CLAUDE.md      # contains just: @AGENTS.md
```

The whole `CLAUDE.md` is one line:

```markdown
@AGENTS.md
```

This is the option to use when you can't make a symlink, like on Windows without
Developer Mode. `CLAUDE.md` is a real second file, but it never changes. Claude Code
pulls in `AGENTS.md` at runtime. Codex reads `AGENTS.md` directly.

## How this was tested

Both agents were asked the same question in this folder. Both read the codeword from
`AGENTS.md`.

```bash
codex exec -C . -s read-only "What is the project codeword? Reply with only the codeword."
# -> AGENTS-IMPORT-OK

claude -p "What is the project codeword? Reply with only the codeword."
# -> AGENTS-IMPORT-OK
```

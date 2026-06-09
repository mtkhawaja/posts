# Symlink solution

`AGENTS.md` is the real file. `CLAUDE.md` is a symlink that points at it.

```
symlink-solution/
├── AGENTS.md      # the one real file
└── CLAUDE.md  ->  AGENTS.md
```

Make the link yourself (Linux and macOS):

```bash
ln -s AGENTS.md CLAUDE.md
```

Codex reads `AGENTS.md` on its own. Claude Code reads `CLAUDE.md`, which is the same
file. One edit updates both.

## How this was tested

Both agents were asked the same question in this folder. Both read the codeword from
`AGENTS.md`.

```bash
codex exec -C . -s read-only "What is the project codeword? Reply with only the codeword."
# -> AGENTS-SYMLINK-OK

claude -p "What is the project codeword? Reply with only the codeword."
# -> AGENTS-SYMLINK-OK
```

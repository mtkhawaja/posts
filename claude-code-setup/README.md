# Claude Code Setup

This article is a reference for my personal [Claude Code](https://docs.claude.com/en/docs/claude-code/overview) setup
on macOS. It covers the terminal, status line, usage reporting, plugins, and language servers.

I deliberately lean on plugins rather than hand-rolled MCP server configurations. A plugin is a single install that
bundles whatever skills, tools, and MCP servers it needs;

The recurring theme is selective enablement. Every plugin and LSP pushes tool definitions and instructions into the
context window, and context is the scarcest resource in any agentic session.

## Ghostty

[Ghostty](https://ghostty.org/download) is my terminal emulator of choice. It's *fast*, minimal and basically offers a sane user experience out of the box.

## Status Line with `ccstatusline`

![mtk-statusline](./images/2026-05-16-mtk-ccstatusline.png)

[`ccstatusline`](https://github.com/sirmalloc/ccstatusline) renders the bottom-of-screen status line in Claude Code:model, working directory, token usage, git branch, and so on.

It runs as the `statusLine` command and (optionally) as a hook so the line refreshes after each prompt and tool invocation.

The quickest install is via the `bunx` one-liner from the [quick start guide](https://github.com/sirmalloc/ccstatusline#-quick-start):

```shell
#!/usr/bin/env zsh

# Pulls the latest release at runtime. Configuration is written to
# $HOME/.config/ccstatusline/settings.json
bunx -y ccstatusline@latest
```

My current configuration lives in my dotfiles repository and can be dropped into
`$HOME/.config/ccstatusline/settings.json`:

- [mtkhawaja/dotfiles — ccstatusline settings.json](https://github.com/mtkhawaja/dotfiles/blob/osx/ccstatusline/.config/ccstatusline/settings.json)

## Usage Reporting with `ccusage`

[`ccusage`](https://github.com/ryoppippi/ccusage) reads the local Claude Code session logs and reports token usage and
cost. Useful for spot-checking how much a long debugging session actually consumed and for monthly retrospectives.

```shell
#!/usr/bin/env zsh

# See: https://github.com/ryoppippi/ccusage#usage

bunx ccusage@latest             # one-shot run, equivalent to the daily report
npx ccusage@latest              # daily report (default)
npx ccusage@latest daily        # daily token usage and costs
npx ccusage@latest monthly      # monthly aggregated report
npx ccusage@latest session      # per-session usage breakdown
```

## Plugins

Not all plugins should be enabled all the time. The cost of leaving every plugin enabled globally is non-trivial: each one injects skill definitions
and tool schemas into the context window even when it is not being used.

The plugins in rotation:

1. [Superpowers](https://claude.com/plugins/superpowers): Skills framework covering brainstorming, planning, TDD, debugging, code review, parallel agent dispatch, and a few dozen more. The most
   context-expensive of the set, but the one that most reshapes how a session is run. (I can not use Claude Code without it.)
2. [Frontend Design](https://claude.com/plugins/frontend-design): Skill for producing distinctive, production-grade frontend code. Enable for UI work, leave off for backend tasks.
3. [Atlassian](https://claude.com/plugins/atlassian): Jira and Confluence integration. Actually a lot more powerful than you might initially think; a ticket becomes a portable context bundle the
   agent(s) can pull in (description, acceptance criteria, threaded comments, linked issues).
4. [Playwright](https://claude.com/plugins/playwright): Browser automation. Enable when there is a frontend to drive from tests or when scraping is part of the task.
5. [Context7](https://claude.com/plugins/context7): On-demand library documentation lookup.

## Language Servers (LSPs)

Claude Code can attach to language servers via LSP plugins, giving the model access to real diagnostics, hovers, go-to-definition, and rename operations rather than relying on grep and inference
alone. The cost is the same as any other plugin: schema bytes in the context window plus a background process.

Useful enough that it is worth turning on for the relevant language and off for everything else.

See [Claude Code LSP Reference](https://code.claude.com/docs/en/plugins-reference#lsp-servers) for more details.

The pairings I use:

1. [Java jdtls-lsp plugin](https://claude.com/plugins/jdtls-lsp) backed by the
   [Eclipse JDT Language Server](https://formulae.brew.sh/formula/jdtls):
   ```shell
   #!/usr/bin/env zsh

   brew install jdtls
   ```
2. [Python pyright-lsp plugin](https://claude.com/plugins/pyright-lsp) backed by
   [Pyright](https://formulae.brew.sh/formula/pyright):
   ```shell
   #!/usr/bin/env zsh

   brew install pyright
   ```

## References

- [Claude Code Documentation](https://docs.claude.com/en/docs/claude-code/overview)
- [Claude Code Official Marketplace Plugins](https://claude.com/plugins#plugins)
- [Claude Code Plugins Reference](https://code.claude.com/docs/en/plugins-reference)
- [Ghostty](https://ghostty.org)
- [Model Context Protocol](https://modelcontextprotocol.io)
- [Superpowers Marketplace](https://github.com/obra/superpowers-marketplace)
- [Upstash Context7](https://github.com/upstash/context7)
- [ccstatusline](https://github.com/sirmalloc/ccstatusline)
- [ccusage](https://github.com/ryoppippi/ccusage)

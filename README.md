# ZSH Config

My personal ZSH and terminal configuration for macOS.

This repository contains my shell setup, aliases, completions, prompt configuration and terminal customizations that I use daily for software development.

## Features

- ZSH as primary shell
- Starship prompt with Tokyo Night styling
- Homebrew integration
- Homebrew completion support
- Git-aware prompt
- Docker-aware prompt
- PHP, Python, Go and Rust project detection
- zoxide integration
- eza integration
- ripgrep-based workflows
- WezTerm terminal configuration
- Nerd Font support (Monaspace Argon)

The setup is optimized for a modern development workflow focused on:

- PHP / Symfony
- JavaScript / Node.js
- Docker / OrbStack
- Neovim
- macOS

## Screenshot

_Add a screenshot here._

## Installation (new Mac)

```bash
git clone https://github.com/dragonito/zshconfig.git ~/zshconfig
~/zshconfig/bootstrap.sh
exec zsh
```

`bootstrap.sh` is idempotent and never removes anything:

1. installs Homebrew if missing
2. installs everything from the `Brewfile` (`brew bundle install --no-upgrade`)
3. links `~/.zshrc → ~/zshconfig/zshrc` and `~/.zshrc.d → ~/zshconfig` (existing files are moved to `*.backup-<date>`)
4. sets git defaults (`fetch.prune`, delta as pager) only if they are not set yet

## Packages (Brewfile)

All tools and apps live in the `Brewfile`.

| Command | What it does |
|---|---|
| `brew-add <name>` / `brew-add --cask <name>` | install **and** add to Brewfile |
| `brew-rm <name>` | uninstall and remove from Brewfile |
| `brew-sync` | install everything missing (never uninstalls) |
| `brew-check` | show what is missing |
| `brew-unlisted` | show installed packages not in the Brewfile (read-only) |

> ⚠️ **Never run `brew bundle cleanup`** (or `brew bundle install --cleanup`).
> It uninstalls every package that is not listed in the Brewfile – including apps like Slack, 1Password or Tunnelblick.

## Help

| Command | What it does |
|---|---|
| `zhelp [filter]` | own aliases & functions (documented via `## ` comments) |
| `zcheat [tool]` / `zcheat -i` | cheatsheet for installed tools (`tips.txt`) |
| `ztip [tool]` | random tip – also shown once a day on shell start (`ZTIP_MODE=daily\|always\|off`) |

Conventions in `*.zsh` files: `### Group` starts a group, `## Description` documents the next alias/function.
Tips go into `tips.txt` as `tool :: command :: description`.

## Included Components

### ZSH

- aliases
- environment variables
- completion configuration
- shell helpers
- development utilities

### Starship

Custom Tokyo Night inspired prompt with:

- current directory
- git branch
- git status
- PHP projects
- Python projects
- Go projects
- Rust projects
- Docker projects
- command duration
- exit status indicator

### WezTerm

- Tokyo Night theme
- Monaspace Argon
- Nerd Font fallbacks
- custom pane shortcuts
- fzf-based file opener
- macOS-specific keyboard handling

## Philosophy

This configuration intentionally focuses on:

- speed
- readability
- developer productivity

The goal is to expose useful information while keeping the prompt responsive and visually clean.

## License

Feel free to use parts of this configuration as inspiration for your own setup.

# Dotfiles

Clone this repo to `~/dotfiles`.

# Prerequisites

- [Homebrew](https://brew.sh)
- [Oh My Zsh](https://ohmyz.sh) with the
  [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions/blob/master/INSTALL.md)
  and
  [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/INSTALL.md)
  plugins
- [Tmux Plugin Manager](https://github.com/tmux-plugins/tpm)

# Config

Create a `.dotconfig` in the repo root. Set `DOTFILES_ENV` to `home` or
another environment.

```sh
export DOTFILES_ENV=home
```

# Symlinks

Symlinks are managed with [GNU Stow](https://www.gnu.org/software/stow/). From
the repo root:

```sh
brew install stow
stow vim git tmux zsh ghostty herdr
```

Then open a new shell.

# Homebrew

All packages are declared in the [Brewfile](Brewfile). Install them with:

```sh
brew bundle install --file=Brewfile
```

Verify everything is installed:

```sh
brew bundle check --file=Brewfile
```

# Git

Create a `~/.gitconfig` with that machine's identity. It overrides the shared
config, and global git changes are written to it, so it must exist:

```ini
[user]
	email = you@example.com
```

# Agents

Shared agent instructions live in [agents/AGENTS.md](agents/AGENTS.md). Create
a `~/.claude/CLAUDE.md` that imports them:

```markdown
@~/dotfiles/agents/AGENTS.md
```

Opt-in role prompts live in [agents/prompts](agents/prompts). Pass one when
starting a session:

```sh
claude --append-system-prompt "$(agent-prompt orchestrator)"
```

Skills live in [agents/skills](agents/skills). Link each into Claude Code:

```sh
ln -s ~/dotfiles/agents/skills/pr-visuals ~/.claude/skills/pr-visuals
```

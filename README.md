# Dotfiles

# Symlinks

Symlinks are managed with [GNU Stow](https://www.gnu.org/software/stow/). From
the repo root:

```sh
stow vim git tmux zsh ghostty
```

`starship` is sourced from `.dotconfig` instead of stowed.

# Config

Create a `.dotconfig` in the repo root. Set `DOTFILES_ENV` to `home` or
`weave`.

```sh
export DOTFILES_ENV=home

source $DOTFILES/starship/.starship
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

# Shell

Setup the shell as described in the zsh [README.md](zsh/README.md).

# Homebrew

All packages are declared in the [Brewfile](Brewfile). Install them with:

```sh
brew bundle install --file=Brewfile
```

Verify everything is installed:

```sh
brew bundle check --file=Brewfile
```

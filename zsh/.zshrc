export ZSH="$HOME/.oh-my-zsh"
export DOTFILES="$HOME/dotfiles"

plugins=(
	zsh-autosuggestions
	zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh
source $DOTFILES/.dotconfig
source $DOTFILES/starship/.starship
# brew strips non-HOMEBREW_ env vars before evaluating the Brewfile
export HOMEBREW_DOTFILES_ENV=$DOTFILES_ENV

# Print a shared agent prompt: claude --append-system-prompt "$(agent-prompt orchestrator)"
agent-prompt() { cat "$DOTFILES/agents/prompts/$1.md"; }
_agent_prompt() { compadd $DOTFILES/agents/prompts/*.md(:t:r); }
compdef _agent_prompt agent-prompt

# my app path
export PATH=$HOME/commands/cross:$PATH

if [[ "$(uname)" == "Darwin" ]]; then
	export PATH=$HOME/commands/mac:$PATH
fi

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.elan/bin:$PATH"

export CPLUS_INCLUDE_PATH=$CPLUS_INCLUDE_PATH:/Users/sito/atcoder/include/

export TYPST_PACKAGE_PATH=~/.local/share/typst/packages

eval "$(/opt/homebrew/bin/brew shellenv)"

# Python via uv
alias python="uv run python"
alias python3="uv run python"

# vim mode
set -o vi

alias vim="nvim"

export MANPAGER="nvim +Man!"

# shortcut
alias ll="ls -l"
alias la="ls -la"

export GOOGLE_GENERATIVE_AI_API_KEY="AQ.Ab8RN6L6_Ocy_Y_hGrQ5ZL5P4dW8zciZidT6rYEL3VDXT_eZTg"


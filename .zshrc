# my app path
export PATH=$HOME/commands/cross:$PATH

if [[ "$(uname)" == "Darwin" ]]; then
	export PATH=$HOME/commands/mac:$PATH
fi

export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.elan/bin:$PATH"

export CPLUS_INCLUDE_PATH=$CPLUS_INCLUDE_PATH:/Users/sito/atcoder/include/

eval "$(/opt/homebrew/bin/brew shellenv)"

# Python via uv
alias python="uv run python"
alias python3="uv run python"

# vim mode
set -o vi

alias vim="nvim"

# open all atcoder file in neovim
function avim() {
  vim -O main.py -c "rightbelow vsplit output.txt" -c "split input.txt" -c "wincmd t"
}

# open tmp file in neovim
# option is extension (e.g. $ tvim .md)
function tvim() {
  local ext="${1:-.txt}"
  local tmpfile=$(mktemp /tmp/tmp.XXXXXX)
  mv "$tmpfile" "${tmpfile}${ext}"
  tmpfile="${tmpfile}${ext}"
  nvim "$tmpfile"
  rm "$tmpfile"
}

export MANPAGER="nvim +Man!"


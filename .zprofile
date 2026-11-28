# History
HISTSIZE=1000000
SAVEHIST=$HISTSIZE
HISTORY_IGNORE="(ls|cd|pwd|exit|cd)*"

setopt EXTENDED_HISTORY   # Write the history file in the ":start:elapsed;command" format.
setopt INC_APPEND_HISTORY # Write to the history file immediately, not when the shell exits.
setopt HIST_REDUCE_BLANKS # Remove superfluous blanks before recording entry.
setopt HIST_FIND_NO_DUPS  # Don't display duplicates when searching history.

# Initialize Homebrew environment
HOMEBREW_PREFIX="/opt/homebrew"
command -v ${HOMEBREW_PREFIX}/bin/brew &>/dev/null && eval "$(${HOMEBREW_PREFIX}/bin/brew shellenv)"

# Add mise shims after Homebrew so login shells and their child processes
# prefer project-selected tools over Homebrew's versions.
if [[ -x "$HOME/.local/bin/mise" ]]; then
  eval "$("$HOME/.local/bin/mise" activate zsh --shims)"
elif command -v mise &>/dev/null; then
  eval "$(mise activate zsh --shims)"
fi

if command -v nvim &> /dev/null; then
  export EDITOR=nvim
else
  export EDITOR=vim
fi

source ~/.orbstack/shell/init.zsh 2>/dev/null || :

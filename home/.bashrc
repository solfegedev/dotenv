# This file can be common for regular and root user

export PATH=$HOME/bin:$HOME/.local/bin:$PATH
# TODO!!!: use
# ~/.local/bin instead of ~/bin
# ~/.local/lib instead of ~/programs
# ~/.local/share is for user data (e.g. pipenv virtualenvs...)

# If not running interactively, don't do anything
[[ "$-" != *i* ]] && return


function set_prompt {
  function __last_rc {
    local rc=$?
    if [ "$rc" != "0" ]; then
      echo "-> [$rc] "
    fi
  }
  function __git_prompt {
    local _CURR_BRANCH=$(git branch --show-current 2> /dev/null)
    if [ ! -z "$_CURR_BRANCH" ]; then
      echo " ($_CURR_BRANCH)"
    fi
  }
  _COL_GRAY='\[\033[37m\]'
  _COL_RED='\[\033[31m\]'
  _COL_GREEN='\[\033[32m\]'
  _COL_YELLOW='\[\033[33m\]'
  _COL_BLUE='\[\033[34m\]'
  _COL_MAGENTA='\[\033[35m\]'
  _COL_CYAN='\[\033[36m\]'
  _COL_BOLD='\[\033[1m\]'
  _COL_RESET='\[\033[0m\]'
  if [[ ${EUID} == 0 ]]; then
    _COL_USER=$_COL_RED    # for root
  else
    _COL_USER=$_COL_GREEN  # for regular user
  fi
  PS1="${_COL_RED}\`__last_rc\`${_COL_GRAY}\D{%H:%M:%S}${_COL_BOLD}${_COL_USER} \u@\h${_COL_BLUE} \w${_COL_YELLOW}\`__git_prompt\`${_COL_CYAN}\n\$${_COL_RESET} "
}
set_prompt


# append to the history file (don't overwrite it)
shopt -s histappend

export HISTCONTROL=ignoreboth:erasedups
export HISTSIZE=1000
export HISTFILESIZE=2000

# after each command, ensure LINES and COLUMNS are up to date
shopt -s checkwinsize

# Arrow up/down to search substring in history
bind '"\e[A": history-substring-search-backward'
bind '"\e[B": history-substring-search-forward'

# Type directory name without requiring to cd
shopt -s autocd

# Common with zsh and bash
if [ -e ~/.bash_zsh_common ]; then
  source ~/.bash_zsh_common
fi

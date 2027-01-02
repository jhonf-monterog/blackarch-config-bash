# shellcheck shell=bash
# colors. Without a terminal (a script, cron, "ssh HOST COMMAND") there are none, and tput
# says so on each line: nothing of that is shown
{
  blue="$(tput bold; tput setaf 4)"
  cyan="$(tput bold; tput setaf 6)"
  if [ "$(tput colors || echo 0)" -ge 16 ]; then
    darkgrey="$(tput setaf 8)"
  else
    darkgrey="$(tput bold ; tput setaf 0)"
  fi
  nc="$(tput sgr0)"
} 2>/dev/null

# exports
# added to the PATH of /etc/profile, not in its place; a shell inside another one
# already has them
case ":$PATH:" in
  *":$HOME/bin:"*) ;;
  *) export PATH="$HOME/bin:$PATH:/usr/bin/core_perl" ;;
esac

if [[ $EUID -eq 0 ]]; then
  PS1="\[$blue\][ \[$cyan\]\H \[$darkgrey\]\w\[$darkgrey\] \[$blue\]]\\[$darkgrey\]# \[$nc\]"
else
  PS1="\[$blue\][ \[$cyan\]\H \[$darkgrey\]\w\[$darkgrey\] \[$blue\]]\\[$cyan\]\$ \[$nc\]"
fi

case $- in *i*)
  if [ "${TERM:-dumb}" != dumb ]; then
    _ba_prompt_sp() { printf '\e[7m%%\e[m%*s\r' "$(( ${COLUMNS:-80} - 1 ))" ''; }
    case " ${PROMPT_COMMAND[*]} " in
      *" _ba_prompt_sp "*) ;;
      *) PROMPT_COMMAND+=(_ba_prompt_sp) ;;
    esac
  fi

  if [ -z "${BASH_COMPLETION_VERSINFO:-}" ] && [ -r /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  fi
;; esac

export LD_PRELOAD=""
export EDITOR="vim"

# alias
alias ls="ls --color=auto"
alias grep="grep --color=auto"
alias vi="vim"
alias shred="shred -zf"
alias wget="wget -U 'noleak'"
alias curl="curl --user-agent 'noleak'"

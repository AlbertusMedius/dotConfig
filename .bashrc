#
# ~/.bashrc
#
complete -cf sudo
# If not running interactively, don't do anything
[[ $- != *i* ]] && return

#load bash aliases
source '/home/cableferret/.bash_aliases'

#set root terminal prompt
PS1="Stealing souls in \w> "

#set alphabetical history search
bind ' "\e[A": history-search-backward'
bind ' "\e[B": history-search-forward'

#set bash vimkeys
set -o vi

# kdesrc-build #################################################################

## Add kdesrc-build to PATH


## Autocomplete for kdesrc-run
function _comp_kdesrc_run
{
  local cur
  COMPREPLY=()
  cur="${COMP_WORDS[COMP_CWORD]}"

  # Complete only the first argument
  if [[ $COMP_CWORD != 1 ]]; then
    return 0
  fi

  # Retrieve build modules through kdesrc-run
  # If the exit status indicates failure, set the wordlist empty to avoid
  # unrelated messages.
  local modules
  if ! modules=$(kdesrc-run --list-installed);
  then
      modules=""
  fi

  # Return completions that match the current word
  COMPREPLY=( $(compgen -W "${modules}" -- "$cur") )

  return 0
}

## Register autocomplete function
complete -o nospace -F _comp_kdesrc_run kdesrc-run

################################################################################

set -o history
set -o histexpand
set -H
eval "$(thefuck --alias)"

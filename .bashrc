# START Debian defaults

# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
# shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
#[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    #alias grep='grep --color=auto'
    #alias fgrep='fgrep --color=auto'
    #alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
#alias ll='ls -l'
#alias la='ls -A'
#alias l='ls -CF'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# END Debian defaults

# ble.sh - Alternative to readline (line editor)
# Has shift selection, interactive menus, sensible multiline editing
# (readline doesn't allow you to erase lines).
# Cutting selection (if any) instead of whole line with Alt+X is also possible.
# With that said, shift selection is not available elsewhere,
# you can exit multiline with Ctrl+C or edit in a editor with Ctrl+X Ctrl+E.
# Tmux's copy mode is an alternative for universal shift selection.
# Workaround further down needed to close hstr with Ctrl+C
# 
# source -- ~/.local/share/blesh/ble.sh

# HSTR - Better Ctrl+R history search
if command -v hstr > /dev/null; then
	# START HSTR default config
	alias hh=hstr                    # hh to be alias for hstr
	export HSTR_CONFIG=hicolor       # get more colors
	shopt -s histappend              # append new history items to .bash_history
	export HISTCONTROL=ignorespace   # leading space hides commands from history
	export HISTFILESIZE=10000        # increase history file size (default is 500)
	export HISTSIZE=${HISTFILESIZE}  # increase history size (default is 500)
	# ensure synchronization between bash memory and history file
	export PROMPT_COMMAND="history -a; history -n; ${PROMPT_COMMAND}"
	function hstrnotiocsti {
	    { READLINE_LINE="$( { </dev/tty hstr ${READLINE_LINE}; } 2>&1 1>&3 3>&- )"; } 3>&1;
	    READLINE_POINT=${#READLINE_LINE}
	}
	# if this is interactive shell, then bind hstr to Ctrl-r (for Vi mode check doc)
	if [[ $- =~ .*i.* ]]; then bind -x '"\C-r": "hstrnotiocsti"'; fi
	export HSTR_TIOCSTI=n
	# END HSTR default config

	# Workaround for closing hstr with Ctrl+C in ble.sh
	if command -v bleopt > /dev/null; then
		function hstrnotiocsti {
		    local saved
		    saved=$(stty -g </dev/tty)
		    stty isig intr '^C' </dev/tty
		    { READLINE_LINE="$( { </dev/tty hstr ${READLINE_LINE}; } 2>&1 1>&3 3>&- )"; } 3>&1
		    stty "$saved" </dev/tty
		    READLINE_POINT=${#READLINE_LINE}
		}
	fi
elif command -v fzf > /dev/null; then
	# fzf keyboard bindings, e.g. Ctrl+R history search
	# If you prefer fzf over hstr
	source /usr/share/doc/fzf/examples/key-bindings.bash
fi

# Terminal title with command first to easier differentiate tabs after truncation
if command -v bleopt > /dev/null; then
    blehook PRECMD+='printf "\e]0;%s@%s: %s\a" "$USER" "${HOSTNAME%%.*}" "${PWD/#$HOME/~}"'
    blehook PREEXEC+='printf "\e]0;%s - %s@%s\a" "$1" "$USER" "${HOSTNAME%%.*}"'
else
    PROMPT_COMMAND='printf "\e]0;%s@%s: %s\a" "$USER" "${HOSTNAME%%.*}" "${PWD/#$HOME/~}"'
    # trap '[[ $BASH_COMMAND != "$PROMPT_COMMAND" ]] && printf "\e]0;%s - %s@%s\a" "$BASH_COMMAND" "$USER" "${HOSTNAME%%.*}"' DEBUG

	# Only show actual programs and not functions (e.g. _copy_to_clipboard) and builtins
    trap '_title_preexec' DEBUG
    _title_preexec() {
        [ "$BASH_COMMAND" == "$PROMPT_COMMAND" ] && return
        local cmd=${BASH_COMMAND%% *}
        case $(type -t -- "$cmd" 2>/dev/null) in (file|alias)
             printf '\e]0;%s - %s@%s\a' "$BASH_COMMAND" "$USER" "${HOSTNAME%%.*}"
             ;;
        esac
    }
    trap '_title_preexec' DEBUG
fi

# less settings:
# - R = coloring
# - F = quit if one screen
export LESS='-RF --incsearch'
if [ -n "$TMUX" ]; then
	export LESS="$LESS --mouse --wheel-lines 5"
fi

# Text editor that (unlike nano):
# - Integrates with the system clipboard
# - Accepts input from pipe
if command -v micro > /dev/null; then
	export EDITOR=micro
	export VISUAL=micro
fi
# If you prefer nano you can pipe input using: ls | nano -

# Alt+X to cut command line to both killring and clipboard
# Alt+K to kill whole line
# Use Ctrl+C to terminate line without copying
# Does not work in less/man. Instead you can use tmux's copy mode.
if command -v xclip > /dev/null; then
	_copy_to_clipboard() {
	    if [ -n "$READLINE_LINE" ]; then
	        printf %s "$READLINE_LINE" | xclip -r -selection clipboard
	    fi
	}

	# I would like to have Ctrl+U as kill-whole-line,
	# but any binding to Ctrl+U will cause the same
	# to stop working in less. See '^U' in: man less
	bind -x '"\C-x\C-k": _copy_to_clipboard'
	bind    '"\C-x\C-w": kill-whole-line'
	bind    '"\ex": "\C-x\C-k\C-x\C-w"'
fi

# Ctrl+W to delete words by separator characters and not just whitespace
# Alt+Backspace does this by default, but doesn't work in tmux command prompt
stty werase undef # Stops tty from overriding C-w as unix-word-rubout
bind '"\C-w": backward-kill-word'

# Welcome message for tmux
if [ -n "$TMUX" ] && [ -z "$_hide_help" ]; then
	printf "F1: Help\n"
	printf "You can hide this message by launching: tmux new-session -e _hide_help=1\n"
fi

# TL;DR: Use Ctrl+C to copy and Ctrl+Shift+V to paste.
# 
# Programs that have their own keyboard handling may have their own Ctrl+V support,
# like micro. But 99.9% of the time they do not. Notably, Ctrl+V paste does not
# work in less and man. 
# 
# You are better off using Ctrl+Shift+V all the time, as it works consistently
# from terminal emulators, even in programs that handle Ctrl+V.
#
# Micro and tmux can bind Ctrl+C to copy to clipboard. Ctrl+Shift+C
# does not work because it is captured by the terminal emulator.
# 
# Keyboard selection is available through tmux's copy mode.
#
# _paste_from_clipboard() {
# 	local t
# 	t="$(xclip -o -selection clipboard)"
# 
# 	if [ -n "$t" ]; then
# 		READLINE_LINE="${READLINE_LINE:0:READLINE_POINT}${t}${READLINE_LINE:READLINE_POINT}"
# 		READLINE_POINT=$((READLINE_POINT + ${#t}))
# 	fi
# }
# bind -x '"\ev": _paste_from_clipboard'
# 
# # stty lnext undef:
# #  - Remove the default Ctrl+V binding to 'Literal next' from tty
# # -ixon:
# #  - Disable Ctrl+S/Ctrl+Q pause/resume output
# #  - Ctrl+Q can still be used for quoted-insert
# stty lnext undef -ixon
# bind -x '"\C-v": _paste_from_clipboard'

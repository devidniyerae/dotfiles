# ~/.bashrc — Daniel's shell setup

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# History: bigger, shared, no duplicates
HISTCONTROL=ignoreboth:erasedups
HISTSIZE=5000
HISTFILESIZE=10000
shopt -s histappend
PROMPT_COMMAND="history -a; history -n; ${PROMPT_COMMAND}"

# Check window size after each command
shopt -s checkwinsize

# Prompt with git branch
parse_git_branch() {
    git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}
PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[33m\]$(parse_git_branch)\[\033[00m\]\$ '

# Colors for ls/grep
if [ -x /usr/bin/dircolors ]; then
    eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
fi

# Everyday aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -20'
alias ports='ss -tulnp'
alias myip='curl -s ifconfig.me; echo'

# Editor
export EDITOR=vim
export VISUAL=vim

# Local bin
export PATH="$HOME/.local/bin:$PATH"

# Load local overrides if present (machine-specific, not in git)
[ -f ~/.bashrc.local ] && . ~/.bashrc.local

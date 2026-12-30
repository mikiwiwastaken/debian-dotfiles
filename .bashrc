#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export EDITOR="vim"
export VISUAL="vim"

export PATH="$HOME/.npm-global/bin:$PATH"

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

alias ls='ls --color=auto --group-directories-first'
alias ll='ls -la --color=auto --group-directories-first'
alias la='ls -a --color=auto --group-directories-first'
alias lh='ls -lh --color=auto --group-directories-first'
alias ld='ls -d */ --color=auto'
alias lt='ls -lt --color=auto --group-directories-first'
alias lk='ls -lS --color=auto --group-directories-first'
alias grep='grep --color=auto'

alias gs='git status --short --branch'
alias ga='git add'
alias gaa='git add --all'
alias gd='git diff'
alias gds='git diff --staged'
alias gc='git commit'
alias gca='git commit --amend'
alias gb='git branch'
alias gsw='git switch'
alias gnew='git switch -c'
alias glog='git log --oneline --decorate --graph'
alias gloga='git log --oneline --decorate --graph --all'
alias gp='git push'
alias gpl='git pull --ff-only'
alias gf='git fetch'

PS1='[\u@\h \W]\$ '

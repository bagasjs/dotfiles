#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'

git_branch_color() {
    branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || return

    if [ -n "$(git status -s 2>/dev/null)" ]; then
        # Dirty → RED
        color="\e[38;5;196m"
        message="has changes"
    else
        # Clean → BLUE
        color="\e[38;5;39m"
        message="clean"
    fi

    printf "%b(%s) [%s]\e[0m" "$color" "$branch" "$message"
}
PS1='\[\e[38;5;39m\]\u\[\e[0m\]@\[\e[38;5;214m\]\h\[\e[0m\] in \[\e[38;5;82m\]\w\[\e[0m\] $(git_branch_color)\n❯ '
# PS1='\[\e[38;5;39m\]\u\[\e[0m\]@\[\e[38;5;214m\]\h\[\e[0m\] in \[\e[38;5;82m\]\w\[\e[0m\] \[\e[38;5;196m\]$(git rev-parse --abbrev-ref HEAD 2>/dev/null | sed "s/.*/(&)/")\[\e[0m\]\n❯ '

export PATH="$PATH:$HOME/data/bin"

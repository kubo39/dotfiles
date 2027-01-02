# Interactive Bash only
[[ $- == *i* ]] || return

# History and shell options
HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=10000
HISTTIMEFORMAT='%F %T '
shopt -s histappend checkwinsize

if [[ -x /usr/bin/lesspipe ]]; then
    eval "$(SHELL=/bin/sh lesspipe)"
fi

# Aliases
if [[ -x /usr/bin/dircolors ]]; then
    if [[ -r ~/.dircolors ]]; then
        eval "$(dircolors -b ~/.dircolors)"
    else
        eval "$(dircolors -b)"
    fi
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

alias codex='codex --no-alt-screen'


if [[ -f ~/.bash_aliases ]]; then
    source ~/.bash_aliases
fi

if command -v colordiff >/dev/null; then
    alias diff='colordiff -u'
fi

# Completion
if [[ -f ~/git-completion.bash ]]; then
    source ~/git-completion.bash
fi

if ! shopt -oq posix; then
    if [[ -f /usr/share/bash-completion/bash_completion ]]; then
        source /usr/share/bash-completion/bash_completion
    elif [[ -f /etc/bash_completion ]]; then
        source /etc/bash_completion
    fi
fi

# Prompt
if [[ -z ${debian_chroot:-} && -r /etc/debian_chroot ]]; then
    debian_chroot=$(</etc/debian_chroot)
fi

git_prompt=''
if declare -F __git_ps1 >/dev/null; then
    git_prompt="\$(__git_ps1)"
fi

case "$TERM" in
    xterm-color|*-256color)
        PS1="( ՞ਊ ՞) ${debian_chroot:+($debian_chroot)}:\[\e[01;34m\]\w\[\e[33m\]${git_prompt}\[\e[00m\] \$ "
        ;;
    *)
        PS1="( ՞ਊ ՞) ${debian_chroot:+($debian_chroot)}:\w${git_prompt} \$ "
        ;;
esac
unset git_prompt

# Share one ssh-agent across shells
SSH_AGENT_ENV="$HOME/.ssh/agent-env"
if [[ -r $SSH_AGENT_ENV ]]; then
    source "$SSH_AGENT_ENV" >/dev/null
fi

if [[ ! -S ${SSH_AUTH_SOCK:-} ]] || ! kill -0 "${SSH_AGENT_PID:-}" 2>/dev/null; then
    if command -v ssh-agent >/dev/null && (umask 077 && mkdir -p "$HOME/.ssh"); then
        if (umask 077 && ssh-agent -s >"$SSH_AGENT_ENV"); then
            source "$SSH_AGENT_ENV" >/dev/null
        fi
    fi
fi

# Tool integrations
if command -v mise >/dev/null; then
    eval "$(mise activate bash)"
fi

if command -v fzf >/dev/null; then
    eval "$(fzf --bash)"
fi

if command -v zoxide >/dev/null; then
    eval "$(zoxide init bash)"
fi

# Cheat sheet topics
_cheat_topics() {
    local topic
    COMPREPLY=()
    while IFS= read -r topic; do
        [[ $topic == "${COMP_WORDS[COMP_CWORD]}"* ]] && COMPREPLY+=("$topic")
    done < <(cheat -l)
}
complete -F _cheat_topics cheat

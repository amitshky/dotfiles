#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

export TERMINAL="st"
export EDITOR="nvim"
export VISUAL="nvim"
export BROWSER="firefox"

export PATH="$PATH:$HOME/.cargo/bin/:/sbin/:$HOME/.local/bin:$HOME/.local/scripts:$HOME/.local/programs/webots/"

# enable bat to colorize man pages
# export MANPAGER="sh -c 'awk '\''{ gsub(/\x1B\[[0-9;]*m/, \"\", \$0); gsub(/.\x08/, \"\", \$0); print }'\'' | bat -p -lman'"

export QT_QPA_PLATFORMTHEME=qt6ct
export QT_STYLESHEET_PATH="$HOME/.config/qt/dolpin-darkmode-fix.qss"
export GPG_TTY=$(tty)
export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"
export WEBOTS_HOME="/usr/local/webots"

# customizing prompt
git_branch_for_prompt() {
    git rev-parse --abbrev-ref HEAD 2>/dev/null
}
PROMPT_BLUE='\[\033[0;34m\]'
PROMPT_PURPLE='\[\033[0;35m'
PROMPT_GREEN='\[\033[0;32m'
PROMPT_CLEAR_COLOR='\[\033[0m\]'
PS1="${PROMPT_BLUE}{ \u@\h}${PROMPT_PURPLE}[ \\w]${PROMPT_GREEN}( \$(git_branch_for_prompt))\\n\\$ ${PROMPT_CLEAR_COLOR}"

# Ubuntu-specific prompt
if [ -n "$DISTROBOX_ENTER_PATH" ] || [ -f /run/.containerenv ]; then
    PS1="${PROMPT_BLUE}{ \u@ubuntu}${PROMPT_PURPLE}[ \\w]${PROMPT_GREEN}( \$(git_branch_for_prompt))\\n\\$ ${PROMPT_CLEAR_COLOR}"
    alias cat="batcat --theme=gruvbox-dark"
fi

# yazi
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}
. "$HOME/.cargo/env"

# open nvim in current folder
function n() {
    if [ -f session.vim ]; then
        nvim -S session.vim -c "bd oil://"
    else
        nvim .
    fi
}

function ti() {
    if [[ -f .tmuxinit ]]; then
        source .tmuxinit "$@"
    else
        command tmuxinit "$@"
    fi
}

function pa() {
    # Initialise pyenv once per Bash session
    if [[ -z "${PYENV_INITIALIZED:-}" ]]; then
        eval "$(pyenv init - bash)" || return
        export PYENV_INITIALIZED=1
    fi

    # Activate the specified environment, or use .python-version
    if [[ -n "$1" ]]; then
        pyenv activate "$1"
    else
        pyenv activate
    fi
}

# preview .md files
function md() {
    pandoc $1 > /tmp/$1.html
    xdg-open /tmp/$1.html
}

# run ssh-agent
[ -z "$SSH_AUTH_SOCK" ] && eval "$(ssh-agent -s)" > /dev/null

# eval "$(pyenv init - bash)"
# eval "$(uv generate-shell-completion bash)"

export stuart="robotis@192.168.2.157"

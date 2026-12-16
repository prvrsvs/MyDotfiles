# ==========================================

# OPTIONS

# ==========================================


setopt PROMPT_SUBST

setopt AUTO_CD

setopt CORRECT

setopt HIST_IGNORE_DUPS

setopt SHARE_HISTORY


# ==========================================

# HISTORY

# ==========================================


HISTFILE="$ZDOTDIR/.zsh_history"

HISTSIZE=10000

SAVEHIST=10000


# ==========================================

# COLORS

# ==========================================


autoload -U colors && colors


# ==========================================

# GIT

# ==========================================


function git_prompt_info() {

local branch


if git rev-parse --is-inside-work-tree &>/dev/null; then

branch=$(git branch --show-current 2>/dev/null)


if [[ -n "$branch" ]]; then

echo "  $branch"

fi

fi

}


# ==========================================

# PROJECT DIRECTORY

# ==========================================


function root_dir() {

if [[ "$PWD" == "$HOME" ]]; then

return

fi


echo "%F{white} %F{white}%~%f%F{white}%f"

}


# ==========================================
# PREVIOUS COMMAND
# ==========================================

autoload -Uz add-zsh-hook

function show_exit_code() {
    local exit_code=$?
    if (( exit_code != 0 )); then
        print -P "%F{white}──[%f%F{white}$exit_code%f%F{white}]%f"
    fi
}
add-zsh-hook precmd show_exit_code

# ==========================================
# PROMPT
# ==========================================

PROMPT='%F{white}
%F{white} ⚡%f$(root_dir)$(git_prompt_info) '

# ==========================================
# ALIAS
# ==========================================

alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first'
alias la='eza -a --icons --group-directories-first'
alias emac='emacs'
alias ..='cd ..'

# ==========================================
# VTERM INTEGRATION
# ==========================================

if [[ "$INSIDE_EMACS" = 'vterm' ]]; then
    VTERM_SH=(~/.emacs.d/elpa/vterm-*/etc/emacs-vterm-zsh.sh(N))
    if [[ -n "$VTERM_SH[1]" && -f "$VTERM_SH[1]" ]]; then
        source "$VTERM_SH[1]"
    fi
fi

# ==========================================
# AUTOCOMPLETION
# ==========================================

# Autosuggestions
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting — debe ir al final
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Added by vibez installer
export PATH="${HOME}/.local/bin:${PATH}"


# ==========================================
# CMATRIX
# ==========================================

cmatrix() {
  local bg=$(kitty @ get-colors | awk '/^background / {print $2}')
  local c0=$(kitty @ get-colors | awk '/^color0 / {print $2}')
  kitty @ set-colors color0="$bg"
  command cmatrix -b "$@"
  kitty @ set-colors color0="$c0"
}


eval "$(zoxide init zsh)"

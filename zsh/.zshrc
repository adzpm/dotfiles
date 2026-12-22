if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="" # powerlevel10k is sourced below

plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Shell integration for iTerm2 (OSC 133 prompt marks): jump between commands,
# select output, exit status. Must come after source ~/.p10k.zsh.
typeset -g POWERLEVEL9K_TERM_SHELL_INTEGRATION=true

export PATH="$HOME/.local/bin:$PATH"

export KUBECONFIG=$HOME/.kube/config:$HOME/.kube/vps-k3s.yaml

export PATH="$PATH:$(go env GOBIN)"


# edgeemu shell completion
command -v edgeemu >/dev/null && command -v compdef >/dev/null && source <(edgeemu completion zsh)


# Added by Antigravity CLI installer
export PATH="/Users/adzpm/.local/bin:$PATH"

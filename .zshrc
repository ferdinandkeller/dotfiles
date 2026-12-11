# define XDG parameters for services that support it
export XDG_CONFIG_HOME="$HOME/.config/"

# load homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# add 1password SSH socket
export SSH_AUTH_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
# tell the 1Password CLI its app integration is on, so it doesn't read 1Password's settings file,
# which macOS hides from terminals not granted "Data shared by 1Password"
export OP_BIOMETRIC_UNLOCK_ENABLED=true
# export default kubeconfig location
export KUBECONFIG="./kubeconfig"

# enable mise-en-place, outside the terminal check so tools that source this file without a tty (editors, agents) get it too
eval "$(mise activate zsh)"

# oh-my-zsh configuration
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
zstyle ':omz:update' mode auto
zstyle ':omz:update' frequency 7
# only load plugins and completions in a terminal (compdef only exists once oh-my-zsh ran compinit)
if [[ -t 1 ]]; then
    plugins=(gh 1password docker kubectl fzf zoxide)
    source $ZSH/oh-my-zsh.sh
    # no oh-my-zsh plugin for just; jj's plugin aliases clash with the jj functions below
    eval "$(just --completions=zsh)"
    source <(COMPLETE=zsh jj)
fi

# alias for neovim
alias nv="nvim"
# alias for kubernetes
alias k="kubectl"
# alias for just
alias j="just"
# alias for finder
alias ff="open -a Finder ."
# alias for claude & home
alias h="cd ~/Documents/yuzu-home"
alias c="claude"
alias hc="cd ~/Documents/yuzu-home && claude"

# jujutsu aliases
alias jja="jj log -r 'all()' --limit=100"
jjc() { jj commit -i }
jjb() { jj bookmark set "$1" -r @- && jj bookmark track "$1" --remote=origin }
jjba() { jj bookmark advance -t @- }
jjp() { jj git push }
jjf() { jj git fetch && jj new "${1:-main@origin}" }

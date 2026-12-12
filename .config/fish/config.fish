set -g fish_greeting
set -gx EDITOR nvim

fish_add_path --path --move "$HOME/.local/bin"

alias ls 'eza --color=auto --group-directories-first --icons=auto'
alias ll 'ls -lh --git'
alias la 'll -a'
alias lt 'ls --tree'

mise activate fish | source
fzf --fish | source
zoxide init fish | source
starship init fish | source

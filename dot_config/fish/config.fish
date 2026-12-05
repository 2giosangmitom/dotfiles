status is-interactive; or return

set -g fish_greeting
set -gx EDITOR nvim
set -gx VISUAL $EDITOR
fish_add_path --path --move "$HOME/.local/bin"

# Keep Ctrl-S available for key bindings.
if test -t 0
    stty -ixon
end

if command -q eza
    alias ls 'eza --color=auto --group-directories-first --icons=auto'
    alias ll 'ls -lh --git'
    alias la 'll -a'
    alias lt 'ls --tree'
else
    alias ls 'ls --color=auto --group-directories-first'
end
alias mkdir 'mkdir -pv'

command -q mise; and mise activate fish | source
command -q fzf; and fzf --fish | source
if command -q zoxide
    set -gx _ZO_EXCLUDE_DIRS "$HOME:$HOME/.local/share/chezmoi:$HOME/.local/share/chezmoi/*"
    zoxide init fish | source
end
command -q starship; and starship init fish | source

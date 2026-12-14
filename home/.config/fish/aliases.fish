#/usr/bin/fish
abbr -a c clear
abbr -a cls clear
abbr -a l 'exa  -l'
abbr -a la 'exa -Ah'
abbr -a leet 'pushd ~/code/leetcode && nvim +"luafile nvim.lua" && popd'
abbr -a ll 'exa -la'
abbr -a ls exa
abbr -a tt tmux
abbr -a vim nvim
abbr -a vimg nvim +G

function ff
    set -l dir (fd --type d . | fzf)
    if test -n "$dir"
        cd -- "$dir"
    end
end

function yy
    if command -v apt >/dev/null 2>&1
        sudo apt update -y
        sudo apt list --upgradable
        sudo apt upgrade -y
    else if command -v yay >/dev/null 2>&1
        yay -Syu --noconfirm --devel
    else if command -v pacman >/dev/null 2>&1
        sudo pacman -Syu --noconfirm
    else
        return 1
    end
end

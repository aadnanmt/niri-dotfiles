# Arch cleanup
function clean
    set orphans (pacman -Qtdq)
    test -n "$orphans"; and sudo pacman -Rns $orphans; or echo "No orphans to remove."
    sudo paccache -r
    test -f (which yay); and yay -Sc --noconfirm
    test -f (which paru); and paru -Sc --noconfirm
end

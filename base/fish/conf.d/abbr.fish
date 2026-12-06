# =============================================================================
#  ABBREVIATIONS
# =============================================================================

# Safety
abbr -a cp 'cp -iv'
abbr -a mv 'mv -iv'
abbr -a rm 'rm -iv'

# Navigation & files
abbr -a ls lsd
abbr -a ll 'lsd -l'
abbr -a la 'lsd -a'
abbr -a lla 'lsd -la'
abbr -a lsa 'lsd -la'
abbr -a tree 'lsd --tree'
abbr -a .. 'cd ..'
abbr -a ... 'cd ../..'
abbr -a .... 'cd ../../..'
abbr -a back 'cd -'
abbr -a hom 'cd ~'
abbr -a x exit
abbr -a c clear
abbr -a r reset

# Bat as cat replacement (bat is a base dep)
abbr -a cat bat
abbr -a catp 'bat -pp'

# Package Management (PACMAN)
abbr -a i 'sudo pacman -S'
abbr -a in 'sudo pacman -S'
abbr -a un 'sudo pacman -Rns'
abbr -a up 'sudo pacman -Syu'
abbr -a ss 'pacman -Ss'
abbr -a qs 'pacman -Qs'

# --- Package Management ---
abbr -a pr paru
abbr -a pri 'paru -S'
abbr -a prr 'paru -Rns'
abbr -a pru 'paru -Syu'
abbr -a prs 'paru -Ss'
abbr -a prq 'paru -Qs'

# --- Git Workflow & Navigation ---
abbr -a gs 'git status -sb'
abbr -a ga 'git add'
abbr -a gal 'git add .'
abbr -a gc 'git commit -m'
abbr -a gac 'git add . && git commit -m'
abbr -a gca 'git commit --amend'
abbr -a gcan 'git commit --amend --no-edit'

# --- Git Syncing ---
abbr -a gp 'git push'
abbr -a gpl 'git pull'
abbr -a gpf 'git push --force-with-lease'

# --- Git Branching ---
abbr -a gco 'git checkout'
abbr -a gcb 'git checkout -b'
abbr -a gcm 'git checkout main'
abbr -a gsw 'git switch'
abbr -a gsm 'git switch main'
abbr -a gd 'git diff'
abbr -a gds 'git diff --staged'
abbr -a gr 'git restore'
abbr -a grs 'git restore --staged'

# --- Git Visual & Panic Buttons ---
abbr -a glo 'git log --graph --oneline --decorate --all'
abbr -a gundo 'git reset --soft HEAD~1'
abbr -a gnuke 'git reset --hard HEAD && git clean -fdx'

# --- Systemd & Power ---
abbr -a off 'sudo shutdown now'
abbr -a reb 'sudo reboot'
abbr -a susp 'systemctl suspend'

abbr -a sst 'sudo systemctl start'
abbr -a sx 'sudo systemctl stop'
abbr -a sr 'sudo systemctl restart'
abbr -a st 'systemctl status'
abbr -a se 'sudo systemctl enable --now'
abbr -a sd 'sudo systemctl disable --now'
abbr -a jlu 'journalctl -u'

# --- Modern Tools ---
abbr -a f fd
abbr -a v nvim
abbr -a .v 'nvim .'

## --- Other ---

abbr -a pomo '~/.config/niri/scripts/pomo.sh &'
abbr -a ff 'reset && fastfetch'

# --- Podman Extended ---
abbr -a pml 'podman logs -f'
abbr -a pmps 'podman ps'
abbr -a pmx 'podman exec -it'
abbr -a pmi 'podman images'
abbr -a pmrm 'podman rm'
abbr -a pmpr 'podman pull'

# --- Git Stash ---
abbr -a gst 'git stash'
abbr -a gstp 'git stash pop'
abbr -a gstl 'git stash list'

# --- TUI Apps ---
abbr -a cv cava
abbr -a matrix 'neo-matrix -D -a -s 20 -c blue'
abbr -a clock 'peaclock --config-dir ~/.config/peaclock'
abbr -a bonsai 'cbonsai -l i -t 0.5'
abbr -a htp htop
abbr -a pipes 'pipes.sh -b -p 1 -r 120 -c 4 -c 5 -t 1 -f 30'

# --- System & Network ---
abbr -a mem 'free -h --si'
abbr -a localip 'ip -c a'
abbr -a publicip 'curl -s https://ifconfig.me'
abbr -a ports 'sudo ss -tulanp'
abbr -a wifi 'nmcli device wifi list'
abbr -a pingg 'ping -c 5 google.com'
abbr -a header 'curl -I'

# --- Config Shortcuts ---
abbr -a cfi 'nvim ~/.config/fish/config.fish'
abbr -a cwa 'nvim ~/.config/waybar/config.jsonc'
abbr -a cvi 'cd ~/.config/nvim/ && nvim .'

# --- yt-dlp ---
abbr -a ytv 'yt-dlp --config-location ~/.config/yt-dlp/video.conf'
abbr -a yta 'yt-dlp --config-location ~/.config/yt-dlp/audio.conf'
abbr -a ytv1080 'yt-dlp --config-location ~/.config/yt-dlp/video-1080p.conf'

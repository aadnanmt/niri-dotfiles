# =============================================================================
#  ABBREVIATIONS
# =============================================================================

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

# --- Generate Cheatsheet ---
abbr -a cheatgen '~/.config/shell/gen-cheatsheet.sh'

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

# --- JS Dev Stack (optional, uncomment when installed) ---
# # Pnpm
# abbr -a pn 'pnpm'
# abbr -a pni 'pnpm install'
# abbr -a pnr 'pnpm run'
# abbr -a pnx 'pnpm dlx'
# abbr -a pna 'pnpm add'

# Python
abbr -a activate 'source .venv/bin/activate.fish'

# Containers (Podman)
abbr -a pm podman
abbr -a pmc podman-compose

# --- Modern Tools ---
abbr -a f fd
abbr -a v nvim
abbr -a .v 'nvim .'

## --- Other ---

abbr -a pomo '~/.config/niri/pomo.sh &'
abbr -a batmon '~/.config/niri/batmon.sh &'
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

# --- yt-dlp ---
abbr -a ytv 'yt-dlp --config-location ~/.config/yt-dlp/video.conf'
abbr -a yta 'yt-dlp --config-location ~/.config/yt-dlp/audio.conf'
abbr -a ytv1080 'yt-dlp --config-location ~/.config/yt-dlp/video-1080p.conf'

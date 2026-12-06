# =============================================================================
# FISH ENVIRONMENT
# =============================================================================

# XDG
if not set -q XDG_CONFIG_HOME
    set -gx XDG_CONFIG_HOME "$HOME/.config"
end

# Editor
set -gx EDITOR nvim
set -gx VISUAL "$EDITOR"

# Browser
if command -v xdg-settings >/dev/null 2>&1
    set -gx BROWSER (xdg-settings get default-web-browser 2>/dev/null | sed 's/\.desktop$//')
else
    set -gx BROWSER librewolf
end
# Fallback
if not command -v $BROWSER >/dev/null 2>&1
    for b in librewolf firefox chromium google-chrome
        if command -v $b >/dev/null 2>&1
            set -gx BROWSER $b
            break
        end
    end
end
set -gx MOZ_ENABLE_WAYLAND 1

# Terminal
set -gx TERMINAL kitty
set -gx QT_QPA_PLATFORM wayland

# Pagers
set -gx PARU_PAGER bat
set -gx PAGER "bat -p"
set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"

# PATH: prepend local bin only
if not contains "$HOME/.local/bin" $PATH
    set -gx PATH "$HOME/.local/bin" $PATH
end

# XDG base dirs
set -gx XDG_DATA_HOME "$HOME/.local/share"
set -gx XDG_CACHE_HOME "$HOME/.cache"
set -gx XDG_STATE_HOME "$HOME/.local/state"

# Locale
set -gx LANG en_US.UTF-8
set -gx LC_ALL en_US.UTF-8
set -gx GPG_TTY (tty)

# rg config path (ripgrep picks this up automatically)
set -gx RIPGREP_CONFIG_PATH "$HOME/.config/ripgrep/ripgrep.conf"

# GitHub Dark Default palette (shared: FZF, fuzzel, etc.)
set -gx FZF_DEFAULT_OPTS "--color=bg+:#161b22,bg:#050505,spinner:#58a6ff,hl:#f85149,fg:#c9d1d9,header:#3fb950,info:#58a6ff,pointer:#58a6ff,marker:#58a6ff,fg+:#f0f6fc,prompt:#58a6ff,hl+:#f85149"

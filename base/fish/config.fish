# =============================================================================
# FISH CONFIG
# =============================================================================

# Load all conf.d/*.fish (order matters: env first)
for f in ~/.config/fish/conf.d/*.fish
    source $f
end

if status is-interactive
    # Starship Prompt
    starship init fish | source

    # Remove greeting
    set -g fish_greeting ""
end

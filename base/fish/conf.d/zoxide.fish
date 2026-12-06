# zoxide: smart cd (jump by fragment, real paths still work)
if command -v zoxide >/dev/null
    zoxide init --cmd cd fish | source
    # cs = interactive picker
    abbr -a cs cdi
end

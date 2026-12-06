# Container helper
function pmstop
    set containers (podman ps -q)
    test -n "$containers"; and podman stop $containers; or echo "No podman containers."
end

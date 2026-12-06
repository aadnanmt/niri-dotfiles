#!/bin/bash
if pgrep -x "fuzzel" >/dev/null; then
  pkill -x "fuzzel"
  exit 0
fi

# let fuzzel handle app discovery from .desktop files
# show each apps desktop Name (natural casing); wraps Terminal=true apps (nvim, aerc, yazi...) in kitty
# shortcut: Exec %fieldcodes stripped, env wrapped Exec not handle; fine for this app set
list=$(for f in /usr/share/applications/*.desktop "$HOME/.local/share/applications"/*.desktop; do
  [ -f "$f" ] || continue
  name=$(grep -m1 '^Name=' "$f" 2>/dev/null | sed 's/^Name=//')
  exec_=$(grep -m1 '^Exec=' "$f" 2>/dev/null | sed 's/^Exec=//; s/ %[a-zA-Z]//g')
  term=$(grep -m1 '^Terminal=' "$f" 2>/dev/null | sed 's/^Terminal=//')
  [ -n "$name" ] && [ -n "$exec_" ] || continue
  printf '%s\t%s\t%s\n' "$name" "$exec_" "$term"
done | sort -u)

sel=$(printf '%s\n' "$list" | cut -f1 | fuzzel --dmenu -p "  ")
[ -z "$sel" ] && exit 0

exec_=$(printf '%s\n' "$list" | awk -F'\t' -v n="$sel" '$1==n{print $2; exit}')
term=$(printf '%s\n' "$list" | awk -F'\t' -v n="$sel" '$1==n{print $3; exit}')
if [ "$term" = "true" ]; then
  sh -c "kitty -e $exec_" &
else
  sh -c "$exec_" &
fi

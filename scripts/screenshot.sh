#!/usr/bin/env bash
# Takes the screenshot for the README and website (macOS only): the preferences window beside the
# open tray menu, over the desktop, with only Streaker's icon in the menu bar.
#
#   scripts/screenshot.sh [output.png]    (default: docs/screenshot.png)
#
# The app poses itself with fixed preferences and stats (the `screenshot` feature: see
# src/app/screenshot.rs); this hides every other app, takes the screenshot (see
# scripts/screenshot.swift) and puts them back.
#
# The terminal running this needs the Screen Recording permission, and permission to control
# System Events. What the screenshot can't set up itself: the wallpaper, dark mode and a 2x display.
set -euo pipefail
cd "$(dirname "$0")/.."

out="${1:-docs/screenshot.png}"

cargo build --features screenshot
swiftc scripts/screenshot.swift -o target/screenshot

system_events() {
    osascript -e 'on run arguments' -e 'tell application "System Events"' -e "$1" -e 'end tell' -e 'end run' "${@:2}"
}

# The installed Streaker would put a second icon in the menu bar.
installed=$(system_events 'get POSIX path of application file of (first process whose name is "Streaker")' 2>/dev/null || true)
if [[ -n "$installed" ]]; then
    osascript -e 'tell application id "com.jamieweavis.streaker" to quit'
fi

frontmost=$(system_events 'get name of first process whose frontmost is true')
visible=$(system_events 'set AppleScript'"'"'s text item delimiters to linefeed
    get (name of every process whose visible is true) as text')
log=$(mktemp)
app_pid=

restore() {
    if [[ -n "$app_pid" ]]; then
        kill "$app_pid" 2>/dev/null
        wait "$app_pid" 2>/dev/null || true
    fi
    rm -f "$log"
    while IFS= read -r name; do
        [[ -n "$name" ]] && system_events 'set visible of process (item 1 of arguments) to true' "$name" || true
    done <<<"$visible"
    system_events 'set frontmost of process (item 1 of arguments) to true' "$frontmost" || true
    if [[ -n "$installed" ]]; then
        open -g "$installed"
    fi
}
trap restore EXIT

system_events 'set visible of (every process whose visible is true) to false'

target/debug/Streaker >"$log" 2>&1 &
app_pid=$!

# The app prints where its tray icon is just before opening the tray menu.
for _ in $(seq 100); do
    posed=$(grep '^posed ' "$log" || true)
    [[ -n "$posed" ]] && break
    kill -0 "$app_pid" 2>/dev/null || break
    sleep 0.1
done
if [[ -z "$posed" ]]; then
    cat "$log" >&2
    echo "Streaker didn't pose for the screenshot" >&2
    exit 1
fi
read -r _ icon_left icon_width <<<"$posed"
# Time for the menu to open.
sleep 1

target/screenshot "$app_pid" "$icon_left" "$icon_width" "$out"
echo "Saved $out"

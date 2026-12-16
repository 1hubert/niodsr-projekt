#!/usr/bin/env bash
set -euo pipefail

display_number="${DISPLAY#:}"
display_number="${display_number:-99}"
display=":${display_number}"

Xvfb "$display" -screen 0 "${SCREEN_SIZE:-1920x1080x24}" -ac +extension GLX +render -noreset &
xvfb_pid=$!
trap 'kill "$xvfb_pid" 2>/dev/null || true' EXIT
export DISPLAY="$display"

fluxbox >/tmp/fluxbox.log 2>&1 &
x11vnc -display "$display" -nopw -listen 0.0.0.0 -xkb -forever -shared -bg
websockify --web=/usr/share/novnc/ 6080 localhost:5900 &

echo "noVNC available at http://localhost:6080/vnc.html"
wait "$xvfb_pid"

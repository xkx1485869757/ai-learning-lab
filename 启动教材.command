#!/bin/zsh
cd "$(dirname "$0")" || exit 1
python3 -m http.server 8000 --directory docs &
server_pid=$!
trap 'kill "$server_pid" 2>/dev/null' EXIT INT TERM
sleep 1
open http://localhost:8000
wait "$server_pid"

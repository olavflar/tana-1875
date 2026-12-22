#!/bin/bash
cd "$(dirname "$0")" || exit 1
(sleep 1; open "http://localhost:8765/") &
echo "Kartet kjører på http://localhost:8765/. Lukk dette vinduet for å stoppe."
exec python3 -m http.server 8765 --bind 127.0.0.1

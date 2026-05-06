#!/bin/bash
# Double-click this to serve the deck on your local network.
# Useful when you want to open it on your phone over Wi-Fi.

cd "$(dirname "$0")"
PORT=8765

# Find LAN IP (best-effort)
IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || echo "localhost")

echo ""
echo "  Camelverse Pitch — local server"
echo "  --------------------------------"
echo "  On this Mac:   http://localhost:$PORT/"
echo "  On your phone: http://$IP:$PORT/"
echo ""
echo "  Press Ctrl+C to stop."
echo ""

# Open in default browser after a brief delay
( sleep 1 && open "http://localhost:$PORT/" ) &

python3 -m http.server $PORT

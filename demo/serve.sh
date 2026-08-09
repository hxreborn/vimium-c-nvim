#!/bin/sh
# Vimium C doesn't inject into file:// unless allowFileAccess is on, so serve over http.
cd "$(dirname "$0")" && exec python3 -m http.server "${1:-8732}" --bind 127.0.0.1

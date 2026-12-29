#!/bin/bash

#!/bin/sh
set -e
cd "$(dirname "$0")"
mkdir -p out

# Always rebuild the game library
odin build src/game -build-mode:dll -define:RAYLIB_SHARED=true -out:out/game.so

# Start the host only if it isn't already running
if ! pgrep -x pinball >/dev/null; then
    odin run src -define:RAYLIB_SHARED=true -out:out/pinball
fi

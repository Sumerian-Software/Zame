#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build

# Adjust this path so it points at the directory containing the
# `skald/` folder. For a sibling git clone called `skald`, it's `../skald`.
SKALD_ROOT="../Skald"

EXTRA_FLAGS=()
if [[ "$(uname -s)" == "Darwin" ]]; then
    EXTRA_FLAGS+=(-extra-linker-flags:-Wl,-rpath,/usr/local/lib)
fi

odin build . \
    -collection:gui="${SKALD_ROOT}" \
    -debug \
    ${EXTRA_FLAGS[@]+"${EXTRA_FLAGS[@]}"} \
    -out:build/my_app

if [[ "${1:-}" == "run" ]]; then
    exec ./build/my_app
fi

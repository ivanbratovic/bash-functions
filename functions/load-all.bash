#!/bin/bash

unalias -a

SCRIPT_NAME="$(basename "${BASH_SOURCE[0]}")"
SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"

echo "$SCRIPT_DIR/$SCRIPT_NAME"

for func_file in "$SCRIPT_DIR"/*.bash; do
    if [[ "$(basename "$func_file")" != "$SCRIPT_NAME" ]]; then
        source "$func_file"
    fi
done

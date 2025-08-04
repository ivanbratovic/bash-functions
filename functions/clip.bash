#!/bin/bash

function clip() {
    if ! command -v xclip >/dev/null 2>&1; then
        echo "Install xclip before running this function." >&2
        return 1
    fi
    
    local args=()
    for arg in "$@"; do
        if [[ "$arg" == "--help" || "$arg" == "-h" ]]; then
            echo "Saves text from file or STDIN to the system clipboard"
            return
        elif [[ "$arg" =~ ^-.* ]]; then
            echo "Ignoring option $arg" >&2
        else
            args+=("$arg")
        fi
    done
    
    xclip -selection c "${args[@]}"
}

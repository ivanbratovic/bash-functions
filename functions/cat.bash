#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/__bash_dynamic_alias.bash"

function cat() {
    __bash_dynamic_alias cat "bat -P --theme=ansi" "batcat -P --theme=ansi" cat % "$@"
    local status=$?
    if [[ $status -ne 0 ]]; then
        # Try to `ls` if the argument is a directory
        ls -l "$@" 2>/dev/null
    fi
}

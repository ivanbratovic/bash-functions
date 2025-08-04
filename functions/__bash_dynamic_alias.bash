#!/bin/bash

function __bash_dynamic_alias() {
    local alias_name="$1"
    shift
    
    # Find separator '%' position
    local separator_found=false
    local cmd_args=()
    local common_args=()
    local found_separator=false
    
    for arg in "$@"; do
        if [[ "$arg" == "%" ]]; then
            found_separator=true
            continue
        fi
        
        if [[ "$found_separator" == false ]]; then
            cmd_args+=("$arg")
        else
            common_args+=("$arg")
        fi
    done
    
    if [[ "$found_separator" == false ]]; then
        echo "$alias_name: no separator '%' found" >&2
        return 1
    fi
    
    # Try each command in order
    for cmd_spec in "${cmd_args[@]}"; do
        # Split command spec by spaces
        read -ra cmd_parts <<< "$cmd_spec"
        local cmd="${cmd_parts[0]}"
        
        if command -v "$cmd" >/dev/null 2>&1; then
            command "${cmd_parts[@]}" "${common_args[@]}"
            return
        fi
    done
    
    echo "$alias_name: no commands available" >&2
    return 127
}

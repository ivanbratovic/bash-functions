#!/bin/bash

function psgrep() {
    if [[ $# -ne 1 ]]; then
        echo -e "Usage: \e[1mpsgrep\e[0m \e[4mpattern\e[0m"
        return 1
    fi
    
    local whole_outfile=$(mktemp)
    local filtered_outfile=$(mktemp)
    
    ps aux > "$whole_outfile"
    grep --color=always "$1" "$whole_outfile" | egrep -v "grep.*$1" > "$filtered_outfile"
    
    if [[ $(wc -l < "$filtered_outfile") -gt 0 ]]; then
        head -n 1 "$whole_outfile"  # Title bar
        cat "$filtered_outfile"     # Process list
        local result=0
    else
        echo "No processes found."
        local result=1
    fi
    
    rm "$whole_outfile" "$filtered_outfile"
    return $result
}

#!/bin/bash

function heil() {
    if [[ $# -ne 2 ]]; then
        echo -e "Usage: \e[1mheil\e[0m \e[4mtop\e[0m \e[4mbottom\e[0m"
        return
    fi
    
    local outfile=$(mktemp)
    cat > "$outfile"

    local total_lines=$(wc -l < "$outfile")
    if [[ $(($1 + $2)) -ge $total_lines ]]; then
        cat "$outfile"
    else
        head -n "$1" "$outfile"
        tail -n "$2" "$outfile"
    fi

    rm "$outfile"
}

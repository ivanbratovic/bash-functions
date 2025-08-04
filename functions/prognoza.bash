#!/bin/bash

function prognoza() {
    local city=$(echo "$1" | sed 's/^\([a-z]\)/\u&/')
    curl -s "wttr.in/$city?q1F&lang=hr"
    if [[ "$city" == "Zagreb" ]]; then
        curl -s "https://meteo.hr/prognoze.php?section=prognoze_metp&param=zgdanas" | grep "fd-l-col--12 fd-l-md-col--8 fd-u-display--block" --after-context 5 | cut -f4 | cut -d ">" -f2 | egrep '[[:alnum:]]+' | fold -sw 125
    fi
}

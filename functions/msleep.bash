#!/bin/bash

function msleep() {
    if [[ $# -ne 1 ]]; then
        echo -e "Usage: \e[1mmsleep\e[0m \e[4mmiliseconds\e[0m"
        return
    fi
    sleep "$(echo "scale=3; $1/1000" | bc)"
}

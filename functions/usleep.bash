#!/bin/bash

function usleep() {
    if [[ $# -ne 1 ]]; then
        echo -e "Usage: \e[1musleep\e[0m \e[4mmicroseconds\e[0m"
        return
    fi
    sleep "$(echo "scale=6; $1/1000000" | bc)"
}

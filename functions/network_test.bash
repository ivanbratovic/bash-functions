#!/bin/bash

function network_test() {
    if ping -c 1 google.com >/dev/null 2>&1; then
        echo "Network a-okay."
    else
        echo "Network error."
    fi
}

#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/__bash_docker_test.bash"

function dpp() {
    if ! __bash_docker_test; then
        return 1
    fi
    docker ps --format "table {{.Names}}\t{{.Networks}}\t{{.Ports}}" "$@"
}

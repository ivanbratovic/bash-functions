#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/__bash_docker_test.bash"

function dbash() {
    if ! __bash_docker_test; then
        return 1
    fi
    if [[ $# -ne 1 ]]; then
        echo '"dbash" requires exactly 1 argument.' >&2
        echo "" >&2
        echo "Usage: dbash CONTAINER" >&2
        echo "" >&2
        echo "Run bash in a running container" >&2
        return 1
    else
        docker exec -it "$1" bash
    fi
}

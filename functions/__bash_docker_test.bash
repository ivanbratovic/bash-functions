#!/bin/bash

function __bash_docker_test() {
    if ! command -v docker >/dev/null 2>&1 || ! docker version >/dev/null 2>&1; then
        echo "Docker command not found" >&2
        return 1
    fi
}

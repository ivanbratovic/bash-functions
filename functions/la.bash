#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/ls.bash"

function la() {
    ls -a "$@"
}

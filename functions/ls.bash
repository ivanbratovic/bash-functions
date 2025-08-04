#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/__bash_dynamic_alias.bash"

function ls() {
    __bash_dynamic_alias ls eza exa ls % -h --color=auto "$@"
}

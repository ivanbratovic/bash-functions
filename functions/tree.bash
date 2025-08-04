#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/__bash_dynamic_alias.bash"

function tree() {
    __bash_dynamic_alias tree "eza --tree" "exa --tree" tree % "$@"
}

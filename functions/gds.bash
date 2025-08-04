#!/bin/bash

function gds() {
    git diff --staged "$@"
}

#!/bin/bash

function gl() {
    git log --pretty=oneline -n 20 "$@"
}

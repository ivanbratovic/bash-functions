#!/bin/bash

function dfh() {
    /usr/bin/df -Th --exclude-type tmpfs "$@"
}

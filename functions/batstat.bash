#!/bin/bash

function batstat() {
    if ! command -v acpi >/dev/null 2>&1; then
        echo "Install acpi before running this function." >&2
        return 1
    fi
    local bat=$(acpi -b | cut -d' ' -f4-)
    echo "Battery: $bat"
}

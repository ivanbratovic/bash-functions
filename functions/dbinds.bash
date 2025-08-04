#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/__bash_docker_test.bash"

function dbinds() {
    if ! __bash_docker_test; then
        return 1
    fi

    local pattern="${1:-.*}"
    
    local containers
    readarray -t containers < <(docker ps --format "{{.ID}} {{.Names}}" | egrep "$pattern" | cut -d" " -f2)

    for container_name in "${containers[@]}"; do
        local inspection
        inspection=$(docker inspect "$container_name")
        
        local container_binds container_mounts
        readarray -t container_binds < <(echo "$inspection" | jq -r '.[0].HostConfig.Binds[]?' 2>/dev/null | grep -v "^null$" || true)
        readarray -t container_mounts < <(echo "$inspection" | jq -r '.[0].HostConfig.Mounts[]? | .Source + ":" + .Target' 2>/dev/null | grep -v "^null$" || true)
        
        if [[ ${#container_binds[@]} -gt 0 || ${#container_mounts[@]} -gt 0 ]]; then
            echo "$container_name: "
            
            for full_bind in "${container_binds[@]}" "${container_mounts[@]}"; do
                if [[ -n "$full_bind" ]]; then
                    if [[ "$full_bind" == /* ]]; then
                        prefix="BND"
                    else
                        prefix="VOL"
                    fi
                    echo "[$prefix] - $full_bind"
                fi
            done
        fi
    done
}

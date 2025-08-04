#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/__bash_docker_test.bash"

function dip() {
    if ! __bash_docker_test; then
        return 1
    fi

    local pattern="${1:-.*}"
    
    local docker_networks
    readarray -t docker_networks < <(docker network ls --format "{{.Name}}")
    
    local containers
    readarray -t containers < <(docker ps --format "{{.ID}} {{.Names}}" | egrep "$pattern" | cut -d" " -f2)

    for container_name in "${containers[@]}"; do
        echo -n "$container_name: "
        local inspection
        inspection=$(docker inspect "$container_name")
        
        for network in "${docker_networks[@]}"; do
            local container_ip
            container_ip=$(echo "$inspection" | jq -r ".[0].NetworkSettings.Networks.\"$network\".IPAddress" 2>/dev/null)
            if [[ "$container_ip" != "null" && -n "$container_ip" ]]; then
                echo -n "$network($container_ip) "
            fi
        done
        echo
    done
}

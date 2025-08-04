#!/bin/bash

function venv() {
    # Deactivate and exit if already in venv
    if [[ -n "$VIRTUAL_ENV" ]] && declare -f deactivate >/dev/null; then
        echo "Deactivating virtual environment '$VIRTUAL_ENV'"
        deactivate
        return 0
    fi

    # Find activation scripts in current dir
    local activation_scripts
    readarray -t activation_scripts < <(find . -type f -wholename './*/bin/activate' | grep -E '^.(/[^/]+){3}$' || true)
    
    if [[ ${#activation_scripts[@]} -eq 0 ]]; then
        echo "Virtual environment not found in current directory."
        local venv_name
        if [[ -z "$1" ]]; then
            read -p "New virtual environment name (leave empty to abort): " venv_name
        else
            venv_name="$1"
        fi
        if [[ -z "$venv_name" ]]; then
            echo "Aborted!"
            return 1
        fi
        echo "Creating Python virtual environment '$venv_name'"
        python -m venv "$venv_name"
        activation_scripts=("./$venv_name/bin/activate")
    fi

    # Handle multiple virtual environments
    local num_venvs=${#activation_scripts[@]}
    local chosen_script
    
    if [[ $num_venvs -ne 1 ]]; then
        echo "Multiple virtual environments found."
        if [[ -n "$1" ]]; then
            local venv_name="$1"
            for script in "${activation_scripts[@]}"; do
                if [[ "$script" == *"/$venv_name/bin"* ]]; then
                    chosen_script="$script"
                    break
                fi
            done
        fi
        
        if [[ -z "$chosen_script" ]]; then
            for i in "${!activation_scripts[@]}"; do
                local script="${activation_scripts[$i]}"
                local venv_name=$(echo "$script" | cut -d'/' -f2)
                echo "$((i+1))) $venv_name"
            done
            
            local chosen_idx=-1
            while [[ $chosen_idx -lt 1 || $chosen_idx -gt $num_venvs ]]; do
                read -p "Which one to use (1-$num_venvs)? " chosen_idx
            done
            chosen_script="${activation_scripts[$((chosen_idx-1))]}"
        fi
    else
        chosen_script="${activation_scripts[0]}"
    fi

    # Activate virtual environment
    local venv_name=$(echo "$chosen_script" | cut -d'/' -f2)
    echo "Activating virtual environment '$venv_name'"
    source "$chosen_script"
}

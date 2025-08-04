# Bash Functions

This directory contains Bash equivalents of all of my [fish functions](https://github.com/ivanbratovic/fish-functions).

The functions will gracefully fall back to standard tools or show helpful
error messages when dependencies are missing.

Why functions, and not aliases? The simple answer is logic. I want complex behaviour out of some of these.
Having all of my functionality inside functions makes them easier to upgrade and maintain.

## Installation

Download or clone the repository, then run the `install.bash` script.

The script will package all the functions into a single file called `.bash_functions`,
move it to your home directory, and source them in your bashrc. If you have any custom
aliases, be sure to activate them after this file is sourced.

## Available functions

### Internals
- `__bash_docker_test` - Docker availability check
- `__bash_dynamic_alias` - Command fallback system

### Familiar, but enhanced system commands
- `ls`, `cat`, `tree` - Will use `eza`/`exa` if available
- `cat` - Will use `batcat` if available
- `l`, `ll`, `la`, `lla` - ls shortcuts

### Docker functions
- `dps` - `docker ps` with a cleaner format (no network info)
- `dpsq` - `docker ps -q` (IDs only)
- `dpp` - `docker ps` showing networks and ports
- `dbinds` - Show container bind mounts and volumes
- `dip` - Show container IP addresses
- `dbash`, `dsh` - Execute bash/sh in running containers

### Git shortcuts
- `gs` - git status
- `gadd` - git add
- `gap` - git add --patch
- `gch` - git checkout
- `gd` - git diff
- `gds` - git diff --staged
- `gf` - git fetch
- `gl` - git log --pretty=oneline -n 20
- `gp` - git pull

### Python venv helper
- `venv` - Virtual environment management (activate existing or create new)

### System utilities
- `batstat` - Battery status using acpi
- `cd..` - Shorthand for cd ..
- `clip` - Save stdin to clipboard using xclip
- `d` - du shorthand
- `dfh` - df with human readable format
- `ip` - ip command with color
- `network_test` - Test network connectivity

### Grep aliases
- `egrep` - grep -E with color
- `fgrep` - grep -F with color

### Filters and search
- `findhere` - find by name in current directory
- `heil` - Show head and tail of piped input
- `psgrep` - Find processes by pattern

### File operations
- `rmr` - rm -r
- `rmrf` - rm -rf
- `fail` - tail -f

### Timing functions
- `msleep` - Sleep for milliseconds
- `usleep` - Sleep for microseconds

### Misc.
- `prognoza` - Weather forecast (Croatian)
- `tugy` - ASCII art of a sad smiley

## Dependencies

Some functions require additional tools:
- `batstat` requires `acpi`
- `clip` requires `xclip`
- Enhanced `ls`/`cat`/`tree` work better with `eza`/`exa`/`bat`/`batcat`
- Docker functions require `docker` and `jq`
- Timing functions (`msleep`/`usleep`) require `bc`


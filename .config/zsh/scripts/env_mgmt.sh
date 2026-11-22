#!/bin/bash
function print_term_envs() {
    if [[ -n $SSH_CLIENT || -n $SSH_CONNECTION || -n $SSH_TTY ]]; then
        echo "SSH_CLIENT    : $SSH_CLIENT"
	echo "SSH_CONNECTION: $SSH_CONNECTION"
	echo "SSH_TTY       : $SSH_TTY"
    fi
}

check_command() {
    if command -v "$1" >/dev/null 2>&1; then
        return 0
    else
        return 1
    fi
}

declare -A loglevels
loglevels=( [DEBUG]=0 [INFO]=10 [WARN]=20 [CRIT]=30 )
zlog() {
    # Yes I am aware zlog is a a color profile for cameras, C/Go logging library, amateur radio software, and represents the complex logarithm. IDC; it's my zsh logging facility now.
    # Valid LOGLEVELs DEBUG, INFO, WARN, CRIT
    # TODO: add colors?
    local conf_loglevel=${Z_LOGLEVEL:-'WARN'}
    local loglevel=''
    local newline=true

    while [[ $# -gt 0 ]]; do
        case $1 in
            -d|--debug)
                loglevel='DEBUG'
                shift
                ;;
            -i|--info)
                loglevel='INFO'
                shift
                ;;
            -w|--warn)
                loglevel='WARN'
                shift
                ;;
            -c|--crit)
                loglevel='CRIT'
                shift
                ;;
            -n|--noNewline)
                newline=false
                shift
                ;;
            *)
                break
                ;;
        esac
    done

    if [[ $# -eq 0 ]]; then
        printf 'zlog: You must pass something to print!\n'
        return 1
    fi

    if [[ -z $loglevel || loglevels["${loglevel}"] -ge loglevels["${conf_loglevel}"] ]]; then
        printf "%s: " "${loglevel}"
        printf "$@"
    fi
    if [[ $newline ]]; then
        printf "\n"
    fi
}


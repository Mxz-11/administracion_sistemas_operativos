#!/bin/bash

directory_empty() {
    local dir="$1"
    [ -z "$(ls -A "$dir" 2>>/tmp/inactive_errors.log)" ]
}

recent_changes() {
    local dir="$1"
    [ -n "$(find "$dir" -type f -mtime -60 2>>/tmp/inactive_errors.log)" ]
}

check_inactive_users() {
    local skip_system_users=$1

    while IFS=: read -r username _ uid _ _ homedir _; do
        if [ "$skip_system_users" = true ] && [ "$uid" -lt 1000 ]; then
            continue
        fi

        local inactive_reason=""

        if [ ! -d "$homedir" ]; then
            inactive_reason="[invalid home: $homedir]"
        elif directory_empty "$homedir"; then
            inactive_reason="[empty home]"
        elif ! recent_changes "$homedir"; then
            inactive_reason="[no recent changes]"
        fi

        if [ -n "$inactive_reason" ]; then
            echo "$username $inactive_reason"
        fi

    done < /etc/passwd
}

if [ $# -gt 1 ]; then
    echo "Usage: $0 [-r]"
    exit 1
fi

if [ "$1" = "-r" ]; then
    check_inactive_users true
else
    check_inactive_users false
fi
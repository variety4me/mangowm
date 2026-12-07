#!/bin/bash

# Window switcher for mango using fuzzel
# Shows all open windows, fuzzy-search, focus selected.

data=$(mmsg get all-clients 2>/dev/null) || exit 1

mapfile -t lines < <(echo "$data" | jq -r '.clients[] | " \(.title) (\(.appid | split(".") | last))"')
mapfile -t ids   < <(echo "$data" | jq -r '.clients[].id')

[ ${#lines[@]} -eq 0 ] && exit 0

selected=$(printf '%s\n' "${lines[@]}" | fuzzel --dmenu -w 40 --minimal-lines --no-icons -p " : ")

[ -z "$selected" ] && exit 0

for i in "${!lines[@]}"; do
    if [[ "${lines[$i]}" == "$selected" ]]; then
        mmsg dispatch focusid client,"${ids[$i]}"
        break
    fi
done

#!/bin/bash
#
# ~/.config/mango/scripts/screenshot.sh
#
# Screenshots: capture a screen output, focused window, or selected region.
#

set -uo pipefail
[[ "${DEBUG:-}" == "true" ]] && set -x

readonly SCREENSHOTS_DIR="${HOME}/pictures/screenshots"

_output_file() {
    mkdir -p "$SCREENSHOTS_DIR"
    printf '%s\n' "${SCREENSHOTS_DIR}/$(date +%Y-%m-%d_%H-%M-%S).png"
}

_notify() {
    local file="$1"
    mako -t 1000 "Screenshot saved" "$(basename "$file")"
}

_focused_output() {
    mmsg get all-monitors | jq -r '.monitors[] | select(.active) | .name'
}

_focused_client_geometry() {
    mmsg get focusing-client | jq -r '
        select(.x != null)
        | "\(.x),\(.y) \(.width)x\(.height)"'
}

screen() {
    local file output
    file=$(_output_file)
    output=$(_focused_output)
    if [[ -n "$output" ]]; then
        grim -o "$output" "$file"
    else
        grim "$file"
    fi
    _notify "$file"
}

window() {
    local file geom
    file=$(_output_file)
    geom=$(_focused_client_geometry)
    [[ -z "$geom" ]] && { echo "no focused client"; exit 1; }
    grim -g "$geom" "$file"
    _notify "$file"
}

region() {
    local file tmp geom x y w h rest wh
    file=$(_output_file)
    tmp=$(mktemp --suffix=.png) || { echo "mktemp failed"; exit 1; }

    # Capture the whole layout BEFORE slurp draws its overlay, then crop to the
    # selection to avoid race condition with the overlay.
    grim "$tmp" || { rm -f "$tmp"; echo "grim failed"; exit 1; }

    geom=$(slurp) || true
    [[ -z "$geom" ]] && { rm -f "$tmp"; echo "selection cancelled"; exit 1; }

    x=${geom%%,*}
    rest=${geom#*,}; y=${rest%% *}
    wh=${geom##* }; w=${wh%%x*}; h=${wh##*x}

    ffmpeg -hide_banner -loglevel error -y -i "$tmp" \
        -vf "crop=${w}:${h}:${x}:${y}" "$file"
    rm -f "$tmp"
    _notify "$file"
}

main() {
    local action="${1:-}"
    [[ -z "$action" ]] && { echo "usage: $(basename "$0") <action>"; exit 1; }
    "$action"
}

main "$@"

#!/usr/bin/env bash
# pen-paper.sh type-only editor: no backspace, no erase, no undo.
# Only printable chars, Enter, and Ctrl-D (quit) are accepted.

out="${1:-sheet.txt}"
: > "$out"          # start with a blank sheet

stty -icanon -echo  # raw-ish: no line buffering, no echo
trap 'stty sane' EXIT

while IFS= read -rn1 ch; do
    case "$ch" in
        $'\x04')        # Ctrl-D  EOF, stop writing
            break
            ;;
        $'\n'|$'\r')    # Enter  new line on the sheet
            printf '\n' | tee -a "$out"
            ;;
        [[:print:]])    # printable char write and echo it
            printf '%s' "$ch" | tee -a "$out"
            ;;
        *)              # anything else (backspace, ^U, arrows, )  ignored
            ;;
    esac
done
echo

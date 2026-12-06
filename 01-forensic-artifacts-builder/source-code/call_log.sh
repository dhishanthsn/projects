#!/usr/bin/env bash

# Transcribed from the project report appendix
# (printed pages 28–33). Review the implementation notes before use.

fetch_logs() {
    output_file="clogs.json"
    limit=100
    offset=0

    # Initialize an empty JSON array.
    all_logs="[]"

    # Fetch call logs in batches until no more are returned.
    while true; do
        logs=$(termux-call-log -l "$limit" -o "$offset")

        # Stop when the batch is empty or an empty array.
        if [ -z "$logs" ] || [ "$logs" = "[]" ]; then
            break
        fi

        # Merge the batch into the accumulating array using jq.
        all_logs=$(echo "$all_logs" | jq "$logs + .")

        offset=$((offset + limit))
        echo "$offset"
    done

    echo "$all_logs" > "$output_file"
    echo "[saved] $output_file"
}

menu=(
    "phone number"
    "range"
    "sigletons"
)

menuLength=${#menu[@]}

totalLines=5
lastLineIndex=2
cursorLineIndex=2

fg_green="\e[0;32m"
bg_fg_default="\e[0;0m"
bg_fg_white="\e[47;32m"

line_up="\e[1A"
line_down="\e[1B"
erase_line="\e[2K"

cursor_underline_blink="\e[3 q"
cursor_underline_default="\e[0 q"
blink_cursor_on="\e[5m"
blink_cursor_reset="\e[25m"

clear_screen() {
    lines=$(( lastLineIndex - cursorLineIndex + 1 ))

    :'
    if [ $lines -ne 1 ]; then
    fi
    '

    :'
    go to start of line.
    erase from cursor to end of screen.
    '

    echo -en "\e[${lines}B"
    printf "%0.s$line_up$erase_line" {1..5}
}

menu() {
    # Fancy echo program's name.
    echo -e "\e[47;32m ${bg_fg_default}call_stats$fg_green\n"

    for ((i=0; i<menuLength; i++)); do
        echo " ${menu[i]}"
    done

    echo -en "$bg_fg_default$line_up"
    IFS=

    while true; do
        :'
        -r do not treat backslash as an escape character
        -s characters are not echoed
        -n return after n characters are read
        '

        read -r -s -n 1 input

        if [ "$input" == " " ]; then
            clear_screen
            return 0

        elif [ "$input" == "s" ]; then
            if [ "$cursorLineIndex" -eq 0 ]; then
                continue
            fi

            # Go to start.
            echo -en "\e[${cursorLineIndex}A"
            cursorLineIndex=0

        elif [ "$input" == "j" ] && [ "$cursorLineIndex" -lt "$lastLineIndex" ]; then
            echo -en "$line_down"
            cursorLineIndex=$(( cursorLineIndex + 1 ))

        elif [ "$input" = k ] && [ "$cursorLineIndex" -ne 0 ]; then
            echo -en "$line_up"
            cursorLineIndex=$(( cursorLineIndex - 1 ))
        fi
    done
}

print_phone_number_stat() {
    # The following jq calculations are transcribed from the report.
    # The report listing refers to call_logs.json; see implementation notes.

    total=$(jq --arg num "$num" '
        def norm(n):
            n | gsub("[^0-9]"; "") | .[-10:];

        def to_seconds(d):
            d
            | split(":")
            | map(tonumber)
            | if length == 3 then
                .[0]*3600 + .[1]*60 + .[2]
              else
                .[0]*60 + .[1]
              end;

        map(select(norm(.phone_number) == norm($num)))
        | map(.duration | to_seconds(.))
        | add // 0
    ' call_logs.json)

    printf "\ntotal duration: %02d:%02d:%02d\n" \
        "$((total/3600))" \
        "$(((total%3600)/60))" \
        "$((total%60))"

    jq --arg num "$num" '
        def norm(n):
            n | gsub("[^0-9]"; "") | .[-10:];

        def to_seconds(d):
            d
            | split(":")
            | map(tonumber)
            | if length == 3 then
                .[0]*3600 + .[1]*60 + .[2]
              else
                .[0]*60 + .[1]
              end;

        map(select(norm(.phone_number) == norm($num)))
        | group_by(.type)
        | map({
            type: .[0].type,
            total_seconds: (map(.duration | to_seconds(.)) | add // 0)
        })
    ' call_logs.json
}

main() {
    output_file="clogs.json"

    menu

    if [ "$cursorLineIndex" -ne 0 ]; then
        return 0
    fi

    echo -en "phone number\n${cursor_underline_blink}"
    read num

    echo -en "$cursor_underline_default"
    print_phone_number_stat num
    # read number
}

main

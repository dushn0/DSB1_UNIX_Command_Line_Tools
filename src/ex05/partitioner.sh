#!/bin/sh

input="../ex03/hh_positions.csv"
directory="../ex05/partitions"

mkdir -p "$directory"

seen="|"

{
    read -r header

    while read -r line; do
        rest=${line#*,}
        date=${rest%%T*}
        date=${date#\"}

        file="$directory/$date.csv"

        case "$seen" in
            *"$date"*) ;;
            *)
                printf '%s\n' "$header" > "$file"
                seen="$date"
                ;;
        esac

        printf '%s\n' "$line" >> "$file"
    done
} < "$input"
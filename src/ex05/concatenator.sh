#!/bin/sh

directory="../ex05/partitions"
output="../ex05/hh_combined.csv"

set -- "$directory"/*.csv
{
head -n 1 < "$1"

{
    for file in "$@"; do
        tail -n +2 < "$file"
    done
} | sort -t ',' -k2,2 -k1,1n
} > "$output"
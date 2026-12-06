#!/bin/sh

{
    read -r header
    printf '%s\n' "$header"

    while read -r line; do
        id=${line%%,*}
        rest=${line#*,}

        created_at=${rest%%,*}
        rest=${rest#*,}

        alternate_url=${rest##*,}
        rest=${rest%,*}

        has_test=${rest##*,}
        name=${rest%,*}

        positions=$(
            printf '%s\n' "$name" |
                grep -Eow 'Junior|Middle|Senior' |
                paste -sd '/' -
        )

        positions=${positions:--}

        printf '%s,%s,"%s",%s,%s\n' \
            "$id" "$created_at" "$positions" "$has_test" "$alternate_url"
    done
} < ../ex02/hh_sorted.csv > hh_positions.csv
#!/bin/sh

{
    printf '"name","count"\n'

    tail -n +2 ../ex03/hh_positions.csv |
        cut -d ',' -f 3 |
        sort |
        uniq -c |
        sort -k1,1nr -k2,2 | awk '{print $2","$1}'
} > hh_uniq_positions.csv
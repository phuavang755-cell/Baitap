#!/bin/bash

FILE_CSV="$HOME/phua_2400796/dulieu/nhanvien.csv"

if [ ! -f "$FILE_CSV" ]; then
    echo "Khong tim thay file: $FILE_CSV"
    exit 1
fi

awk -F',' 'NR > 1 {
    gsub(/^[ \t\r]+|[ \t\r]+$/, "", $1)
    gsub(/^[ \t\r]+|[ \t\r]+$/, "", $3)
    gsub(/^[ \t\r]+|[ \t\r]+$/, "", $4)

    luong = ($3 == "" ? 0 : $3 + 0)
    thuong = ($4 == "" ? 0 : $4 + 0)
    tong = luong + thuong

    printf "%s: Luong (%d) + Thuong (%d) = %d\n", $1, luong, thuong, tong
}' "$FILE_CSV"

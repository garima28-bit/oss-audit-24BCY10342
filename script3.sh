#!/bin/bash

DIRS="/etc /var/log /home /usr /tmp"

echo "Directory Report"

for DIR in $DIRS
do
    if [ -d "$DIR" ]
    then
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        PERM=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        echo "$DIR -> $SIZE -> $PERM"
    else
        echo "$DIR not found"
    fi
done

#!/bin/bash

FILES=($COUNTRY_FILE $CITY_FILE $HOUSE_FILE $OUTPUT_FILE)

for FILE in "${FILES[@]}"; do
    [ ! -f "$FILE" ] && continue; # file already deleted 
    
    print_blue "Deleting $FILE"
    rm -f $FILE
done
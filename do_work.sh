#!/bin/bash

# DEPENDENCY:
. gen_house.sh

if [ -f $OUTPUT_FILE ]  && ! $FORCE; then
    return
fi

print_blue "Doing work. Output is $OUTPUT_FILE"
STEPS+=1
echo "Hello." > $OUTPUT_FILE
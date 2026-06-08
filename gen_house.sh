#!/bin/bash

# DEPENDENCY:
. gen_city.sh

if [ -f $HOUSE_FILE ]  && ! $FORCE; then
    return
fi

print_blue "Creating $HOUSE_FILE"
STEPS+=1
touch $HOUSE_FILE
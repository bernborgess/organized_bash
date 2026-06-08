#!/bin/bash

# Unless FORCE is set, this script only runs
# if the output file does not exist
if [ -f $COUNTRY_FILE ]  && ! $FORCE; then
    return
fi

# Here is the work that creates the $COUNTRY_FILE
print_blue "Creating $COUNTRY_FILE"
STEPS+=1
touch $COUNTRY_FILE

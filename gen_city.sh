#!/bin/bash

# DEPENDENCY:
# The city file can only be created if the country file already exists.
# Therefore, this script calls the country file either way.
. gen_country.sh

# Unless FORCE is set, this script only runs
# if the output file does not exist
if [ -f $CITY_FILE ]  && ! $FORCE; then
    return
fi

# Here is the work that creates the $CITY_FILE
print_blue "Creating $CITY_FILE"
STEPS+=1
touch $CITY_FILE
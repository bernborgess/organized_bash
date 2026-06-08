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

if [ "$CITY_NAME" == "" ]; then
    print_red "City name is required!"
    exit 0
fi

# ? Optional argument: City abbrev

# Here is the work that creates the $CITY_FILE
print_blue "Creating $CITY_FILE"
STEPS+=1
echo $CITY_NAME >> $CITY_FILE
if [ "$CITY_ABBREV" != "" ]; then
    echo $CITY_ABBREV >> $CITY_FILE
fi

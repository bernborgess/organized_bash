#!/bin/bash

# File names
OUTPUT_DIR="tmp"
COUNTRY_FILE="$OUTPUT_DIR/country.txt"
CITY_FILE="$OUTPUT_DIR/city.txt"
HOUSE_FILE="$OUTPUT_DIR/house.txt"
OUTPUT_FILE="$OUTPUT_DIR/output.txt"

# Variables & flags
FORCE=false
VERBOSE=false
STEPS=0

# Script specific flags
CITY_NAME=""
CITY_ABBREV=""

# Setup (idempotent)
mkdir -p $OUTPUT_DIR

# Helper functions
print_blue () {
    $VERBOSE && echo -e "\e[0;34m * ${1}\e[0m"
}

print_red () {
    echo -e "\e[0;31m ! ${1}\e[0m"
}
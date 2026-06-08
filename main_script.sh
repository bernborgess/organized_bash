#!/bin/bash

# Filenames and paths are only defined in the definitions.sh file
source ./definitions.sh

# Arguments are all parsed by the main_script.sh. 
# ? Script specific arguments are passed on demand.
usage () {
    echo "Usage: $0 [-v] [-o output_file] [-f] [-h] [-c] [-s script_file] [-n city_name]"
    echo ""
    echo "Options:"
    echo "  -v              Enable verbose output"
    echo "  -o output_file  Select custom output file"
    echo "  -f              Force regeneration of all files"
    echo "  -s script.sh    Specific script to run"
    echo "  -h              Show this help message"
    echo "  -c              Clean all files"
    echo "  -n              City name"
    echo "  -a              City abbreviation"
    exit 1
}

# TODO: Use GNU getopt to enable double dash args
# We will use them for the script specific args like --city-name="Belo Horizonte"
while getopts "vo:fhcs:n:a:" OPTION; do
    case $OPTION in
    v)  VERBOSE=true ;;
    o)  OUTPUT_FILE=$OPTARG ;;
    f)  FORCE=true ;;
    s)  SCRIPT=$OPTARG ;;
    h)  usage ;;
    c)  CLEAN=true ;;
    n)  CITY_NAME=$OPTARG ;;
    a)  CITY_ABBREV=$OPTARG ;;
    esac
done

if $VERBOSE; then
    echo "AmazingScript 1.0.0 (2026) `uname`_`uname -m`"
fi


if [ -n "$CLEAN" ]; then
    . clean.sh
    exit 0
fi

# Only run a specific script (and its deps)
if [ -n "$SCRIPT" ]; then
    . $SCRIPT
else
    . do_work.sh
fi

if (( STEPS < 1 )); then
    print_blue "Nothing to be done"
fi

if [ -f "$OUTPUT_FILE" ]; then
    echo "Final output:"
    cat $OUTPUT_FILE
fi

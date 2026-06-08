#!/bin/bash

# Filenames and paths are only defined in the definitions.sh file
source ./definitions.sh

# Arguments are all parsed by the main_script.sh. 
# ? Script specific arguments are passed on demand.
usage () {
    echo "Usage: $0 [-v] [-o output_file] [-f] [-h] [-c]"
    echo ""
    echo "Options:"
    echo "  -v              Enable verbose output"
    echo "  -o output_file  Select custom output file"
    echo "  -f              Force regeneration of all files"
    echo "  -h              Show this help message"
    echo "  -c              Clean all files"
    exit 1
}

while getopts "vo:fhc" OPTION; do
    case $OPTION in
    v)  VERBOSE=true ;;
    o)  OUTPUT_FILE=$OPTARG ;;
    f)  FORCE=true ;;
    h)  usage ;;
    c)  CLEAN=true ;;
    esac
done

if $VERBOSE; then
    echo "AmazingScript 1.0.0 (2026) `uname`_`uname -m`"
fi


if [ -n "$CLEAN" ]; then
    . clean.sh
    exit 0
fi

. do_work.sh

if (( STEPS < 1 )); then
    print_blue "Nothing to be done"
fi

if [ -f "$OUTPUT_FILE" ]; then
    echo "Final output:"
    cat $OUTPUT_FILE
fi

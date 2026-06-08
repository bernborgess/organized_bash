# Organized Bash
The goal of this repo is to agree on a simple yet consistent way 
to create and compose bash scripts that involve multiple files and
relations between variables and dependencies.

Here we showcase a simple way to progressively pass arguments to the
main script that will reach the work-in-progress step with low friction
and allow for debugging

## The Script
The only script supposed to be run is `main_script.sh`. It will invoke the 
others as needed. Invoke with `-h` to see usage information.

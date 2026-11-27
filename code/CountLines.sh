#!/bin/bash

# Require one input file.
if [[ $# -ne 1 ]]; then
    printf 'Usage: %s input_file\n' "$0" >&2
    exit 2
fi

# Check that the input is a readable regular file.
if [[ ! -f "$1" || ! -r "$1" ]]; then
    printf 'Error: input is not a readable regular file: %s\n' "$1" >&2
    exit 1
fi

# Stop if the newline count fails.
if ! NumLines=$(wc -l < "$1"); then
    printf 'Error: could not count lines in %s\n' "$1" >&2
    exit 1
fi

echo "The file $1 has $NumLines lines"
echo


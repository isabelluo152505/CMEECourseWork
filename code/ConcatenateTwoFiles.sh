#!/bin/bash

# Require two input paths and one output path.
if [[ $# -ne 3 ]]; then
    printf 'Usage: %s input1 input2 output\n' "$0" >&2
    exit 2
fi

# Check both inputs before opening the output.
for input_file in "$1" "$2"; do
    if [[ ! -f "$input_file" || ! -r "$input_file" ]]; then
        printf 'Error: input is not a readable regular file: %s\n' "$input_file" >&2
        exit 1
    fi
done

# Prevent the output from overwriting either input.
if [[ "$3" -ef "$1" || "$3" -ef "$2" ]]; then
    printf 'Error: output must be different from both inputs.\n' >&2
    exit 1
fi

# Create the output directory if needed.
mkdir -p -- "$(dirname -- "$3")" || exit 1

# Write the first input, then append the second.
cat -- "$1" > "$3" || exit 1
cat -- "$2" >> "$3" || exit 1

echo "Merged File is"
cat -- "$3" || exit 1
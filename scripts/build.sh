#!/bin/bash

# Script to assemble and link x86_64 assembly files
# Usage: ./build.sh <source.asm> [output_name]

mkdir -p build 
mkdir -p out

if [ $# -lt 1 ]; then
    echo "Usage: $0 <source.asm> [output_name]"
    echo "Example: $0 hello.asm hello"
    exit 1
fi

SOURCE_FILE="$1"
OUTPUT_NAME="${2:-${SOURCE_FILE%.asm}}"

# Check if source file exists
if [ ! -f "$SOURCE_FILE" ]; then
    echo "Error: Source file '$SOURCE_FILE' not found"
    exit 1
fi

# Assemble
echo "Assembling $SOURCE_FILE..."
as "$SOURCE_FILE" -o "build/${OUTPUT_NAME}.o"
if [ $? -ne 0 ]; then
    echo "Error: Assembly failed"
    exit 1
fi

# Link
echo "Linking ${OUTPUT_NAME}.o..."
ld "build/${OUTPUT_NAME}.o" -o "out/$OUTPUT_NAME"
if [ $? -ne 0 ]; then
    echo "Error: Linking failed"
    exit 1
fi

echo "Build successful: $OUTPUT_NAME"

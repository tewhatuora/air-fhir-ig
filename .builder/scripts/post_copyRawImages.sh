#!/bin/bash
set -eo pipefail

INPUT_DIR="input/raw-images"
OUTPUT_DIR="output"
OUTPUT_DIR_EN="output/en"
DEST_DIR="$OUTPUT_DIR/assets/images"
DEST_DIR_EN="$OUTPUT_DIR_EN/assets/images"

mkdir -p "$DEST_DIR"
if [[ -d "$OUTPUT_DIR_EN" ]]; then
    mkdir -p "$DEST_DIR_EN"
fi

shopt -s nullglob
RAW_IMAGES=("$INPUT_DIR"/*.{jpg,jpeg,png,gif,bmp,webp,tiff})
if ((${#RAW_IMAGES[@]} == 0)); then
    echo "No raw images found under '$INPUT_DIR'; skipping image copies."
    exit 0
fi

cp -- "${RAW_IMAGES[@]}" "$DEST_DIR"
if [[ -d "$OUTPUT_DIR_EN" ]]; then
    cp -- "${RAW_IMAGES[@]}" "$DEST_DIR_EN"
fi

echo "✅ Images copied from '$INPUT_DIR' to '$DEST_DIR'."

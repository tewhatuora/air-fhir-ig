#!/bin/bash
set -eo pipefail

PLANTUML_JAR="/usr/lib/plantuml.jar"
PLANTUML_VERSION="1.2025.2"
# SHA-256 pin for the PlantUML release JAR used in the dev image and fallback download.
PLANTUML_SHA256="862c7d6d0d3bde3c819eac4dfc03cf549046bf1d49c04d18a779eb2d834b77c9"
INPUT_DIR="input/images-source"
OUTPUT_DIR="output"
OUTPUT_DIR_EN="output/en"
TEMP_PLANTUML_DIR="temp/plantuml"

shopt -s nullglob
PLANTUML_FILES=("$INPUT_DIR"/*.plantuml)
if ((${#PLANTUML_FILES[@]} == 0)); then
  echo "No PlantUML sources found under '$INPUT_DIR'; skipping diagram generation."
  exit 0
fi

verify_plantuml_jar() {
  local jar_path="$1"
  if ! printf '%s  %s\n' "$PLANTUML_SHA256" "$jar_path" | sha256sum --check --status; then
    echo "❌ PlantUML JAR checksum verification failed: $jar_path" >&2
    return 1
  fi
}

if [[ -f "$PLANTUML_JAR" ]]; then
  verify_plantuml_jar "$PLANTUML_JAR"
else
  mkdir -p temp
  PLANTUML_JAR="temp/plantuml-${PLANTUML_VERSION}.jar"
  DOWNLOAD_PATH="${PLANTUML_JAR}.download"
  wget "https://github.com/plantuml/plantuml/releases/download/v${PLANTUML_VERSION}/plantuml-${PLANTUML_VERSION}.jar" -O "$DOWNLOAD_PATH"
  verify_plantuml_jar "$DOWNLOAD_PATH"
  mv "$DOWNLOAD_PATH" "$PLANTUML_JAR"
fi

mkdir -p "$OUTPUT_DIR"
rm -rf "$TEMP_PLANTUML_DIR"
mkdir -p "$TEMP_PLANTUML_DIR"

for FILE in "${PLANTUML_FILES[@]}"; do
  echo "Generating SVG for: $FILE"
  java -jar "$PLANTUML_JAR" -tsvg "$FILE" -o "../../$TEMP_PLANTUML_DIR"
done

GENERATED_IMAGES=("$TEMP_PLANTUML_DIR"/*)
if ((${#GENERATED_IMAGES[@]} == 0)); then
  echo "No PlantUML images were generated; skipping image copies."
  exit 0
fi

cp -- "${GENERATED_IMAGES[@]}" "$OUTPUT_DIR"
if [[ -d "$OUTPUT_DIR_EN" ]]; then
  cp -- "${GENERATED_IMAGES[@]}" "$OUTPUT_DIR_EN"
fi

echo "✅ SVG generation complete. Files are in $OUTPUT_DIR/"

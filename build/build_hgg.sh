#!/usr/bin/env bash

## build_hgg.sh: build the main manuscript and the supplement for submission
## to HGG Advances, as two PDFs with their own reference lists: 12 pt,
## double-spaced, with page numbers and continuous line numbers.
##
## Run from the repository root with the manubot conda environment on PATH:
##   PATH=/opt/miniconda3/envs/manubot/bin:$PATH bash build/build_hgg.sh
## LaTeX is compiled with tectonic, which must also be on PATH.
##
## Outputs:
##   output/hgg/manuscript.pdf
##   output/hgg/supplement.pdf
## The content is split as for bioRxiv (build/split_content.py): cross-
## references between the two documents become literal labels. The citation
## style is the AMA style set in build/pandoc/defaults/common.yaml.

set -o errexit \
    -o nounset \
    -o pipefail

export TZ=Etc/UTC
export LC_ALL=en_US.UTF-8

PANDOC_DATA_DIR="${PANDOC_DATA_DIR:-build/pandoc}"
OUT=output/hgg

python build/split_content.py content "$OUT"

for part in main supplement; do
  echo >&2 "Processing the ${part} document"
  manubot process \
    --content-directory="$OUT/$part/content" \
    --output-directory="$OUT/$part" \
    --cache-directory=ci/cache \
    --skip-citations \
    --log-level=INFO

  name="$part"
  if [ "$part" = "main" ]; then name="manuscript"; fi
  # pandoc adds up input files across defaults files, so each part gets its
  # own copy of common.yaml with the input path replaced.
  sed -e "s#^input-file: .*#input-file: $OUT/$part/manuscript.md#" \
    "$PANDOC_DATA_DIR/defaults/common.yaml" > "$OUT/$part/common.yaml"

  echo >&2 "Exporting $OUT/$name.pdf using tectonic"
  # Images are referenced relative to the part's content directory.
  pandoc \
    --data-dir="$PANDOC_DATA_DIR" \
    --defaults="$OUT/$part/common.yaml" \
    --defaults=pdf-hgg.yaml \
    --resource-path="$OUT/$part/content" \
    --output="$OUT/$name.pdf"
done

echo >&2 "Built $OUT/manuscript.pdf and $OUT/supplement.pdf"

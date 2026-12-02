#!/usr/bin/env bash
# Regenerate fig_overview.png from the editable fig_overview.svg source.
# Requires Inkscape. Run: bash build/generate_fig_overview.sh

set -o errexit -o nounset -o pipefail

figure_dir="$(dirname -- "${BASH_SOURCE[0]}")/../content/images/figures"

exec inkscape "$figure_dir/fig_overview.svg" \
  --export-type=png \
  --export-width=3000 \
  --export-filename="$figure_dir/fig_overview.png"

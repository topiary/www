#!/usr/bin/env bash

# Install the Topiary logo and icons, from the logo flake's output, into
# a site directory, which is modified in place.
#
# Usage: install-logo.sh LOGO_DIR SITE_DIR

set -euo pipefail

# sed's `r` command splices a file in place of a whole line, so the
# placeholder must be alone on its line
readonly PLACEHOLDER='^[[:space:]]*<!-- LOGO -->[[:space:]]*$'

main() {
  if (( $# != 2 )); then
    echo "Usage: $(basename "$0") LOGO_DIR SITE_DIR" >&2
    exit 2
  fi

  local logo="$1"
  local site="$2"
  local index="${site}/index.html"

  # A sed that matches nothing still succeeds, which would deploy the
  # page without its logo
  local count
  count="$(grep --count "${PLACEHOLDER}" "${index}" || true)"
  if (( count != 1 )); then
    echo "Expected one logo placeholder in ${index}, but found ${count}" >&2
    exit 1
  fi

  sed --in-place \
    --expression "\\|${PLACEHOLDER}|{r ${logo}/topiary.svg" \
    --expression 'd}' \
    "${index}"

  # Files from the Nix store are read-only; set the mode explicitly so
  # that a second run can overwrite them
  install --mode=0644 \
    "${logo}/favicon.ico" \
    "${logo}/favicon.svg" \
    "${logo}/apple-touch-icon.png" \
    "${site}/"
}

main "$@"

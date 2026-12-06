#!/usr/bin/env sh
# Start the local Glyphwerk review workshop. The catalog stays on this machine.
set -eu

CATALOG=${1:-}
PROFILE=${2:-profiles/firered_bpre.json}
GLOSSARY=${3:-}

if [ -z "$CATALOG" ] || [ ! -f "$CATALOG" ]; then
  echo "usage: $0 /path/to/catalog.de.json [profile.json] [terms_de.json]" >&2
  exit 2
fi

ARGS="--catalog $CATALOG --profile $PROFILE --style review/style_de.json --consensus 2 --open"
if [ -n "$GLOSSARY" ]; then ARGS="$ARGS --glossary $GLOSSARY"; fi

exec glyphwerk l10n review $ARGS
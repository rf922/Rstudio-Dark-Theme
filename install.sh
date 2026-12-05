#!/usr/bin/env bash
# install.sh - NEON MEDUSA themes for RStudio (your user only, no sudo)
#   bash install.sh             install all 7 and switch to your current accent
#   bash install.sh violet      install all 7 and switch to violet
#   bash install.sh --remove    remove them and switch back to your previous theme
# Themes go to ~/.config/rstudio/themes/, the selection to ~/.config/rstudio/rstudio-prefs.json
# (backed up first). Afterwards they're also in Tools > Global Options > Appearance > Editor theme.
set -eu
cd "$(dirname "$(readlink -f "$0")")"
CONF="${XDG_CONFIG_HOME:-$HOME/.config}/rstudio"
THEMES="$CONF/themes"
PREFS="$CONF/rstudio-prefs.json"

if pgrep -x rstudio >/dev/null 2>&1; then
  echo "Note: RStudio is running. Restart it afterwards to see the change everywhere."
fi

if [ "${1:-}" = "--remove" ]; then
  rm -f "$THEMES"/neon-medusa-*.rstheme
  if [ -f "$PREFS.pre-neon-medusa" ]; then mv "$PREFS.pre-neon-medusa" "$PREFS"; echo "previous theme selection restored"; fi
  echo "NEON MEDUSA themes removed"
  exit 0
fi

acc="${1:-$(cat "$HOME/.config/neon-medusa/current-accent" 2>/dev/null || echo magenta)}"
[ -f "themes/neon-medusa-$acc.rstheme" ] || { echo "unknown accent: $acc (magenta cyan violet lavender teal turquoise red)"; exit 1; }

mkdir -p "$THEMES"
cp themes/neon-medusa-*.rstheme "$THEMES/"
echo "installed 7 themes into $THEMES"

name="NEON MEDUSA ${acc^}"
[ -f "$PREFS" ] && [ ! -f "$PREFS.pre-neon-medusa" ] && cp "$PREFS" "$PREFS.pre-neon-medusa"
python3 - "$PREFS" "$name" <<'PY'
import json, os, sys
path, name = sys.argv[1], sys.argv[2]
try:
    prefs = json.load(open(path)) if os.path.exists(path) and os.path.getsize(path) else {}
except ValueError:
    sys.exit(f"couldn't read {path}; pick '{name}' in Tools > Global Options > Appearance instead")
prefs["editor_theme"] = name
with open(path, "w") as f:
    json.dump(prefs, f, indent=4)
print(f"selected '{name}'")
PY
echo "Open RStudio (or restart it). To switch accents later: bash install.sh <accent>,"
echo "or pick another NEON MEDUSA theme under Tools > Global Options > Appearance."

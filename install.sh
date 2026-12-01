#!/usr/bin/env bash
set -euo pipefail

# One-command TERMORA installer for Linux and macOS.
# Usage: curl -fsSL https://raw.githubusercontent.com/meysamzandy/termora/master/install.sh | bash

case "$(uname -s)" in
  Linux) os=linux ;;
  Darwin) os=macos ;;
  *) echo "TERMORA install.sh supports Linux and macOS. Use install.ps1 on Windows." >&2; exit 1 ;;
esac

missing=()
for tool in git curl cargo zig; do
  command -v "$tool" >/dev/null 2>&1 || missing+=("$tool")
done
if ((${#missing[@]})); then
  echo "TERMORA needs: ${missing[*]}" >&2
  if [[ "$os" == linux ]]; then
    echo "Install them and the Linux development libraries from docs/INSTALL.md, then run again." >&2
  else
    echo "Install Rust and Zig (and Git), then run again." >&2
  fi
  exit 1
fi

work="${TMPDIR:-/tmp}/termora-install-$$"
trap 'rm -rf "$work"' EXIT
git clone --depth 1 --recurse-submodules https://github.com/meysamzandy/termora.git "$work"
(cd "$work" && cargo install --path . --bin termora --locked)

if [[ "$os" == linux ]]; then
  data="${XDG_DATA_HOME:-$HOME/.local/share}"
  mkdir -p "$data/applications" "$data/icons/hicolor/scalable/apps"
  curl -fsSL https://raw.githubusercontent.com/meysamzandy/termora/master/assets/icons/termora.svg \
    -o "$data/icons/hicolor/scalable/apps/termora.svg"
  cat > "$data/applications/termora.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=TERMORA
Comment=Terminal workspace for coding agents
Exec=$(command -v termora)
Icon=termora
Terminal=false
Categories=Development;
EOF
  update-desktop-database "$data/applications" 2>/dev/null || true
fi

echo "TERMORA installed. Start it with: termora"

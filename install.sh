#!/usr/bin/env bash
set -euo pipefail

# One-command TERMORA installer for Linux and macOS.
# Usage: curl -fsSL https://raw.githubusercontent.com/meysamzandy/termora/master/install.sh | bash

case "$(uname -s)" in
  Linux) os=linux ;;
  Darwin) os=macos ;;
  *) echo "TERMORA install.sh supports Linux and macOS. Use install.ps1 on Windows." >&2; exit 1 ;;
esac

command -v git >/dev/null 2>&1 || { echo "Please install Git, then run this command again." >&2; exit 1; }
if ! command -v cargo >/dev/null 2>&1; then
  echo "Installing Rust..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  source "$HOME/.cargo/env"
fi
if ! command -v zig >/dev/null 2>&1; then
  if [[ "$os" == macos ]] && command -v brew >/dev/null 2>&1; then
    brew install zig
  elif [[ "$os" == linux ]] && command -v sudo >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y zig
  else
    echo "TERMORA needs Zig. Install it from https://ziglang.org/download/ and run this again." >&2
    exit 1
  fi
fi
if [[ "$os" == linux ]] && command -v sudo >/dev/null 2>&1; then
  sudo apt-get install -y build-essential pkg-config clang libclang-dev \
    libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev libwayland-dev \
    libfontconfig1-dev libfreetype6-dev libssl-dev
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

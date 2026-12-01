#!/usr/bin/env bash
set -euo pipefail

# One-command TERMORA installer for Linux and macOS.
# Usage: curl -fsSL https://raw.githubusercontent.com/meysamzandy/termora/master/install.sh | bash

case "$(uname -s)" in
  Linux) os=linux ;;
  Darwin) os=macos ;;
  *) echo "TERMORA install.sh supports Linux and macOS. Use install.ps1 on Windows." >&2; exit 1 ;;
esac

# Make an existing rustup installation available even when this shell was
# started before ~/.cargo/bin was added to PATH.
[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

command -v git >/dev/null 2>&1 || { echo "Please install Git, then run this command again." >&2; exit 1; }
if ! command -v cargo >/dev/null 2>&1; then
  echo "Installing Rust..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal -q
  source "$HOME/.cargo/env"
fi
if ! command -v zig >/dev/null 2>&1; then
  if [[ "$os" == macos ]] && command -v brew >/dev/null 2>&1; then
    brew install zig
  elif [[ "$os" == linux ]] && command -v sudo >/dev/null 2>&1; then
    if ! sudo apt-get install -y zig >/dev/null 2>&1; then
      zig_version=0.14.1
      zig_arch=$(uname -m)
      case "$zig_arch" in
        x86_64) zig_arch=x86_64 ;;
        aarch64|arm64) zig_arch=aarch64 ;;
        *) echo "Unsupported Linux CPU for Zig: $zig_arch" >&2; exit 1 ;;
      esac
      zig_dir="$HOME/.local/opt/zig-$zig_version"
      mkdir -p "$HOME/.local/bin"
      curl -fL "https://ziglang.org/download/$zig_version/zig-linux-$zig_arch-$zig_version.tar.xz" -o "${TMPDIR:-/tmp}/zig.tar.xz"
      rm -rf "$zig_dir"
      mkdir -p "$zig_dir"
      tar -xJf "${TMPDIR:-/tmp}/zig.tar.xz" --strip-components=1 -C "$zig_dir"
      ln -sfn "$zig_dir/zig" "$HOME/.local/bin/zig"
      export PATH="$HOME/.local/bin:$PATH"
      rm -f "${TMPDIR:-/tmp}/zig.tar.xz"
    fi
  else
    echo "TERMORA needs Zig. Install it from https://ziglang.org/download/ and run this again." >&2
    exit 1
  fi
fi
if [[ "$os" == linux ]] && command -v sudo >/dev/null 2>&1; then
  echo "Installing Linux build libraries..."
  sudo apt-get install -y build-essential pkg-config clang libclang-dev \
    libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev libwayland-dev \
    libfontconfig1-dev libfreetype6-dev libssl-dev >/dev/null 2>&1
fi

work="${TMPDIR:-/tmp}/termora-install-$$"
trap 'rm -rf "$work"' EXIT
git clone --depth 1 --recurse-submodules https://github.com/meysamzandy/termora.git "$work"
(cd "$work" && cargo install --path . --bin termora --locked)

if [[ "$os" == linux ]]; then
  data="${XDG_DATA_HOME:-$HOME/.local/share}"
  mkdir -p "$data/applications" "$data/icons/hicolor/scalable/apps"
  curl -fsSL --retry 5 --retry-all-errors \
    https://raw.githubusercontent.com/meysamzandy/termora/master/assets/icons/termora.svg \
    -o "$data/icons/hicolor/scalable/apps/termora.svg" || true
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

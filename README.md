# TERMORA

TERMORA is a desktop terminal workspace for coding agents. It keeps terminal
sessions alive, supports Persian and Arabic text, and provides a clean pane
layout with a terminal context menu.

## Install

Linux and macOS:

```sh
curl -fsSL https://raw.githubusercontent.com/meysamzandy/termora/master/install.sh | bash
```

Windows PowerShell:

```powershell
irm https://raw.githubusercontent.com/meysamzandy/termora/master/install.ps1 | iex
```

After installation, run `termora` from a terminal or launch **TERMORA** from
your desktop application menu.

### Ubuntu manual installation

Install the build tools and Linux desktop libraries:

```sh
sudo apt update
sudo apt install -y build-essential pkg-config clang libclang-dev \
  libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev libwayland-dev \
  libfontconfig1-dev libfreetype6-dev libssl-dev git curl zig
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source "$HOME/.cargo/env"
```

Clone and install the `termora` command:

```sh
git clone --recurse-submodules https://github.com/meysamzandy/termora.git
cd termora
cargo install --path . --bin termora --locked
termora
```

TERMORA opens as a graphical application. You can also add it to the Ubuntu
application menu with:

```sh
./scripts/install-linux
```

Then search for **TERMORA** in Activities and launch it.

## Use TERMORA

Click `+` to create a terminal or start an installed coding agent. Drag across
terminal output to select text. Right-click a terminal for Copy, Paste, pane
actions, and agent options. Open Settings to choose fonts, colors, terminal
size, and layouts.

Persian and Arabic text uses system fallback fonts when the selected terminal
font does not contain those glyphs. On Ubuntu, install Noto Arabic fonts if
your distribution does not already include them:

```sh
sudo apt install -y fonts-noto-core fonts-noto-extra
```

## Build and test

```sh
cargo check --bin termora
bun test scripts/palette.test.ts
```

The full installation guide is in [docs/INSTALL.md](docs/INSTALL.md). The
public introduction page is available at
[meysamzandy.github.io/termora](https://meysamzandy.github.io/termora/).

## License

TERMORA is released under the Apache-2.0 license. See [LICENSE](LICENSE).

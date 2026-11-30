# TERMORA installation and first use

TERMORA is a desktop terminal workspace for coding agents. It keeps terminal
sessions alive in the background, supports Persian and Arabic text fallback,
and provides terminal selection, copy, paste, and a right-click menu.

## Install

Linux and macOS:

```sh
curl -fsSL https://raw.githubusercontent.com/meysamzandy/termora/master/install.sh | bash
```

Windows PowerShell:

```powershell
irm https://raw.githubusercontent.com/meysamzandy/termora/master/install.ps1 | iex
```

The installer places the `termora` command on your PATH. Run `termora` or
launch TERMORA from your desktop application menu.

## Ubuntu manual installation

## Build from source

Install the build tools and Linux desktop libraries:

```sh
sudo apt update
sudo apt install -y build-essential pkg-config clang libclang-dev \
  libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev libwayland-dev \
  libfontconfig1-dev libfreetype6-dev libssl-dev git curl zig
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source "$HOME/.cargo/env"
```

Clone TERMORA with its required submodules and install the `termora` command:

```sh
git clone --recurse-submodules https://github.com/meysamzandy/termora.git
cd termora
cargo install --path . --bin termora --locked
```

Start the graphical app from a terminal:

```sh
termora
```

You can also launch **TERMORA** from your desktop application menu after
running `scripts/install-linux`.

## Everyday use

- Click `+` to create a terminal or start an installed coding agent.
- Drag across terminal output to select text.
- Right-click a terminal for **Copy**, **Paste**, pane actions, and agent menu
  options.
- Persian and Arabic text uses system fallback fonts such as Noto Sans Arabic
  when the configured monospace font does not contain those glyphs.

## Settings

Settings are stored under `~/.config/termora`. You can choose the terminal
font, size, line height, colors, opacity, and key bindings.

## Troubleshooting

If terminals do not start, restart TERMORA and check the terminal error shown
in the window. If Persian glyphs are missing on Linux, install a font package that
includes **Noto Sans Arabic** or **Noto Naskh Arabic**, then restart TERMORA.

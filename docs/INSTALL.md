# TERMORA installation and first use

TERMORA is a desktop terminal workspace for coding agents. It keeps terminal
sessions alive through the companion `herdr-core` runtime, supports Persian and
Arabic text fallback, and provides terminal selection, copy, paste, and a
right-click menu.

## Install a release

Release packages will be published from the TERMORA repository. Choose the
package for your system, launch TERMORA, then open a terminal from the `+`
button.

The runtime can also be installed separately for servers:

```sh
curl -fsSL https://releases.herdr.dev/core/install.sh | sh
```

## Build from source

Install Rust, Zig, Bun, and the platform development libraries required by
GPUI. Then clone with submodules:

```sh
git clone --recurse-submodules https://github.com/meysamzandy/termora.git
cd termora
cargo run --release
```

`cargo run --release -- --help` lists the command-line controls. The bundled
core is installed separately by the release packaging scripts.

## Everyday use

- Click `+` to create a terminal or start an installed coding agent.
- Drag across terminal output to select text.
- Use **Ctrl/Cmd+Shift+C** to copy and **Ctrl/Cmd+Shift+V** to paste.
- Right-click a terminal for **Copy**, **Paste**, pane actions, and agent menu
  options. The menu shows the active shortcut for each action.
- Use **Ctrl/Cmd+Shift+F** to search terminal scrollback.
- Persian and Arabic text uses system fallback fonts such as Noto Sans Arabic
  when the configured monospace font does not contain those glyphs.

## Settings

Settings are stored under `~/.config/herdr-app` for compatibility with the
runtime. You can choose the terminal font, size, line height, colors, opacity,
and key bindings. Existing Herdr layouts remain readable while you migrate.

## Troubleshooting

If terminals do not start, run `hc ls` and `hc server status` to check the
runtime. If Persian glyphs are missing on Linux, install a font package that
includes **Noto Sans Arabic** or **Noto Naskh Arabic**, then restart TERMORA.

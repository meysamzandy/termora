$ErrorActionPreference = "Stop"

# One-command TERMORA installer for Windows.
# Usage: irm https://raw.githubusercontent.com/meysamzandy/termora/master/install.ps1 | iex

$winget = Get-Command winget -ErrorAction SilentlyContinue
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  if ($winget) { winget install --id Git.Git -e --accept-source-agreements --accept-package-agreements } else { throw "Install Git for Windows, then run this command again." }
}
if (-not (Get-Command cargo -ErrorAction SilentlyContinue)) {
  if ($winget) { winget install --id Rustlang.Rustup -e --accept-source-agreements --accept-package-agreements } else { throw "Install Rust from https://rustup.rs, then run this command again." }
  $env:Path = "$env:USERPROFILE\.cargo\bin;$env:Path"
}
if (-not (Get-Command zig -ErrorAction SilentlyContinue)) {
  if ($winget) { winget install --id zig.zig -e --accept-source-agreements --accept-package-agreements } else { throw "Install Zig from https://ziglang.org/download/ or run: winget install zig.zig" }
  $env:Path = "$env:LOCALAPPDATA\Microsoft\WinGet\Links;$env:Path"
}

$work = Join-Path $env:TEMP ("termora-install-" + [guid]::NewGuid())
try {
  git clone --depth 1 --recurse-submodules https://github.com/meysamzandy/termora.git $work
  Push-Location $work
  cargo install --path . --bin termora --locked
  Pop-Location
} finally {
  if (Test-Path $work) { Remove-Item -Recurse -Force $work }
}
Write-Host "TERMORA installed. Start it with: termora"

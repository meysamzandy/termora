$ErrorActionPreference = "Stop"

# One-command TERMORA installer for Windows.
# Usage: irm https://raw.githubusercontent.com/meysamzandy/termora/master/install.ps1 | iex

foreach ($tool in @("git", "cargo", "zig")) {
  if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
    throw "TERMORA needs $tool. Install Rust, Zig, and Git, then run this installer again."
  }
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

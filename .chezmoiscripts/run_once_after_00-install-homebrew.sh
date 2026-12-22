#!/usr/bin/env bash
set -euo pipefail

[[ -x "/opt/homebrew/bin/brew" ]] && exit 0

# renovate: datasource=github-release-attachments depName=Homebrew/brew
HOMEBREW_VERSION="7.0.21"
HOMEBREW_PKG_SHA256="e202a560faad3b2e81c734789dccdfd7bd60f511eff15861d9e9c4464cce773b"

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT
pkg="${tmpdir}/Homebrew.pkg"

curl -fsSLo "$pkg" "https://github.com/Homebrew/brew/releases/download/${HOMEBREW_VERSION}/Homebrew.pkg"
printf '%s  %s\n' "$HOMEBREW_PKG_SHA256" "$pkg" | shasum -a 256 -c -
sudo installer -pkg "$pkg" -target /

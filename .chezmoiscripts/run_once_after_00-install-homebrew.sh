#!/usr/bin/env bash
set -euo pipefail

# renovate: datasource=github-digest depName=Homebrew/install currentValue=main
[[ -x "/opt/homebrew/bin/brew" ]] || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/c9c975046f78e6e6d662deb801bd461ebd6a54ed/install.sh)"

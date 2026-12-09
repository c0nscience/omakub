#!/bin/bash

yazi_installed_from_retired_crates() {
  cargo install --list 2>/dev/null | grep -qE '^yazi-(fm|cli) '
}

if command -v cargo >/dev/null && yazi_installed_from_retired_crates; then
  cargo_bin="${CARGO_HOME:-$HOME/.cargo}/bin"
  previous_yazi=$(mktemp -d)
  cp "$cargo_bin/yazi" "$cargo_bin/ya" "$previous_yazi/"
  cargo uninstall yazi-fm yazi-cli
  if cargo install --force yazi-build; then
    echo "Yazi now installs through yazi-build. Upgrade it with: cargo install --force yazi-build"
  else
    cp "$previous_yazi/yazi" "$previous_yazi/ya" "$cargo_bin/"
    echo "Building yazi-build failed, kept the previous yazi. Retry with: cargo install --force yazi-build"
  fi
fi

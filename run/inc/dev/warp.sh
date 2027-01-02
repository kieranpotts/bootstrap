#!/usr/bin/env bash

#
# Uninstall Warp (`warp-terminal`).
#
# Warp was previously installed via APT, from the package registry that
# `pkg/warp.sh` removes.
#
# The user's own data, in ~/.config/warp-terminal, ~/.local/share/warp-terminal
# and ~/.local/state/warp-terminal, is left in place.
#
# https://www.warp.dev/
#

print_step "Uninstalling Warp."

if dpkg -s warp-terminal >/dev/null 2>&1; then
  print_info "Uninstalling warp-terminal via APT."
  superdo apt-get purge -y warp-terminal
else
  print_info "Warp is not installed. Skipping."
fi

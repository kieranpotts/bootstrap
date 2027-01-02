#!/usr/bin/env bash

#
# Uninstall VSCodium (`codium`).
#
# VSCodium was previously installed via APT, from the package registry that
# `pkg/vscodium.sh` removes.
#
# The user's own settings and extensions, in ~/.config/VSCodium and
# ~/.vscode-oss, are left in place.
#
# https://github.com/VSCodium/vscodium/
#

print_step "Uninstalling VSCodium."

if dpkg -s codium >/dev/null 2>&1; then
  print_info "Uninstalling codium via APT."
  superdo apt-get purge -y codium
else
  print_info "VSCodium is not installed. Skipping."
fi

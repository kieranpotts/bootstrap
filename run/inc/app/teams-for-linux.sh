#!/usr/bin/env bash

#
# Uninstall Teams for Linux (`teams-for-linux`).
#
# Teams for Linux was previously installed via APT, from the package registry
# that `pkg/teams-for-linux.sh` removes.
#
# The user's own settings and sign-in data, in "~/.config/teams-for-linux", are
# left in place.
#
# https://ismaelmartinez.github.io/teams-for-linux/installation/
#

print_step "Uninstalling Teams for Linux."

if dpkg -s teams-for-linux >/dev/null 2>&1; then
  print_info "Uninstalling teams-for-linux via APT."
  superdo apt-get purge -y teams-for-linux
else
  print_info "Teams for Linux is not installed. Skipping."
fi

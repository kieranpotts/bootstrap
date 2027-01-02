#!/usr/bin/env bash

#
# Remove the Debian package registry for Teams for Linux.
#
# The registry, and its signing key, were previously added so that Teams for
# Linux could be installed via APT. See `app/teams-for-linux.sh`.
#
# https://ismaelmartinez.github.io/teams-for-linux/installation/
#

print_step "Removing Teams for Linux package registry."

for file in \
  /etc/apt/sources.list.d/teams-for-linux-packages.sources \
  /etc/apt/keyrings/teams-for-linux.asc; do
  if [[ -f "${file}" ]]; then
    print_info "Removing ${file}."
    superdo rm -f "${file}"
  fi
done

#!/usr/bin/env bash

#
# Remove the Debian package registry for VSCodium.
#
# The registry, and its signing key, were previously added so that VSCodium
# could be installed via APT. See `dev/vscodium.sh`.
#
# https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo
#

print_step "Removing VSCodium package registry."

for file in \
  /etc/apt/sources.list.d/vscodium.list \
  /usr/share/keyrings/vscodium-archive-keyring.asc; do
  if [[ -f "${file}" ]]; then
    print_info "Removing ${file}."
    superdo rm -f "${file}"
  fi
done

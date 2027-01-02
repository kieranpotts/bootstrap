#!/usr/bin/env bash

#
# Remove the Warp package registry.
#
# The registry, and its signing key, were previously added so that Warp could be
# installed via APT. See `dev/warp.sh`. Purging the package normally removes
# them, so this catches any that are left over.
#
# https://docs.warp.dev/getting-started/quickstart/installation-and-setup/
#

print_step "Removing Warp package registry."

for file in \
  /etc/apt/sources.list.d/warpdotdev.list \
  /etc/apt/sources.list.d/warpdotdev.sources \
  /etc/apt/keyrings/warpdotdev.gpg \
  /etc/apt/trusted.gpg.d/warpdotdev.gpg; do
  if [[ -f "${file}" ]]; then
    print_info "Removing ${file}."
    superdo rm -f "${file}"
  fi
done

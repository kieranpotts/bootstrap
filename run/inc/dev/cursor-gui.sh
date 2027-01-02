#!/usr/bin/env bash

#
# Uninstall the Cursor editor (`cursor`).
#
# Cursor was previously installed from its .deb package, which also registers
# Cursor's APT repository and signing key.
#
# The user's own data, in ~/.cursor and "~/.config/Cursor", is left in place.
#
# https://cursor.com/download
#

print_step "Uninstalling Cursor GUI."

if dpkg -s cursor >/dev/null 2>&1; then
  print_info "Uninstalling cursor via APT."
  superdo apt-get purge -y cursor
else
  print_info "Cursor GUI is not installed. Skipping."
fi

# Purging the package normally removes these, but not if it was told to leave
# the repository alone.
for file in \
  /etc/apt/sources.list.d/cursor.sources \
  /usr/share/keyrings/anysphere.gpg; do
  if [[ -f "${file}" ]]; then
    print_info "Removing ${file}."
    superdo rm -f "${file}"
  fi
done

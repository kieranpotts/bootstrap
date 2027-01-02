#!/usr/bin/env bash

#
# Uninstall Cursor CLI (`cursor-agent`).
#
# Cursor CLI was previously installed by its official installer script, which
# unpacks each version into ~/.local/share/cursor-agent, and links to it as
# `cursor-agent` and `agent` in ~/.local/bin.
#
# The user's own data, in ~/.cursor, which the Cursor editor also uses, is left
# in place.
#
# https://cursor.com/cli
#

print_step "Uninstalling Cursor CLI."

install_dir="${HOME}/.local/share/cursor-agent"
found=false

# `agent` is a generic name, so only remove links that point into the Cursor
# CLI's own directory.
for link in "${HOME}/.local/bin/agent" "${HOME}/.local/bin/cursor-agent"; do
  if [[ -L "${link}" && "$(readlink "${link}")" == "${install_dir}/"* ]]; then
    print_info "Removing ${link}."
    rm -f "${link}"
    found=true
  fi
done

for dir in "${install_dir}" "${HOME}/.cache/cursor-compile-cache"; do
  if [[ -d "${dir}" ]]; then
    print_info "Removing ${dir}."
    rm -rf "${dir}"
    found=true
  fi
done

if [[ "${found}" == false ]]; then
  print_info "Cursor CLI is not installed. Skipping."
fi

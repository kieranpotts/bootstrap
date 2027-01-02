#!/usr/bin/env bash

#
# Uninstall Grist Desktop (`grist-desktop`).
#
# Grist Desktop was previously extracted from its release AppImage into
# /opt/grist-desktop, with a launcher script at /usr/local/bin/grist-desktop and
# a desktop entry in ~/.local/share/applications.
#
# The user's own data is left in place: `.grist` documents, and the app's
# settings in "~/.config/Grist Desktop".
#
# https://github.com/gristlabs/grist-desktop
#

print_step "Uninstalling Grist Desktop."

install_dir="/opt/grist-desktop"
command_file="/usr/local/bin/grist-desktop"
desktop_file="${HOME}/.local/share/applications/grist-desktop.desktop"

if [[ -f "${desktop_file}" ]]; then
  print_info "Removing ${desktop_file}."
  rm -f "${desktop_file}"

  if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "${HOME}/.local/share/applications/"
  fi
fi

if [[ -f "${command_file}" ]]; then
  print_info "Removing ${command_file}."
  superdo rm -f "${command_file}"
fi

if [[ -d "${install_dir}" ]]; then
  print_info "Removing ${install_dir}."
  superdo rm -rf "${install_dir}"
else
  print_info "Grist Desktop is not installed. Skipping."
fi

#!/usr/bin/env bash

#
# Uninstall T3 Code (`t3code`).
#
# T3 Code was previously installed from the .deb package of its latest release.
# The app then writes more files into the home directory: a `t3` command, a
# desktop entry that handles `t3code:` links, and a cache.
#
# The user's own data is left in place: "~/.t3" (other than its `t3` command),
# and the app's settings in "~/.config/t3code*".
#
# https://github.com/pingdotgg/t3code
#

print_step "Uninstalling T3 Code."

if dpkg -s t3code >/dev/null 2>&1; then
  print_info "Uninstalling t3code via APT."
  superdo apt-get purge -y t3code
else
  print_info "T3 Code is not installed. Skipping."
fi

# The `t3` command, and the symlink to it on the PATH. Only remove a symlink
# that points at T3 Code's own command.
t3_command="${HOME}/.t3/bin/t3"
t3_link="${HOME}/.local/bin/t3"

if [[ -L "${t3_link}" && "$(readlink "${t3_link}")" == "${t3_command}" ]]; then
  print_info "Removing ${t3_link}."
  rm -f "${t3_link}"
fi

if [[ -f "${t3_command}" ]]; then
  print_info "Removing ${t3_command}."
  rm -f "${t3_command}"
fi

for path in \
  "${HOME}/.local/share/applications/com.t3tools.T3Code.desktop" \
  "${HOME}/.local/share/icons/com.t3tools.T3Code.desktop.png" \
  "${HOME}/.local/share/com.t3tools.T3Code" \
  "${HOME}/.cache/t3code"; do
  if [[ -e "${path}" ]]; then
    print_info "Removing ${path}."
    rm -rf "${path}"
  fi
done

# Forget T3 Code as the handler of `t3code:` links.
mimeapps="${HOME}/.config/mimeapps.list"
pattern='^x-scheme-handler/t3code=com\.t3tools\.T3Code\.desktop;?$'

if [[ -f "${mimeapps}" ]] && grep -qE "${pattern}" "${mimeapps}"; then
  print_info "Removing T3 Code from ${mimeapps}."
  sed -i --follow-symlinks -E "\#${pattern}#d" "${mimeapps}"
fi

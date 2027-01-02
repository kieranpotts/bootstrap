#!/usr/bin/env bash

#
# Uninstall Visual Studio Code Insiders (`code-insiders`).
#
# VS Code Insiders was previously installed from its .deb package, downloaded
# from Microsoft's update servers.
#
# Microsoft's signing key and VS Code registry are kept, because VS Code and
# Edge still use them (see `pkg/microsoft.sh`). The user's own settings and
# extensions are left in place.
#
# https://code.visualstudio.com/insiders/
# https://github.com/microsoft/vscode/
#

print_step "Uninstalling Visual Studio Code Insiders."

if dpkg -s code-insiders >/dev/null 2>&1; then

  # By default, removing the package also deletes the VS Code registry and
  # Microsoft's signing key. Tell it that it does not own them.
  echo "code-insiders code-insiders/add-microsoft-repo boolean false" \
    | superdo debconf-set-selections

  print_info "Uninstalling code-insiders via APT."
  superdo apt-get purge -y code-insiders

else
  print_info "VS Code Insiders is not installed. Skipping."
fi

#!/usr/bin/env bash

#
# Install Grist Desktop (`grist-desktop`).
#
# Grist is an open-source relational spreadsheet. Grist Desktop runs it as an
# Electron desktop app, keeping documents in local `.grist` files, which are
# SQLite databases.
#
# For Linux, only AppImage and Flatpak distributions are available. There is
# no .deb or APT repository. Flatpak is avoided for the bootstrap. And running
# the AppImage in place needs FUSE 2, whose package is named differently on
# Debian (`libfuse2`) and Ubuntu 24.04 (`libfuse2t64`). So, our solution is to
# extract the AppImage into /opt, following the pattern established for Pied
# (see `run/inc/app/pied.sh`), and launched through the `AppRun` entry point
# that every AppImage has at its root.
#
# https://github.com/gristlabs/grist-desktop
# https://docs.appimage.org/user-guide/run-appimages.html
#

print_step "Installing Grist Desktop."

install_dir="/opt/grist-desktop"

# An extracted AppImage carries no version metadata of its own, so this step
# records the release it installed in a file beside it.
version_file="${install_dir}/.bootstrap-version"

installed_version=""
if [[ -f "${version_file}" ]]; then
  installed_version=$(cat "${version_file}")
fi

latest_version=$(gh_latest_tag gristlabs/grist-desktop) || latest_version=""
latest_version="${latest_version#v}"

if [[ -z "${latest_version}" ]]; then
  print_error "Failed to retrieve the latest version of Grist Desktop. Skipping."
elif [[ "${installed_version}" == "${latest_version}" ]]; then
  print_info "Latest version of Grist Desktop, v${latest_version}, is already installed. Skipping."
else

  print_info "Latest available version of Grist Desktop is v${latest_version}."

  appimage_url=$(gh_asset_url gristlabs/grist-desktop 'linux-x86_64\.AppImage$') || appimage_url=""

  if [[ -z "${appimage_url}" ]]; then
    print_error "Failed to find the Grist Desktop x86_64 AppImage in the latest release. Skipping."
  else

    print_info "Installing/updating Grist Desktop from the release AppImage."

    cwd=$(pwd)
    tmp_dir=$(mktemp -d)
    cd "${tmp_dir}" || true

    wget -q -O grist-desktop.AppImage "${appimage_url}"
    chmod +x grist-desktop.AppImage

    # Unpack the AppImage into ./squashfs-root. Unlike running it,
    # this needs no FUSE.
    ./grist-desktop.AppImage --appimage-extract >/dev/null

    if [[ ! -x squashfs-root/AppRun ]]; then
      print_error "Failed to extract the Grist Desktop AppImage. Skipping."
    else

      # Remove any previous install, so files from an older version aren't
      # left behind alongside the new ones.

      superdo rm -rf "${install_dir}"
      superdo mv squashfs-root "${install_dir}"
      superdo chown -R root:root "${install_dir}"
      superdo chmod -R a+rX "${install_dir}"

      # Electron's sandbox needs its `chrome-sandbox` helper to be setuid root,
      # as Electron apps' own .deb packages set it, unless unprivileged user
      # namespaces are available, which Ubuntu 24.04 restricts. An AppImage
      # cannot ship a setuid helper, but this root-owned copy can have one.
      # This comes after the `chown`, which clears setuid bits.

      if [[ -f "${install_dir}/chrome-sandbox" ]]; then
        superdo chmod 4755 "${install_dir}/chrome-sandbox"
      fi

      echo "${latest_version}" | superdo tee "${version_file}" >/dev/null

      print_success "Grist Desktop v${latest_version} installed successfully."

    fi

    cd "${cwd}" || true
    rm -rf "${tmp_dir}"

  fi
fi

# Keep the command and desktop entry in place on every run, so they converge
# even if one was removed by hand.

if [[ -x "${install_dir}/AppRun" ]]; then

  # The command on the PATH. If the sandbox helper could not be made setuid
  # (because this release has none), fall back to running without Electron's
  # sandbox, as the AppImage itself is run.

  superdo tee /usr/local/bin/grist-desktop >/dev/null << EOF
#!/bin/sh
if [ -u "${install_dir}/chrome-sandbox" ]; then
  exec "${install_dir}/AppRun" "\$@"
fi
exec "${install_dir}/AppRun" --no-sandbox "\$@"
EOF

  superdo chmod 755 /usr/local/bin/grist-desktop

  # Use the icon the AppImage keeps at its root, preferring a .png over the
  # extension-less `.DirIcon` that the AppImage format requires.

  icon=$(find "${install_dir}" -maxdepth 1 -name '*.png' -print -quit)
  icon="${icon:-${install_dir}/.DirIcon}"

  mkdir -p ~/.local/share/applications
  cat > ~/.local/share/applications/grist-desktop.desktop << EOF
[Desktop Entry]
Encoding=UTF-8
Name=Grist Desktop
Comment=Open-source relational spreadsheet
Exec=/usr/local/bin/grist-desktop %U
Icon=${icon}
Terminal=false
Type=Application
Categories=Office;Spreadsheet;
EOF

  if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database ~/.local/share/applications/
  fi

  if [[ -f "${version_file}" ]]; then
    print_info "Grist Desktop v$(cat "${version_file}") is installed at ${install_dir}."
  fi

fi

#!/usr/bin/env bash

#
# Install Winc.
#
# Winc is a graphical code editor built in Rust. Upstream publishes a Debian
# package for each stable release on GitHub Releases - there is no APT
# repository for Debian-based distros, only an Arch Linux repository.
#
# References:
# https://winc.si/
# https://winc.si/manual/installation/
# https://github.com/DEEIX-AI/Winc
#

print_step "Installing Winc."

# Use dpkg to check the installed version. This is preferable to running
# `winc --version` because dpkg is authoritative for anything installed via
# a .deb package, and it works without a display.
installed_version=""
if dpkg -s winc >/dev/null 2>&1; then
  installed_version=$(dpkg -s winc | grep -oP 'Version: \K[^ ]+')
fi

# Find the AMD64 .deb asset URL from the latest stable release. Use
# `gh_asset_url`, not `gh_asset_url_recent`, because upstream also publishes
# nightly releases and the latest stable release always carries every
# platform asset.
deb_url=$(gh_asset_url DEEIX-AI/Winc 'linux-x64\.deb$') || deb_url=""
latest_version=$(echo "${deb_url}" | grep -oP 'Winc-\K[0-9]+\.[0-9]+\.[0-9]+')

print_info "Latest available version of Winc is v${latest_version}."

# Skip the installation if the latest version is already installed.
if [[ -z "${latest_version}" ]]; then
  print_error "Failed to retrieve the latest version of Winc. Skipping."
elif [[ "${installed_version}" == "${latest_version}" ]]; then
  print_info "Latest version of Winc, v${latest_version}, is already installed. Skipping."
else

  print_info "Installing/updating Winc from .deb package."

  # Remember the current working directory, so we can change back here later.
  cwd=$(pwd)

  # Create a temporary directory.
  tmp_dir=$(mktemp -d)

  # Change to the temporary directory.
  cd "${tmp_dir}" || true

  # Download the .deb (URL discovered at the top of this script).
  wget -q "${deb_url}"

  # Install Winc from the downloaded Debian package. Fix (-f) any broken
  # dependencies - this is RECOMMENDED for packages installed directly from
  # Debian packages.
  superdo apt-get install -f -y ./Winc-*-linux-x64.deb

  # Change back.
  cd "${cwd}" || true

  # Remove the temporary directory and all its contents.
  rm -rf "${tmp_dir}"

  print_success "Winc v$(dpkg -s winc | grep -oP 'Version: \K[^ ]+') installed successfully."

fi

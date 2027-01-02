#!/usr/bin/env bash

#
# Install diffie, a desktop app for reviewing git changes commit by commit.
#
# Upstream does not publish a Debian package, so the `diffie` binary is
# installed from the GitHub release channel. Note that upstream builds and
# tests on macOS and Windows only; the x86_64 Linux (glibc 2.35+) build is
# published but untested, and needs a working Vulkan driver.
#
# https://diffie.app/
# https://github.com/sassman/diffie-rs
#

print_step "Installing diffie."

# Check if diffie is already installed, and which version it is.
installed_version=""
if command -v diffie >/dev/null 2>&1; then
  installed_version=$(diffie --version 2>/dev/null | grep -oP '\d+\.\d+\.\d+')
fi

# Get the latest version from the GitHub releases page (strip leading `v`).
latest_version=$(gh_latest_tag sassman/diffie-rs)
latest_version="${latest_version#v}"

if [[ "${installed_version}" == "${latest_version}" ]]; then
  print_info "diffie is already installed and at the latest version, v${installed_version}. Skipping."
else

  print_info "Will install/upgrade diffie to v${latest_version}."

  # Remember the current working directory, so we can change back here later.
  cwd=$(pwd)

  # Create a temporary directory.
  tmp_dir=$(mktemp -d)

  # Compile the download URL for the latest release. The tarball contains a
  # single top-level directory, which is stripped on extraction.
  gh_file="diffie-x86_64-unknown-linux-gnu.tar.xz"
  gh_url="https://github.com/sassman/diffie-rs/releases/download/v${latest_version}/${gh_file}"

  # Download the release archive. `-f` fails on HTTP 4xx/5xx (eg. a 404 when
  # the asset URL is wrong) instead of writing the error body to the file.
  if ! curl -fL -o "${tmp_dir}/diffie.tar.xz" "${gh_url}"; then
    print_error "Failed to download diffie archive from ${gh_url}."
    exit 1
  fi

  # Unpack the `diffie` binary into the temporary directory.
  if ! tar -xJf "${tmp_dir}/diffie.tar.xz" --no-same-owner --strip-components 1 -C "${tmp_dir}"; then
    print_error "Failed to extract diffie archive."
    exit 1
  fi

  if [[ ! -f "${tmp_dir}/diffie" ]]; then
    print_error "diffie binary not found in the release archive."
    exit 1
  fi

  # Install/update the local binary (`install` sets the executable bit).
  superdo install "${tmp_dir}/diffie" /usr/local/bin

  # Move back to the original directory and remove the temporary artifacts.
  cd "${cwd}" || true
  rm -rf "${tmp_dir}"

  # Print out the installed version.
  diffie --version

  print_success "Installed/updated diffie to v${latest_version}."

fi

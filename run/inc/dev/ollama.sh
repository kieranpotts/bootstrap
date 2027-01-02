#!/usr/bin/env bash

#
# Installs Ollama.
#
# https://ollama.com/
#
# The official install.sh script has no "already up to date" check. Every run
# of it deletes /usr/local/lib/ollama and downloads the whole bundle again,
# which is well over a gigabyte once unpacked. So we only run it when the
# installed version differs from the latest release, or when Ollama looks to
# be missing.
#
# The trade-off is that install.sh does more than install the binary, and all
# of that is now skipped too until the next Ollama release:
#
#   - GPU support: detecting the GPU, and installing the matching ROCm bundle
#     or CUDA driver.
#   - The `ollama` user and its group memberships.
#   - The systemd unit file, including the PATH captured in it.
#
# The version check is also shallow. It compares version numbers and confirms
# that /usr/local/lib/ollama exists, but not that its contents are complete.
#
# Force a fresh install when:
#
#   - You have added or changed a GPU, or Ollama is running on the CPU when it
#     should be using the GPU.
#   - A previous install was interrupted or failed part-way.
#   - Ollama is broken, eg. it reports missing libraries or runners.
#   - You need the systemd unit regenerated, eg. after it was edited by hand,
#     or to pick up a changed PATH.
#
# To force it, delete the library directory and re-run the bootstrap:
#
#   sudo rm -rf /usr/local/lib/ollama
#

print_step "Installing Ollama."

# Check if Ollama is already installed, and which version it is. The client
# version is printed after the server's when the two differ, and on its own
# when the server isn't running, so take the last match.
installed_version=""
if command -v ollama >/dev/null 2>&1; then
  installed_version=$(ollama --version 2>&1 | grep -oP '(ollama|client) version is \K\S+' | tail -1)
fi

# install.sh downloads the latest GitHub release by default. If the latest
# version can't be determined, run the installer anyway.
if latest_version=$(gh_latest_tag ollama/ollama) \
  && [[ "${installed_version}" == "${latest_version#v}" ]] \
  && [[ -d /usr/local/lib/ollama ]]; then
  print_info "Ollama is already installed and at the latest version, v${installed_version}. Skipping."
else
  print_info "Installing/updating Ollama via official install.sh script."
  curl -fsSL https://ollama.com/install.sh | sh
fi

print_info "Enabling Ollama service by default, starting immediately."
superdo systemctl enable ollama
superdo systemctl start ollama

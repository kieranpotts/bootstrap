#!/usr/bin/env bash

#
# Uninstall Hermes Agent (`hermes`).
#
# Hermes Agent was previously installed by its official installer script, which
# checks out the code and downloads its tools into ~/.hermes, and writes the
# `hermes` commands to ~/.local/bin.
#
# Its own uninstaller is used, without `--full`, so the user's configuration and
# data in ~/.hermes are left in place.
#
# https://hermes-agent.nousresearch.com/
#

print_step "Uninstalling Hermes Agent."

# The installer puts `hermes` in ~/.local/bin, which is not on PATH in a
# non-interactive shell.
export PATH="${HOME}/.local/bin:${PATH}"

if [[ -d "${HOME}/.hermes/hermes-agent" ]] && command -v hermes >/dev/null 2>&1; then
  print_info "Running the Hermes Agent uninstaller, keeping your data."
  hermes uninstall --yes
else
  print_info "Hermes Agent is not installed. Skipping."
fi

#!/usr/bin/env bash

#
# Uninstall OpenClaw (`openclaw`).
#
# OpenClaw was previously installed by its official installer script, as a
# global npm package, usually under ~/.npm-global.
#
# The user's own configuration and data, in ~/.openclaw, is left in place. So
# are the shell completion lines in the startup files, which do nothing once
# ~/.openclaw is deleted.
#
# https://docs.openclaw.ai/install/uninstall
#

print_step "Uninstalling OpenClaw."

# Neither the installer's directory nor mise's tools are on PATH in a
# non-interactive shell.
export PATH="${HOME}/.npm-global/bin:${PATH}"

openclaw_command=$(command -v openclaw) || openclaw_command=""

if [[ -z "${openclaw_command}" ]]; then
  print_info "OpenClaw is not installed. Skipping."
  return 0
fi

# The package is in the npm prefix that holds the command.
prefix=$(dirname "$(dirname "${openclaw_command}")")

# Stop and remove the background gateway service first, while the command that
# knows how to do so is still there.
print_info "Removing the OpenClaw gateway service."
mise exec -- openclaw uninstall --service --yes --non-interactive

print_info "Uninstalling the openclaw npm package from ${prefix}."
mise exec -- npm uninstall -g --prefix "${prefix}" openclaw

# Remove the mise shim, if there is one.
mise reshim

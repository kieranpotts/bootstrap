#!/usr/bin/env bash

#
# Installs OpenClaw.
#
# https://openclaw.ai/
#

print_step "Installing OpenClaw."

# The OpenClaw package requires Node >=24.22.1 <25 || >=26.12.1. If the active
# Node is not supported, the installer picks the first NVM-managed version that
# passes its own looser check - which can be a stale v26.x that the package
# itself then rejects. Activate the pinned Node version (see exec/node.sh) so
# the installer keeps the active runtime and does not go scanning.
# Each step runs in its own subshell, so NVM must be loaded here explicitly.
if [[ -s "${HOME}/.nvm/nvm.sh" ]]; then
  . "${HOME}/.nvm/nvm.sh"
fi
nvm use 26.12.1 >/dev/null

# If OpenClaw is already installed, upgrade it in place. Re-running the
# installer would publish a second copy under the active NVM Node, leaving the
# gateway service (which runs the original copy) on an older version than the
# CLI, and `openclaw doctor` then refuses the schema migration.
if command -v openclaw >/dev/null 2>&1; then
  print_info "Updating OpenClaw using 'openclaw update'."
  openclaw update --yes
else
  # `bash -s -- <args>` forwards arguments to a piped install script.
  # `--no-onboard` skips the interactive onboarding workflow.
  print_info "Installing OpenClaw using official install.sh script."
  curl -fsSL https://openclaw.ai/install.sh | bash -s -- --no-onboard
fi

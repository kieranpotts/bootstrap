#!/usr/bin/env bash

#
# Installs OpenClaw.
#
# https://openclaw.ai/
#

print_step "Installing OpenClaw."

# The OpenClaw package requires Node >=24.22.1 <25 || >=26.12.1. Put the pinned
# Node version (see exec/node.sh) ahead of any other, so the installer keeps it.
PATH="$(mise where node@26.15.1)/bin:${PATH}"

# If OpenClaw is already installed, upgrade it in place. Re-running the
# installer would publish a second copy under the active Node, leaving the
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

# Create the mise shim for a newly installed `openclaw` command.
mise reshim

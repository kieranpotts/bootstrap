#!/usr/bin/env bash

#
# Installs GitHub Copilot CLI.
#
# Requires Node.js v22+.
#
# https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli
# https://docs.github.com/en/copilot
# https://github.com/orgs/community/discussions/categories/copilot-conversations
#

print_step "Installing Copilot CLI."

print_info "Installing/updating GitHub Copilot CLI globally via mise."
mise use --global "npm:@github/copilot[allow_builds=true]@latest"
copilot --version

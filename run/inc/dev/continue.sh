#!/usr/bin/env bash

#
# Installs Continue CLI.
#
# Requires Node.js v20+.
#
# https://docs.continue.dev/cli/quickstart
#

print_step "Installing Continue CLI."

print_info "Installing/updating Continue CLI globally via mise."
mise use --global "npm:@continuedev/cli[allow_builds=true]@latest"

cn --version

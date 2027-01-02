#!/usr/bin/env bash

#
# Uninstall Continue CLI (`cn`).
#
# Continue CLI was previously installed as a global npm package,
# `@continuedev/cli`, through mise. mise itself, and Node.js, are left in place.
#
# The user's own data, in ~/.continue, is left in place.
#
# https://docs.continue.dev/cli/quickstart
#

print_step "Uninstalling Continue CLI."

if command -v mise >/dev/null 2>&1 && [[ -n "$(mise ls --installed npm:@continuedev/cli 2>/dev/null)" ]]; then
  print_info "Uninstalling Continue CLI via mise."
  mise unuse --global npm:@continuedev/cli
  mise uninstall --all npm:@continuedev/cli
else
  print_info "Continue CLI is not installed. Skipping."
fi

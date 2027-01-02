#!/usr/bin/env bash

#
# Uninstall Cline Kanban (`cline`).
#
# Cline was previously installed as a global npm package through mise. mise
# itself, and Node.js, are left in place.
#
# The user's own data, in ~/.cline, is left in place.
#
# https://cline.bot/kanban
#

print_step "Uninstalling Cline Kanban."

if command -v mise >/dev/null 2>&1 && [[ -n "$(mise ls --installed npm:cline 2>/dev/null)" ]]; then
  print_info "Uninstalling Cline via mise."
  mise unuse --global npm:cline
  mise uninstall --all npm:cline
else
  print_info "Cline is not installed. Skipping."
fi

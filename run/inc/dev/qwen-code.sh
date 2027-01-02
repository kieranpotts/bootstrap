#!/usr/bin/env bash

#
# Uninstall Qwen Code (`qwen`).
#
# Qwen Code was previously installed as a global npm package,
# `@qwen-code/qwen-code`, through mise. mise itself, and Node.js, are left in
# place.
#
# The user's own configuration and data, in ~/.qwen, is left in place.
#
# https://qwen.ai/qwencode
#

print_step "Uninstalling Qwen Code."

if command -v mise >/dev/null 2>&1 && [[ -n "$(mise ls --installed npm:@qwen-code/qwen-code 2>/dev/null)" ]]; then
  print_info "Uninstalling Qwen Code via mise."
  mise unuse --global npm:@qwen-code/qwen-code
  mise uninstall --all npm:@qwen-code/qwen-code
else
  print_info "Qwen Code is not installed. Skipping."
fi

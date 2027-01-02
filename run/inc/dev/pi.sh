#!/usr/bin/env bash

#
# Install Pi Coding Agent.
#
# Requires Node.js. Depends on `exec/mise.sh` and `exec/node.sh`.
#
# https://pi.dev
#

print_step "Installing Pi Coding Agent."

print_info "Installing/updating Pi Coding Agent globally via mise."
mise use --global "npm:@earendil-works/pi-coding-agent[allow_builds=true]@latest"

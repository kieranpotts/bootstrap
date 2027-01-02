#!/usr/bin/env bash

#
# Install Hunk, a review-first terminal diff viewer for agent-authored
# changesets.
#
# Requires Node.js (22+).
#
# https://github.com/modem-dev/hunk
# https://hunk.dev/
#

print_step "Installing Hunk."

print_info "Installing/updating Hunk globally via mise."
mise use --global "npm:hunkdiff[allow_builds=true]@latest"

hunk --version

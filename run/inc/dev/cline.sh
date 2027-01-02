#!/usr/bin/env bash

#
# Installs Cline Kanban for agentic workflows.
#
# https://cline.bot/kanban
#

print_step "Installing Cline Kanban."

print_info "Installing/updating Cline globally via mise."
mise use --global "npm:cline[allow_builds=true]@latest"

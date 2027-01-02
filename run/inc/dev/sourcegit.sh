#!/usr/bin/env bash

#
# Uninstall SourceGit (`sourcegit`).
#
# SourceGit was previously installed via APT, from the package registry that
# `pkg/sourcegit.sh` removes.
#
# The user's own settings and data, in ~/.sourcegit, are left in place.
#
# https://sourcegit-scm.github.io/
# https://github.com/sourcegit-scm/sourcegit
#

print_step "Uninstalling SourceGit."

if dpkg -s sourcegit >/dev/null 2>&1; then
  print_info "Uninstalling sourcegit via APT."
  superdo apt-get purge -y sourcegit
else
  print_info "SourceGit is not installed. Skipping."
fi

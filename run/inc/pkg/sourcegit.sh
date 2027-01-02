#!/usr/bin/env bash

#
# Remove SourceGit's package registry (hosted on Codeberg) from APT.
#
# The registry, and its signing key, were previously added so that SourceGit
# could be installed via APT. See `dev/sourcegit.sh`.
#
# https://github.com/sourcegit-scm/sourcegit
#

print_step "Removing SourceGit's package registry."

for file in \
  /etc/apt/sources.list.d/sourcegit.list \
  /etc/apt/keyrings/sourcegit.asc; do
  if [[ -f "${file}" ]]; then
    print_info "Removing ${file}."
    superdo rm -f "${file}"
  fi
done

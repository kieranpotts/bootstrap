#!/usr/bin/env bash

#
# Install Node.js using mise.
#
# https://nodejs.org/en
# https://mise.jdx.dev/lang/node.html
#
# Depends on `exec/mise.sh`.
#
#

print_step "Installing Node.js via mise."

# The current release, plus previous LTS versions of Node that are not yet at
# end-of-life. For each major LTS release, we install the first minor/patch
# version to receive the LTS label, rather than the most recent version in that
# major line. See the links for each release's changelog to find the first
# version number for each major LTS release.
# https://nodejs.org/en/about/previous-releases
#
# The first version listed is the global default. Projects select another with
# a `mise.toml` or `.nvmrc` file.
#
# Node.js v26 is pinned to a later release than its first LTS version (26.13.0),
# which lacks the security fixes of December 2026 (released in 26.15.0).
# https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V26.md
# https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V24.md
# https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V22.md
# https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V20.md
mise use --global node@26.15.1 node@24.11.0 node@22.11.0 node@20.9.0

# Switch Node.js version in directories that have a `.nvmrc` file.
mise settings add idiomatic_version_file_enable_tools node

node --version

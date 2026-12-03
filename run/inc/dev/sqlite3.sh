#!/usr/bin/env bash

#
# Install the SQLite command-line shell (`sqlite3`).
#
# A small, non-interactive CLI for querying and editing SQLite databases.
#
# https://sqlite.org/cli.html
#

print_step "Installing SQLite shell."

print_info "Installing/updating the SQLite shell via APT."
superdo apt-get install -y sqlite3

sqlite3 --version

#!/usr/bin/env bash

#
# Install DB Browser for SQLite (`sqlitebrowser`).
#
# An open-source GUI for creating, browsing, and editing SQLite databases.
#
# https://sqlitebrowser.org/
# https://sqlitebrowser.org/dl/
#

print_step "Installing DB Browser for SQLite."

print_info "Installing/updating DB Browser for SQLite via APT."
superdo apt-get install -y sqlitebrowser

# Read the version from dpkg, which is authoritative for APT-installed packages,
# rather than from the GUI binary, which is a Qt application.
dpkg -s sqlitebrowser | grep -oP 'Version: \K[^ ]+'

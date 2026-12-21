#!/usr/bin/env bash

#
# Install Ghostscript.
#
# Used by the `gs` command to merge PDF files and to set their metadata and
# viewer preferences (title, page layout, initial zoom) with pdfmark.
#
# https://ghostscript.com/docs/
#

print_step "Installing Ghostscript."

print_info "Installing/updating Ghostscript via APT."
superdo apt-get install -y ghostscript

gs --version

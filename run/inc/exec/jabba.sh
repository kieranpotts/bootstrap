#!/usr/bin/env bash

#
# Uninstall Jabba, the JDK version manager, and the JDKs it installed.
#
# Jabba was previously installed into ~/.jabba by its install script, and loaded
# from the shell startup files. mise now manages the JDKs (see `exec/jdk.sh`).
#
# https://github.com/shyiko/jabba
#
#

print_step "Uninstalling Jabba."

# Remove the lines that load Jabba. Commented-out lines are left alone.
for file in "${HOME}/.bashrc" "${HOME}/local.bashrc"; do
  pattern='^(export JABBA_VERSION=|\[\[? -s .*jabba\.sh)'
  if [[ -f "${file}" ]] && grep -qE "${pattern}" "${file}"; then
    print_info "Removing Jabba from ${file}."
    sed -i --follow-symlinks -E "\#${pattern}#d" "${file}"
  fi
done

if [[ -d "${HOME}/.jabba" ]]; then
  print_info "Removing ~/.jabba."
  rm -rf "${HOME}/.jabba"
else
  print_info "Jabba is not installed. Skipping."
fi

#!/usr/bin/env bash

#
# Uninstall NVM, the Node Version Manager, and everything installed under it.
#
# NVM was previously cloned into ~/.nvm, and loaded from the shell startup
# files. mise now manages Node.js (see `exec/node.sh`).
#
# NVM keeps global npm packages per Node.js version, so those are removed too.
# `./run/install` reinstalls the ones that the bootstrapper manages.
#
# https://github.com/nvm-sh/nvm
#
#

print_step "Uninstalling NVM."

# Remove the lines that load NVM. Commented-out lines are left alone.
for file in "${HOME}/.bashrc" "${HOME}/local.bashrc"; do
  pattern='^(export NVM_DIR=|\[\[? -s "\$\{?NVM_DIR\}?/(nvm\.sh|bash_completion)")'
  if [[ -f "${file}" ]] && grep -qE "${pattern}" "${file}"; then
    print_info "Removing NVM from ${file}."
    sed -i --follow-symlinks -E "\#${pattern}#d" "${file}"
  fi
done

if [[ -d "${HOME}/.nvm" ]]; then

  # List the global packages, so any installed by hand can be reinstalled.
  print_info "Removing ~/.nvm, including these global npm packages:"
  for package_dir in "${HOME}"/.nvm/versions/node/*/lib/node_modules/{,@*/}*; do
    [[ -f "${package_dir}/package.json" ]] || continue
    echo "  ${package_dir#"${HOME}/.nvm/versions/node/"}"
  done

  rm -rf "${HOME}/.nvm"
else
  print_info "NVM is not installed. Skipping."
fi

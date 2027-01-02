#!/usr/bin/env bash

#
# Uninstall PHP, including every PHP version, and phpenv.
#
# PHP was previously compiled from source by php-build, into ~/.phpenv, with
# phpenv as the version manager. php-build was also installed into /usr/local,
# and the distro's PHP packages came in with `php-dev`, installed via APT.
#
# The libraries and compilers that the PHP builds depended on are left in place,
# as other software uses them.
#
# https://github.com/phpenv/phpenv
# https://github.com/php-build/php-build
#

print_step "Uninstalling PHP."

# Remove the lines that load phpenv. Commented-out lines are left alone.
for file in "${HOME}/.bashrc" "${HOME}/local.bashrc"; do
  pattern='^(export PATH="\$\{HOME\}/\.phpenv/bin:\$\{PATH\}"|eval "\$\(phpenv init -\)")$'
  if [[ -f "${file}" ]] && grep -qE "${pattern}" "${file}"; then
    print_info "Removing phpenv from ${file}."
    sed -i --follow-symlinks -E "\#${pattern}#d" "${file}"
  fi
done

if [[ -d "${HOME}/.phpenv" ]]; then
  print_info "Removing ~/.phpenv, including these PHP versions:"
  for version_dir in "${HOME}"/.phpenv/versions/*; do
    [[ -d "${version_dir}" ]] && echo "  ${version_dir##*/}"
  done
  rm -rf "${HOME}/.phpenv"
else
  print_info "phpenv is not installed. Skipping."
fi

# The standalone copy of php-build.
for path in \
  /usr/local/bin/php-build \
  /usr/local/bin/phpenv-install \
  /usr/local/bin/phpenv-uninstall \
  /usr/local/bin/phpenv-update \
  /usr/local/share/php-build \
  /usr/local/share/man/man1/php-build.1; do
  if [[ -e "${path}" ]]; then
    print_info "Removing ${path}."
    superdo rm -rf "${path}"
  fi
done

# The distro's PHP packages, of every version. Only installed or half-removed
# packages are listed, so this is a no-op once they are purged.
mapfile -t packages < <(
  dpkg-query -W -f '${db:Status-Abbrev} ${binary:Package}\n' 'php*' pkg-php-tools 2>/dev/null \
    | awk '$1 != "un" { print $2 }'
)

if [[ "${#packages[@]}" -gt 0 ]]; then
  print_info "Uninstalling via APT: ${packages[*]}"
  superdo apt-get purge -y "${packages[@]}"
else
  print_info "No PHP packages are installed. Skipping."
fi

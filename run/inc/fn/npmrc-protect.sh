#!/usr/bin/env bash

#
# Protect ~/.npmrc from settings that redirect global npm packages.
#
# Some third-party npm-based installers write a `prefix` or `globalconfig`
# setting into ~/.npmrc, typically via `npm config set prefix ...`, the classic
# "install npm packages without sudo" workaround. That workaround is unnecessary
# with mise, where each Node.js version has its own user-writable global
# directory, and it makes later global installs land somewhere else.
#
# Unlike `bashrc-protect.sh`, this doesn't need a snapshot/restore pair:
# `prefix`/`globalconfig` are never wanted here, so the fix is just to strip
# them, unconditionally, on every run.
#

# npmrc_protect - Remove any `prefix`/`globalconfig` line from ~/.npmrc.
#
# Called by `step()` (see `run/inc/fn/steps.sh`) immediately before every
# single step, not just once at the start of the run. A one-time call isn't
# enough: several of the npm-based CLI installers run mid-sequence (Claude
# Code, Cline, Copilot, Continue, etc.) can reintroduce the setting the same
# way `bashrc_protect` guards against them clobbering ~/.bashrc, so the
# check has to run again before each step, not just before the first one.
#
npmrc_protect() {
  if [[ ! -f "${HOME}/.npmrc" ]]; then
    return 0
  fi

  if ! grep -qE '^(prefix|globalconfig) *=' "${HOME}/.npmrc"; then
    return 0
  fi

  # Tilde "~" not intended to be expanded to $HOME.
  # shellcheck disable=SC2088
  print_warning "~/.npmrc has a prefix/globalconfig setting that redirects global packages. Removing it."
  sed -i -E '/^(prefix|globalconfig) *=/d' "${HOME}/.npmrc"
}

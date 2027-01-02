# Removing a program from the bootstrap

Follow these steps in place of the ones in `SKILL.md` when the operation is a
removal.

## Steps

1.  Read the existing step file, and work out everything its install left
    behind: packages, pipx or uv tools, npm globals, binaries copied into
    `/usr/local/bin` or `~/.local/bin`, APT sources and keyrings. Note which
    of these other steps still rely on — eg. a shared runtime such as `uv` —
    and leave those in place.

2.  Rewrite the step file, in place at `run/inc/<group>/<name>.sh`, to
    uninstall the program. Keep the leading comment block, reworded to record
    what was installed and how, so the trail back to the upstream docs
    survives. The first non-comment line becomes
    `print_step "Uninstalling <Program Name>."`.

    `./run/uninstall` loads fewer helpers than `./run/install`. Only the
    `print_*` functions, `step`, and `superdo` are available. The `gh_*`
    helpers, `is_ubuntu_family`, and `${bashrc}` are not, and mise's shims are
    not added to `PATH`.

    Guard each removal with a read-only check, so the step is a no-op on a
    machine where the program is absent — a fresh machine, or one that has
    already run `./run/uninstall`. Remove things in the reverse order they
    were installed. See the [example](#example), below.

3.  Remove the program's call from `run_install_steps` in
    `run/inc/fn/install-steps.sh`.

4.  Add a call to the step in `./run/uninstall`, in the correct group,
    sorted alphabetically by filename within that group. Use plain `step`:
    the uninstaller takes no `--profile`, because a program should be removed
    whichever profile the machine was provisioned with.

    ```bash
    step "${inc_path}/<group>/<name>.sh"
    ```

5.  If the program had its own `pkg/*` registry, and nothing else draws on
    it, uninstall that too. Rewrite the `pkg/*` step to remove the source
    list and keyring, and move its call into `./run/uninstall` in the same
    way, after the program's own step.

6.  Update the docs.

    - `CHANGELOG.md`. Add a bullet under `## [Unreleased]`, eg.
      `` - Stop installing Aider, and uninstall it via \`./run/uninstall\`. ``
    - `README.md`. Delete the program's row from the `## 💻 Programs` table,
      and add it to the list under `## 🗑️ Uninstallation`, keeping that list
      sorted by program name.
    - `NOTES.md`. Change the program's `kieranpotts` cell to `—`. Delete the
      row only if `hacksltd` doesn't install it either.

7.  Lint the step file and `run/uninstall`.

    ```sh
    shellcheck -x --severity=warning run/inc/<group>/<name>.sh run/uninstall
    ```

8.  Smoke-test the uninstall only with the user's say-so. Running
    `./run/uninstall` removes programs from the machine it runs on. Where it is
    not run, say so in your summary rather than claiming the step was tested.

## Example

An uninstall step, called from `./run/uninstall`. Each removal is guarded,
so the step converges on a machine where the program is already absent.

```bash
#!/usr/bin/env bash

#
# Uninstall Aider.
#
# Aider was previously installed via `aider-install`, which is itself installed
# in pipx. `aider-install` then installs the `aider-chat` package as a uv tool.
# So both must be removed, in reverse order. `uv` itself is left in place, as
# other tools may be managed by it.
#
# https://aider.chat/docs/install.html
#

print_step "Uninstalling Aider."

# uv and pipx place executables in ~/.local/bin, which is not on PATH in a
# non-interactive shell.
export PATH="${HOME}/.local/bin:${PATH}"

if command -v uv >/dev/null 2>&1 && uv tool list 2>/dev/null | grep -q '^aider-chat '; then
  print_info "Uninstalling aider-chat via uv."
  uv tool uninstall aider-chat
else
  print_info "aider-chat is not installed as a uv tool. Skipping."
fi

if python3 -m pipx list --short 2>/dev/null | grep -q '^aider-install '; then
  print_info "Uninstalling aider installer from pipx."
  python3 -m pipx uninstall aider-install
else
  print_info "aider-install is not installed in pipx. Skipping."
fi
```

For an APT package, guard with `dpkg -s` instead:

```bash
if dpkg -s <package> >/dev/null 2>&1; then
  superdo apt-get purge -y <package>
fi
```

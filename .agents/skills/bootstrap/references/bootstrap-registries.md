# Adding a third-party APT repository

A repository is registered by its own step, `run/inc/pkg/<name>.sh`, separate
from the step that installs the program.

## Steps

1.  Take the key URL, repository URL, suite, and components from the upstream
    project's own install documentation.

2.  Create the step file, with the same header comment and `print_step` line as
    any other step.

3.  Store the signing key under `/etc/apt/keyrings/`, and name it in the
    source's `signed-by` option. Do not use `apt-key`. Use `gpg --dearmor` only
    for an armored key saved to a `.gpg` file; APT reads an `.asc` file as is.

4.  Fetch the key on every run, so that a rotated key is picked up. A step that
    skips once configured leaves `apt-get update` failing after a rotation.

5.  Write the source file by overwriting it, never by appending.

6.  Add the call to `run_install_steps`, among the other `pkg/*` calls, ahead of
    `sys/update.sh`. That step refreshes the index, so neither the registry step
    nor the install step needs to.

## Distributions and architectures

- A Launchpad PPA only resolves on the Ubuntu family. Skip it elsewhere with
  `is_ubuntu_family || return 0`. See `run/inc/pkg/ghostty.sh`.

- Derivatives report their own release codename, which upstream repositories
  don't recognize. See `run/inc/pkg/docker.sh` for how the codename is chosen.

- The bootstrap only runs on x86_64, so `arch=amd64` is safe.

## Example

```bash
#!/usr/bin/env bash

#
# Add mise's official package registry to APT.
#
# https://mise.jdx.dev/installing-mise.html#apt
#

print_step "Adding mise's official package registry."

superdo mkdir -p -m 755 /etc/apt/keyrings
wget -nv -O- https://mise.jdx.dev/gpg-key.pub | superdo tee /etc/apt/keyrings/mise-archive-keyring.asc > /dev/null
superdo chmod go+r /etc/apt/keyrings/mise-archive-keyring.asc

echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/mise-archive-keyring.asc] https://mise.jdx.dev/deb stable main" | superdo tee /etc/apt/sources.list.d/mise.list > /dev/null
```

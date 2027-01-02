# Bootstrap

<!-- Agents MUST read `./AGENTS.md`. This document is primarily for humans. -->

**Provisioning scripts for my local development environment.**

## ☑️ Requirements

- Debian-based Linux distribution (REQUIRED)
- Bash (REQUIRED)
- Git (REQUIRED)
- Make (OPTIONAL)

WSL is no longer supported.

## 📦 Installation

1.  Clone this repository on the target machine.

2.  From the root directory of this repository, run `make install` or
    `./run/install`.

    You'll be prompted to type one of `cli`, `tui`, or `gui`. For
    non-interactive use, pass the value to the `--profile` option.

    ```
    ./run/install --profile=gui
    ```

See below for the list of tools installed in each profile.

> [!TIP]
> `./run/install` is designed to be idempotent. It can be safely re-run at any
> time to update to the latest changes in the bootstrap config.

## 🗑️ Uninstallation

Programs that were installed by earlier versions of the bootstrapper, but are no
longer, can be removed by running `make uninstall` or `./run/uninstall`. Each
step is skipped if its program is not installed, so it is safe to re-run.

The following programs are uninstalled:

- `aider`
- `claude` (the npm package only; the native binary is installed in its place)
- `cline` (your Cline data is left in place)
- `continue` (your Continue data is left in place)
- `cursor-cli` (your Cursor data is left in place)
- `cursor-gui`, and its package registry (your Cursor data is left in place)
- `grist-desktop` (documents and app settings are left in place)
- `hermes-agent` (your Hermes configuration and data are left in place)
- `jabba`, and the JDKs it installed (mise installs JDKs in its place)
- `nvm`, and everything installed under it (mise installs Node.js and the npm
  CLIs in its place)
- `openclaw` (your OpenClaw configuration and data are left in place)
- `qwen-code` (your Qwen Code configuration and data are left in place)
- `sourcegit`, and its package registry (your SourceGit data is left in place)
- `t3code` (your T3 Code data and settings are left in place)
- `teams-for-linux`, and its package registry (settings are left in place)
- `vscode-insiders` (your settings and extensions are left in place)
- `vscodium`, and its package registry (your VSCodium data is left in place)
- `warp`, and its package registry (your Warp data is left in place)

## 💻 Programs

The following programs are installed. The profile names describe the shape of
the target _environment_ rather than the format of the _programs_ themselves.

- The `cli` profile installs a minimal toolset for simple, programmatic
  execution in headless environments. It is intended for use in devcontainers
  and other isolated environments where agents may be operated. `vim-tiny`
  also ships here, which may come in handy for humans who need to edit things
  like `.gitconfig` files.

- The `tui` profile is intended for use in environments where the primary
  interface is a terminal. It includes TUI programs like `lazygit`, but also
  non-interactive CLIs like `aws`, `ffmpeg`, and `terraform` — heavier tools
  that you might want to keep out of reach of agents.

- The `gui` profile installs everything in the `cli` and `tui` profiles plus
  graphical applications, browsers, and code editors.

The profiles are cumulative — `cli` ⊆ `tui` ⊆ `gui`.

| Program                      | CLI | TUI | GUI |
|------------------------------|-----|-----|-----|
| `amdgpu-top`                 | —   | ✅  | ✅  |
| `apt-transport-https`        | ✅  | ✅  | ✅  |
| `aws`                        | —   | ✅  | ✅  |
| `bruno`                      | —   | —   | ✅  |
| `bzip2`                      | ✅  | ✅  | ✅  |
| `ca-certificates`            | ✅  | ✅  | ✅  |
| `chrome`                     | —   | —   | ✅  |
| `claude`                     | —   | ✅  | ✅  |
| `codespell`                  | ✅  | ✅  | ✅  |
| `copilot`                    | —   | ✅  | ✅  |
| `ctop`                       | —   | ✅  | ✅  |
| `curl`                       | ✅  | ✅  | ✅  |
| `deja-dup`                   | —   | —   | ✅  |
| `delta`                      | —   | —   | ✅  |
| `diffie`                     | —   | —   | ✅  |
| `dig`                        | ✅  | ✅  | ✅  |
| `dive`                       | —   | ✅  | ✅  |
| `docker`                     | —   | ✅  | ✅  |
| `docker-credential-pass`     | —   | ✅  | ✅  |
| `docker-mcp`                 | —   | ✅  | ✅  |
| `drawio`                     | —   | —   | ✅  |
| `dropbox`                    | —   | —   | ✅  |
| `edge`                       | —   | —   | ✅  |
| `editorconfig-checker`       | ✅  | ✅  | ✅  |
| `ffmpeg`                     | —   | ✅  | ✅  |
| `file`                       | ✅  | ✅  | ✅  |
| `firefox`                    | —   | —   | ✅  |
| `frame0`                     | —   | —   | ✅  |
| `gh`                         | ✅  | ✅  | ✅  |
| `gh-dash`                    | —   | ✅  | ✅  |
| `ghostty`                    | —   | —   | ✅  |
| `ghostscript`                | ✅  | ✅  | ✅  |
| `git`                        | ✅  | ✅  | ✅  |
| `git-delta`                  | ✅  | ✅  | ✅  |
| `git-lfs`                    | ✅  | ✅  | ✅  |
| `gnupg`                      | ✅  | ✅  | ✅  |
| `herdr`                      | —   | ✅  | ✅  |
| `htop`                       | —   | ✅  | ✅  |
| `hunk`                       | —   | ✅  | ✅  |
| `icoutils`                   | ✅  | ✅  | ✅  |
| `inotify-tools`              | ✅  | ✅  | ✅  |
| `inshellisense`              | —   | ✅  | ✅  |
| `insomnia`                   | —   | —   | ✅  |
| `ip`                         | ✅  | ✅  | ✅  |
| `jdk`                        | —   | ✅  | ✅  |
| `jetbrains-toolbox`          | —   | —   | ✅  |
| `jq`                         | ✅  | ✅  | ✅  |
| `keepassxc`                  | —   | —   | ✅  |
| `lazydocker`                 | —   | ✅  | ✅  |
| `lazygit`                    | —   | ✅  | ✅  |
| `lazynpm`                    | —   | ✅  | ✅  |
| `less`                       | ✅  | ✅  | ✅  |
| `litellm`                    | —   | ✅  | ✅  |
| `lmstudio`                   | —   | —   | ✅  |
| `lsb-release`                | ✅  | ✅  | ✅  |
| `lsof`                       | ✅  | ✅  | ✅  |
| `lynx`                       | —   | ✅  | ✅  |
| `make`                       | ✅  | ✅  | ✅  |
| `maven`                      | —   | ✅  | ✅  |
| `mise`                       | ✅  | ✅  | ✅  |
| `mozilla-vpn`                | —   | —   | ✅  |
| `neovim`                     | —   | ✅  | ✅  |
| `node`                       | ✅  | ✅  | ✅  |
| `obsidian`                   | —   | —   | ✅  |
| `oh-my-posh`                 | —   | ✅  | ✅  |
| `ollama`                     | —   | ✅  | ✅  |
| `open-webui`                 | —   | —   | ✅  |
| `opencode`                   | —   | ✅  | ✅  |
| `orca`                       | —   | —   | ✅  |
| `pass`                       | —   | ✅  | ✅  |
| `php`                        | —   | ✅  | ✅  |
| `pi`                         | ✅  | ✅  | ✅  |
| `pied`                       | —   | —   | ✅  |
| `ping`                       | ✅  | ✅  | ✅  |
| `postman`                    | —   | —   | ✅  |
| `pre-commit`                 | ✅  | ✅  | ✅  |
| `procps`                     | ✅  | ✅  | ✅  |
| `proton-mail`                | —   | —   | ✅  |
| `proton-vpn`                 | —   | —   | ✅  |
| `psmisc`                     | ✅  | ✅  | ✅  |
| `python`                     | ✅  | ✅  | ✅  |
| `ripgrep`                    | ✅  | ✅  | ✅  |
| `rocm`                       | —   | ✅  | ✅  |
| `rsync`                      | ✅  | ✅  | ✅  |
| `rust`                       | —   | ✅  | ✅  |
| `shellcheck`                 | ✅  | ✅  | ✅  |
| `skills-ref`                 | ✅  | ✅  | ✅  |
| `software-properties-common` | ✅  | ✅  | ✅  |
| `sqlite3`                    | ✅  | ✅  | ✅  |
| `sqlitebrowser`              | —   | —   | ✅  |
| `ssh`                        | ✅  | ✅  | ✅  |
| `tar`                        | ✅  | ✅  | ✅  |
| `terraform`                  | —   | ✅  | ✅  |
| `tmux`                       | ✅  | ✅  | ✅  |
| `unzip`                      | ✅  | ✅  | ✅  |
| `vim`                        | ✅  | ✅  | ✅  |
| `voxd`                       | —   | —   | ✅  |
| `vscode`                     | —   | —   | ✅  |
| `wget`                       | ✅  | ✅  | ✅  |
| `winc`                       | —   | —   | ✅  |
| `xpdf-reader`                | —   | ✅  | ✅  |
| `xz`                         | ✅  | ✅  | ✅  |
| `zed`                        | —   | —   | ✅  |
| `zellij`                     | —   | ✅  | ✅  |

## 📓 Developer documentation

See the [contributing guidelines](./CONTRIBUTING.md).

-----

Copyright © 2020-present Kieran Potts, [MIT license](./LICENSE.txt)

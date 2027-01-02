# Changelog

## [Unreleased]

- Stop installing Grist Desktop, and uninstall it via `./run/uninstall`.
- Stop installing T3 Code, and uninstall it via `./run/uninstall`.
- Stop installing Teams for Linux, and uninstall it and its package registry via
  `./run/uninstall`.
- Stop installing Cline, and uninstall it via `./run/uninstall`.
- Stop installing Continue CLI, and uninstall it via `./run/uninstall`.
- Stop installing Cursor CLI and the Cursor editor, and uninstall them via
  `./run/uninstall`.
- Stop installing Hermes Agent, and uninstall it via `./run/uninstall`.
- Stop installing OpenClaw, and uninstall it via `./run/uninstall`.
- Stop installing Qwen Code, and uninstall it via `./run/uninstall`.
- Stop installing Warp, and uninstall it and its package registry via
  `./run/uninstall`.
- Stop installing SourceGit, and uninstall it and its package registry via
  `./run/uninstall`.
- Stop installing VSCodium, and uninstall it and its package registry via
  `./run/uninstall`.
- Stop installing VS Code Insiders, and uninstall it via `./run/uninstall`.
- Stop installing PHP and phpenv, and uninstall them, including every PHP
  version, via `./run/uninstall`.
- Skip the Ollama installer when the latest version is already installed.

## [1.14.0] - 2027-01-02

- Install Node.js and the JDKs via mise, instead of NVM and Jabba.
- Uninstall NVM and Jabba, and everything installed under them, via
  `./run/uninstall`.
- Install the Pi, Cline, Copilot, Hunk, Continue and Qwen Code CLIs through
  mise's npm backend, so that they stay available when the Node.js version
  changes.
- Install inshellisense with NPM into `~/.local`, for the same reason.
- Fix mise not being activated, and inshellisense not starting, when the
  dotfiles' `local.bashrc` is in use.
- Install diffie (`diffie`), in the `gui` profile.
- Install Winc (`winc`), in the `gui` profile.
- Install Ghostscript (`gs`), via APT, in every profile.
- Update OpenClaw in place with `openclaw update` when it is already installed,
  instead of re-running the installer.
- Install the SQLite shell (`sqlite3`), via APT, in every profile.
- Install DB Browser for SQLite (`sqlitebrowser`), via APT, in the `gui`
  profile.
- Install Grist Desktop (`grist-desktop`), in the `gui` profile.
- Renamed `bootstrap` agent skill.
- Bump pinned Node.js from v26.12.1 to v26.15.1, for the December 2026 security
  fixes.
- Fix the HashiCorp registry step failing when the GnuPG trust database names
  keys that are not in the HashiCorp keyring.
- Fix `apt update` rejecting the Warp registry after Warp rotated its signing
  key. The key is now re-fetched on every run.
- Fix the Rust step failing when the dotfiles' `local.bashrc` is in use. The
  bootstrapper no longer sources `~/.bashrc`, which also loaded local secrets
  into the run.

## [1.13.2] - 2026-10-29

- Fix `GPG_TTY` not being set by `~/.bashrc` when the dotfiles' `local.bashrc`
  is in use. Its commented-out `#export GPG_TTY` line matched the duplicate
  check, so the real line was never written.
- Write `export GPG_TTY=$(tty)` literally, so each shell sets its own terminal,
  instead of the terminal (or "not a tty") of the bootstrap run.
- Do not launch `gpg-agent` from `~/.bashrc` in the `cli` profile, where the
  host's agent is used instead.

## [1.13.1] - 2026-10-29

- Fix NVM not being loaded by `~/.bashrc` when the dotfiles' `local.bashrc` is
  in use. Its commented-out `#export NVM_DIR` line matched the duplicate check,
  so the real lines were never written.
- Maintain the `~/.nvm/current` symlink to the default Node.js version, so
  `~/.nvm/current/bin` can be put on PATH for processes that do not read shell
  startup files.

## [1.13.0] - 2026-10-29

- Install Claude Code via the native installer, instead of as a global NPM
  package.
- Uninstall the NPM package of Claude Code, from every NVM-managed Node.js
  version.

## [1.12.0] - 2026-10-28

- Print the GitHub Releases helpers' errors (eg. on hitting the API rate limit)
  to stderr, so they show in the log instead of being swallowed by the calling
  step's `$(...)`.
- Stop piping `gh_latest_tag`/`gh_latest_release_tag` through `sed` in install
  steps, which masked their failure and let the step continue with a bad
  version.

## [1.11.0] - 2026-10-28

- Add `./run/uninstall` (and `make uninstall`) for removing legacy programs.
- Uninstall Aider.
- Install ripgrep from the upstream GitHub release `.deb`.
- Install Neovim from the upstream release tarball (`/opt/nvim`), instead of
  APT.
- Preseed the VS Code package's debconf prompt, which otherwise stalls
  away-from-keyboard runs.
- Bump pinned Node.js from v26.10.0 to v26.12.1, as required by OpenClaw.
- Don't start open-webui automatically.
- Activate the pinned Node.js before running the OpenClaw installer, which
  otherwise falls back to a stale NVM-managed v26.10.0 that the package rejects.

## [1.10.0] - 2026-10-28

- Install mise (`mise`) in the `cli` profile, and activate it in `~/.bashrc`.
- Allow passing of `--profile` target through `make install`.

## [1.9.1] - 2026-10-05

- Remove debugging flag

## [1.9.0] - 2026-10-05

- Fix key rotations.
- Fix Obsidian install.
- Install Node.js 26, set as default (required by OpenClaw).
- Install Herdr (`herdr`) in the `tui` profile.
- Install T3 Code (`t3code`) in the `gui` profile.
- Install Hunk (`hunk`) in the `tui` profile.
- Refresh the HashiCorp and Microsoft APT signing keys on every run (and restore
  Edge's `signed-by`), so upstream key rotations no longer break `apt update`.

## [1.8.0] - 2026-10-02

**Added**
- Install Delta (`delta`, the Zed agentic development environment) in the `gui`
  profile.
- Install Teams for Linux (`teams-for-linux`) in the `gui` profile, via its
  official APT repository.

**Changed**
- Merge the `apt` agent skill into `install-step` and rename it to
  `bootstrap-program`.
- Reclassify Pi Coding Agent (`pi`) from `tui` to `cli`, so it is available to
  coding agents in headless containers (it can be used programmatically).
- Replace stale `docs/tools.md`, `docs/installation.md`, and
  `docs/requirements.md` references with pointers to the corresponding sections
  of the root `README.md` (the profile table, installation, and requirements
  content moved out of `docs/`).
- Tighten the `pkg/*` registry rule to cover TUI-only repos too, and reclassify
  `pkg/docker.sh` and `pkg/hashicorp.sh` from `step` to `tui_step` so the `cli`
  profile no longer registers repositories (Docker, HashiCorp) it never installs
  from.
- Disabled git-delta installation due to binary name conflict with Delta agentic
  code editor.

**Fixed**
- `is reinit` inshellisense after every update, so stale caches are destroyed.
- Correct the non-interactive install example (`make install --profile=gui` was
  rejected by `make`); use `./run/install --profile=gui` in `README.md` and
  `docs/development/debugging.md`.
- Lint `run/version` in CI (it was missing from the ShellCheck workflow's file
  set) and align the documented `shellcheck` command in `AGENTS.md` with what CI
  lints (add `run/bootstrap` and `run/version`).
- Document the `util/*` general-utilities block in the `run_install_steps`
  header comment (it was omitted from the sequence description).

## [1.7.1] - 2026-08-12

**Fixed**
- Invalid version command in `vim-tiny` install script in devcontainer build.

## [1.7.0] - 2026-08-12

This release focuses on installing additional CLI utilities that may not be
present in environments based on lightweight container images such as Debian
Bookworm.

**Added**
- Install Vim (`vim-tiny`) in the `cli` profile, alongside Neovim's `tui`
  install.
- Install less in the `cli` profile.
- Install procps in the `cli` profile.
- Install psmisc in the `cli` profile.
- Install lsof in the `cli` profile.
- Install file in the `cli` profile.
- Install the OpenSSH client in the `cli` profile.
- Install DNS lookup utilities (`dig`, `host`, `nslookup`) in the `cli` profile.
- Install iproute2 (`ip`) in the `cli` profile.
- Install ping in the `cli` profile.
- Install rsync in the `cli` profile.
- Install bzip2 in the `cli` profile.
- Install XZ Utils (`xz`) in the `cli` profile.

## [1.6.0] - 2026-08-10

This release focused on extensive refactoring. In addition to the final
featureset, experimental changes including introducing per-tool install
prompts (ultimately rejected), a sibling `./run/update` script (also rejected),
and various designs for the installation profiles.

**Added**
- Add required installation `--profile`, must be one of: `cli`, `tui`, `gui`.
- Install Zellij (`tmux` alternative).
- Install FFmpeg.
- Install Dive (Docker image inspector).
- Install EditorConfig Checker (`ec`).
- Install Lynx text-only web browser.
- Install `gh-dash` (TUI for GitHub CLI).
- Install Inshellisense.
- Install `lazynpm`.
- Install Rust and Cargo via Rustup.
- Install `amdgpu_top`.
- Install Orca screen reader
- Install Pied (UI for Piper)
- Install Voxd.
- Install LiteLLM.
- Install docker-credential-pass and wire it up as a `docker pass` CLI plugin.
- Install Docker MCP Gateway (`docker mcp`).
- Install `codespell`.

**Changed**
- Rename `./run/bootstrap` to `./run/install`.
- Move `htop` to TUI installation profile.
- Enable oh-my-posh auto-updates.
- FFmpeg install no longer pulls in a MIDI soundfont
  (`--no-install-recommends`).
- Gate the Bruno, Microsoft, Mozilla, SourceGit, VSCodium, and Warp APT
  registries behind the GUI installation profile.
- Run `editorconfig-checker` and `codespell` in CI.

**Fixed**
- Add guard to protect against injection of `.npmrc` settings that are
  incompatible with NVM.
- `step()` now explicitly turns `-u`/`pipefail` back off inside the per-step
  sub-shell. Bash sub-shells inherit every option from the parent shell, so the
  entry point's fully-strict mode (`set -euo pipefail`) was leaking into
  every step. This had consequences when subsequent steps did things like
  re-source the user's real `~/.bashrc` and fail on an unset variable
  referenced by a third-party init script (eg. for inshellisense).
- Change `oh-my-posh enable autoupgrade` to `oh-my-posh enable upgrade`,
  the new CLI option.
- Pass `--` to `grep -E` in `gh_asset_url`, so an asset-matching
  pattern that starts with `-` (eg. Pied's `-x86_64\.tar\.gz$`) is not
  wrongly parsed as `grep` options.
- Fix use of `sudo` (→ `superdo`) for ROCm and Microsoft Edge installs.
- Fix clone of `~/.phpenv` and the `php-build` plugin if `git pull` fails due
  to the default branch changing on an existing checkout — it had been changed
  from `master` to `main`.
- `gh_latest_tag`/`gh_asset_url` now query the GitHub API via the authenticated
  `gh` CLI instead of unauthenticated `curl` (60/hour), falling back to `curl`
  only if `gh` isn't installed/authenticated. A full bootstrap run makes enough
  GitHub Releases API calls on its own to exhaust the unauthenticated limit
  (5,000 requests/hour) partway through.
- Both `gh_latest_tag`/`gh_asset_url` functions now also fail loudly with a
  rate-limit hint if no tag/asset is found, instead of returning empty.
- Add `gh_latest_release_tag`, and use it in the Docker MCP Gateway install.
  Every `docker/mcp-gateway` release is flagged as a pre-release, so it
  can't use `gh_latest_tag`'s `/releases/latest` endpoint. It had its own
  inline unauthenticated `curl` call to the full releases list, bypassing the
  `gh` CLI hardening.
- Retry `apt-get update` up to 3 times in the system update step. A
  third-party APT mirror mid-sync can transiently fail the fetch.

## [1.5.0] - 2026-07-24

This release ported programs from the sibling bootstrap script in
my private enterprise account.

**Added**
- Install Déjà Dup Backups.
- Install Draw.io.
- Install Dropbox.
- Install Obsidian.
- Install Aider.
- Install Bruno.
- Install Cline.
- Install Continue.
- Install Cursor (both CLI and GUI).
- Install Frame0.
- Install Hermes Agent.
- Install Insomnia.
- Install Jetbrains Toolbox.
- Install LM Studio.
- Install Ollama.
- Install Open Web UI.
- Install OpenClaw.
- Install Postman.
- Install Qwen Code.
- Install SourceGit.
- Install VS Code Insiders.
- Install VSCodium.
- Install Warp.
- Install `htop`.
- Install `icoutils`.
- Install inotify tools.
- Install `jq`.

## [1.4.0] - 2026-07-24

This release sees the removal of Docker Desktop. On Linux it runs its own
daemon in a VM and hijacks the active Docker CLI context, flipping it to
`desktop-linux` while running, `default` when stopped. This conflicted with
the native Docker Engine and broke tools that follow the default daemon —
notably VS Code devcontainers, which failed to start whenever Docker Desktop
was not running. The native engine alone is simpler and avoids the conflict.

**Removed**
- Remove Docker Desktop.

**Added**
- Install `lazydocker` and `ctop`.
- Install `pass` in all environments.
- Install the Pi coding agent harness.
- Install XPDF Reader.

## [1.3.5] - 2026-06-08

**Fixed**
- Guard against missing systemd.

## [1.3.4] - 2026-06-08

**Fixed**
- Select appropriate Linux distro target for Docker.
- Export `phpenv` bin to `PATH`.
- Export `~/.local/bin` to `PATH`, so `poetry`/`pipx` binaries are immediately
  available.

## [1.3.3] - 2026-06-08

**Fixed**
- Fix nbound variables.
- Fix reading of ubuntu package registries from plain debian distros.

**Improved**
- Skip some package registries required only for GUI apps.

## [1.3.2] - 2026-06-08

**Fixed**
- Add fallback for missing `ID_LIKE` env var from `/etc/os-release`.

## [1.3.1] - 2026-06-08

**Fixed**
- Fix system check (failed on Debian bookworm).

## [1.3.0] - 2026-06-08

**Added**
- Add `--gui` feature toggle to opt-in to GUI program installs.
- Install Ghostty.
- Install `ripgrep`.
- Install GitHub CLI (`gh`).
- Add Zed settings.
- Add pre-commit hooks.

**Removed**
- Remove `git-secrets`.

**Changed**
- Rename entry script from `run/bootstrap.sh` to `run/bootstrap`.

## [1.2.0] - 2026-05-15

**Added**
- Install `rocm-smi`.
- Install `pre-commit` Git hook framework.

**Changed**
- Rename container name: `kieranpotts/devenv` → `kieranpotts/devcontainer`.

## [1.1.0] - 2026-04-06

- Small fixes.

## [1.0.0] - 2026-03-20

- Initial release.
- Docker-aware scripts.

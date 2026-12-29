# Bootstrap

Provisioning scripts for a standard local development environment on a
Debian-based Linux – including Ubuntu 24.04 LTS under WSL2.

The scripts are idempotent – safe to re-run to pick up new changes.

The bootstrap script can be used to provision host environments, or to create
an image for a containerized development environment. In fact, tagged releases
of this repo are used to pin builds of the `docker-devcontainer` image —
see <https://hub.docker.com/r/kieranpotts/docker-devcontainer>.

> [!IMPORTANT]
> The capitalized words REQUIRED, MUST, MUST NOT, RECOMMENDED, SHOULD,
> SHOULD NOT, OPTIONAL, and MAY are to be interpreted as described in
> [IETF RFC 2119](https://www.ietf.org/rfc/rfc2119.txt).

## Tech stack

- Bash, targeting Debian-based Linux (`apt`, `dpkg`).

- ShellCheck for static analysis.

## Project structure

- **`run/install`** — Entry script for provisioning a machine from scratch,
  or re-running to pick up updates.

- **`run/uninstall`** — Entry script for removing programs that earlier versions
  of `run/install` installed but no longer do.

- **`run/bootstrap`** — DEPRECATED. A thin wrapper that execs `run/install`,
  kept for machines/images pinned to older tags. New references MUST use
  `run/install` directly.

- **`run/inc/fn/`** — Shared helper functions.

- **`run/inc/var/`** — Shared variables.

- **`run/inc/sys/`** — Compatibility checks, APT setup, system updates,
  upgrades, and teardown.

- **`run/inc/util/`** — General utilities (curl, git, gnupg, wget, …).

- **`run/inc/exec/`** — Language runtimes (Node, JDK, PHP, Python).

- **`run/inc/pkg/`** — Third-party APT repository registration.

- **`run/inc/web/`** — Web browsers.

- **`run/inc/app/`** — GUI/end-user applications.

- **`run/inc/dev/`** — Developer tooling (Claude, Copilot, lazygit, …).

- **`run/inc/ops/`** — Ops tooling (AWS CLI, Terraform).

- **`run/inc/phy/`** — Hardware-related tooling (eg. ROCm).

- **`docs/`** — Developer documentation.

## Tools

- **`make install PROFILE=<cli|tui|gui>`** — Provision a target machine from
  scratch.

- **`./run/install --help`** — Print the usage banner.

- **`make uninstall`** — Remove programs the bootstrapper no longer installs.

- **`make version`** — Tag a release point. Interactive. Moves the
  `CHANGELOG.md` "Unreleased" entries under the new version, commits, and
  creates an annotated tag, without pushing.

- **`shellcheck -x --severity=warning run/**/*.sh run/install run/uninstall run/bootstrap run/version`**
  — Lint shell scripts, at the same threshold CI enforces.

- **`ec`** (editorconfig-checker) — Validate files against `.editorconfig`.
  Configured by `.editorconfig-checker.json`, which disables only the
  IndentSize check.

- **`codespell --skip='./.git'`** — Check for common misspellings.

`shellcheck`, `ec`, and `codespell` all run in CI on every push.

- **`make format`** — Format the Markdown files, in place. To format only some
  files, run `./run/format <file>...` directly.

## Rules

- MUST keep every script idempotent. Running `./run/install` repeatedly
  must converge, not duplicate, work.

- MUST call `print_step "…"` as the first non-comment line of every install
  step, so the run is self-narrating.

- MUST use the `superdo` helper instead of `sudo` directly, so scripts work
  both as root (eg. for Docker builds) and as a regular user (for local
  installs).

- MUST source every new install script from `run_install_steps` (in
  `run/inc/fn/install-steps.sh`) in the correct group, sorted alphabetically
  within that group. First-time-only steps (system checks, base `util/*`
  installs) are the exception and live inline in `run/install`. Alphabetical
  order is by filename regardless of which wrapper the call uses — do not
  group by profile.

- MUST declare profile membership at the call site, never inside a step
  file. An install step MUST NOT branch on the profile to decide whether it
  runs at all. If it does not belong in a profile, it is simply not called
  with that profile's wrapper.

  A step MAY still call `is_cli_profile` to adjust its own behavior once
  it is already running — eg. skipping a check that can only pass on real
  hardware, inside a step shared across every profile via `cli_step`.
  This is the rare exception, not membership by another name. The step
  still runs in every profile either way, only what it does once running
  changes.

- MUST use `cli_step` only for a step that belongs in a minimal,
  unattended, headless coding agent container — not merely "something most
  workstations want". `tui_step` is the safe default. Use `gui_step` when
  the tool needs a display. Update the `## 💻 Programs` table in `README.md`
  to match whichever you choose.

- MUST call a `pkg/*` registry via `gui_step` when every package that
  registry serves is itself a `gui_step`, and via `tui_step` when every
  package it serves is a `tui_step`. Registering a repository the run can
  never install from only slows down `apt update` and adds a key to the
  machine (or image) for nothing.

- MUST target Debian-based distros only. Do not add steps that assume other
  package managers besides APT.

- MUST NOT commit ad-hoc one-off scripts to `run/inc/`. Each file installs
  or configures one named tool.

- SHOULD resolve upstream versions at run time, not pin them. Steps that
  install from GitHub releases use `gh_latest_tag`/`gh_asset_url` (see
  `run/inc/fn/gh-release.sh`), APT steps take whatever the registry serves,
  and npm globals install the current tag. Re-running the bootstrap is
  therefore how a machine gets upgraded, and two builds of the same
  bootstrap tag are not byte-identical.

  The reproducibility pin is the git tag on _this_ repository, which fixes
  the install _logic_ — `docker-devcontainer` builds against a tag, not
  against `latest/dev`. Pin an individual upstream version only when a
  specific build has to be reproduced exactly, or when a known-bad upstream
  release has to be avoided, and record why in a comment beside the pin.

- SHOULD restore the original working directory and clean up any temporary
  directories created during an install step.

- SHOULD add an "[Unreleased]" entry to `CHANGELOG.md` when adding,
  removing, or materially changing an install step.

- SHOULD add a row to `NOTES.md` when adding or removing an install
  step, so the comparison against the private `hacksltd` bootstrapper
  doesn't fall out of sync.

- SHOULD update the `## 💻 Programs` table in `README.md` when adding,
  removing, or reclassifying an install step (moving it between `cli_step`,
  `tui_step`, and `gui_step`), so the CLI/TUI/GUI table stays a trustworthy
  summary of `run_install_steps`.

- Agents SHOULD use `tmp/` at the repository root as their scratchpad. Create
  the directory as needed. Git ignores its contents.

## Skills

The following skills, scoped to this project, are installed in the
`.agents/skills/` directory:

- [`.agents/skills/bootstrap-program/SKILL.md`](./.agents/skills/bootstrap-program/SKILL.md).
  Add, change, or remove a tool in the bootstrap scripts, and apply this
  project's conventions for invoking APT from them.

## References

The following technical standards (TS) govern this project. Fetch and ingest
the relevant standards as-and-when required for the task at hand.

- [**TS-9: Version Control**](https://kieranpotts.com/standards/009/AGENTS.md)
- [**TS-31: Unix Shells and POSIX Standards**](https://kieranpotts.com/standards/031/AGENTS.md)
- [**TS-32: Bash**](https://kieranpotts.com/standards/032/AGENTS.md)
- [**TS-58: Docker**](https://kieranpotts.com/standards/058/AGENTS.md)

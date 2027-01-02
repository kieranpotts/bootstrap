# Bootstrap

The procedure for adding a tool to the bootstrap provisioning run, changing
how an existing tool is installed, or removing one.

The skill walks an agent through the whole change, not just writing the shell
script. Start with a clean working tree, because the agent doesn't check for
uncommitted changes.

## Interactivity

**🤖🧑 Interactive** — The agent works out the target program and install
profile from the context and environment, but asks you if either is in doubt. It
also asks before it runs `./run/install` on your machine, which upgrades every
package, or `./run/uninstall`, which removes programs.

For the install profile (`cli`, `tui`, or `gui`), the agent attempts to
classify the program from its man page or upstream documentation.

## Output

**🔧 In place** — When you add a program, you get a step file under `run/inc/`,
a call to it in the shared install sequence, and matching entries in
`CHANGELOG.md`, `README.md`, and `NOTES.md`. When you remove one, its step file
is rewritten to uninstall it, and is called from `./run/uninstall` instead.

The agent lints the scripts with ShellCheck and reports whether it could
smoke-test them. It leaves the changes uncommitted for you to review.

## How to invoke

> Add ripgrep to the bootstrap.

> Install lazydocker on new machines.

> Move Obsidian to the gui profile.

> Drop Insomnia from the bootstrap.

> Install ripgrep via apt.

> Check this apt command.

> Review the apt calls in this install step.

> Why does this package step prompt on a fresh machine?

## Recommended models

A mid-tier model is a good fit. Most of the work is mechanical, but classifying
a program into the right profile and choosing an install mechanism call for
judgment.

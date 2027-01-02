# Debugging

To debug the install script, redirect its output to a log file. The `2>&1`
operator merges stderr into stdout.

```sh
./run/install --profile=gui > install.log 2>&1
```

Alternatively, pipe stderr and stdout to `tee` to write the output to the log
file _and_ display it in the terminal. If you do this,
preserve `make`'s exit code, else `tee` will mask it with its own:

```sh
set -o pipefail
./run/install --profile=gui 2>&1 | tee install.log
```

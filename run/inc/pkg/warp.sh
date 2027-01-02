#!/usr/bin/env bash

#
# Add the Warp package registry.
#
# https://docs.warp.dev/getting-started/quickstart/installation-and-setup/
#

print_step "Adding Warp package registry."

# Always re-fetch the signing key, even when the registry is already configured,
# so a key rotation upstream is picked up on re-run. Otherwise `apt update`
# fails with NO_PUBKEY once Warp rotates its key.
print_info "Refreshing the Warp GPG key."

# Download and convert in a temporary directory, so a failed download leaves the
# installed key in place.
key_dir="$(mktemp -d)"
wget -qO "${key_dir}/warp.asc" https://releases.warp.dev/linux/keys/warp.asc
gpg --dearmor -o "${key_dir}/warpdotdev.gpg" "${key_dir}/warp.asc"
superdo install -D -o root -g root -m 644 "${key_dir}/warpdotdev.gpg" /etc/apt/keyrings/warpdotdev.gpg
rm -rf "${key_dir}"

# Add registry.
superdo sh -c 'echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/warpdotdev.gpg] https://releases.warp.dev/linux/deb stable main" > /etc/apt/sources.list.d/warpdotdev.list'

print_success "Warp's Debian package registry added to APT sources."

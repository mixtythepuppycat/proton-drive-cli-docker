#!/usr/bin/env bash
set -euo pipefail

GPG_KEY_NAME="${GPG_KEY_NAME:-proton-cli}"

# Ensure the consolidated home directory and strict GPG permissions exist
mkdir -p "${HOME}/.gnupg"
chmod 700 "${HOME}/.gnupg"

# Initialize GPG key and pass store only if they don't already exist in /data
if ! gpg --list-secret-keys "${GPG_KEY_NAME}" >/dev/null 2>&1; then
    gpg --batch --passphrase '' --quick-gen-key "${GPG_KEY_NAME}" default default never
    pass init "${GPG_KEY_NAME}"
fi

exec proton-drive "$@"
#!/usr/bin/env bash
# Pull the latest version of the dotfiles and re-run the bootstrapper.

set -euo pipefail

cd ~/.dotfiles || exit 1

# Refuses to continue, rather than overwriting, if local changes are in the way
echo "Pulling the latest version of the repo"
git pull --ff-only

echo "Running the bootstrapper"
exec ./bootstrap.sh

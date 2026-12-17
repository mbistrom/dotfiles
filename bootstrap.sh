#!/usr/bin/env bash
# Set up the dotfiles on this machine. Safe to run more than once.
# Written for bash, as zsh may not be installed yet (and macOS ships bash 3.2).

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

info() { printf "${RED}### ${GREEN}%s${NC}\n" "$*"; }
error() { printf "${RED}### %s${NC}\n" "$*" >&2; }

# Symlink ~/.dotfiles/$1 to ~/$1, backing up any real file already there
link() {
    local src="${HOME}/.dotfiles/${1}"
    local dest="${HOME}/${1}"

    if [[ -e "${dest}" && ! -L "${dest}" ]]; then
        local backup
        backup="${dest}.backup.$(date +%Y%m%d%H%M%S)"
        info "Backing up existing ${dest} to ${backup}"
        mv "${dest}" "${backup}"
    fi
    ln -sfn "${src}" "${dest}"
}

info "Creating necessary folders"
mkdir -p ~/.local/{bin,share}

info "Creating symlinks for dotfiles"
link .zshrc
link .gitconfig
link .local/bin/update-zsh-plugins

# eza is a nice-to-have that older distros don't package, so don't fail without it
info "Installing dependencies"
if [[ ${OSTYPE} == darwin* ]]; then
    if ! command -v brew > /dev/null; then
        error "Homebrew not found - Please install it!"
        exit 1
    fi
    info "macOS detected - Using Homebrew"
    brew install git
    brew install eza || error "Could not install eza - Continuing without it"
elif command -v apt-get > /dev/null; then
    info "Debian-based distro detected - Using APT"
    sudo apt-get update
    sudo apt-get -y install git zsh
    sudo apt-get -y install eza || error "Could not install eza - Continuing without it"
elif command -v yum > /dev/null; then
    info "Red Hat-based distro detected - Using Yum"
    sudo yum -y install git zsh util-linux-user
    sudo yum -y install eza || error "Could not install eza - Continuing without it"
else
    error "No package manager detected - Cannot install dependencies - Exiting"
    exit 1
fi

info "Installing/updating ZSH plugins"
~/.local/bin/update-zsh-plugins

zsh_path="$(command -v zsh)"
if [[ "${SHELL:-}" != "${zsh_path}" ]]; then
    info "Changing default shell to ZSH"
    sudo chsh -s "${zsh_path}" "$(whoami)"
fi

info "Starting ZSH..."
exec zsh

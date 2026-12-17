# Aliases

# Set LS to use colorized outputs
export CLICOLOR=1
alias ls="ls --color=auto"

# Default to detailed file listing, including hidden files
alias ll="ls -lahF"

# If eza (or its unmaintained predecessor exa, on older distros) is installed,
# use it instead of LS. (eza shows no type markers with a plain -F)
if command -v eza &> /dev/null; then
	alias ls="eza"
	alias ll="eza -lah --classify=always"
elif command -v exa &> /dev/null; then
	alias ls="exa"
	alias ll="exa -lahF"
fi

# Get macOS Software Updates, and update Homebrew
if [[ $OSTYPE == darwin* ]]; then
	alias update='sudo softwareupdate -i -a; brew update; brew upgrade; brew cleanup;'
fi

# Always enable colored `grep` output
# Note: `GREP_OPTIONS="--color=auto"` is deprecated, hence the alias usage.
alias grep='grep --color=auto'

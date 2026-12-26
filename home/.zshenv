# ~/.zshenv is symlinked to this file

# Read Node from package.json's devEngines.runtime, and pnpm from packageManager.
export MISE_IDIOMATIC_VERSION_FILE_ENABLE_TOOLS="node,pnpm"
# Shims rather than `mise activate`, so that scripts and agents' shells get them too.
# Last, so that mise's ruby doesn't replace the system one.
export PATH="$PATH:$HOME/.local/share/mise/shims"

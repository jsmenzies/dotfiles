export CARGO_HOME="$XDG_CONFIG_HOME/cargo"
export RUSTUP_HOME="$XDG_CONFIG_HOME/rustup"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"
export GRADLE_USER_HOME="$XDG_CONFIG_HOME/gradle"
export BUN_INSTALL="$XDG_CONFIG_HOME/bun"
export BUN_INSTALL_CACHE_DIR="$XDG_CACHE_HOME/bun/install"
export GOPATH="$XDG_DATA_HOME/go"
export DOTNET_CLI_HOME="$XDG_DATA_HOME/dotnet"
export NUGET_PACKAGES="$XDG_CACHE_HOME/nuget/packages"
export PI_CODING_AGENT_DIR="$XDG_CONFIG_HOME/pi/agent"
export CLAUDE_CONFIG_DIR="$XDG_CONFIG_HOME/claude"

if [[ -f "$HOME/.unity/env" ]]; then
  source "$HOME/.unity/env"
fi

# Agent shells

Start with `mise run <task>` or `mise exec -- <command>` in the project. These work
even when the agent skips `.zshrc`. Use the [official integrations](https://mise.jdx.dev/agents/shells.html)
below if plain shell commands also need the project's tools and environment.

Review each project's config before `mise trust`, then run `mise install`.
Trusted configs can execute code and expose secrets to the agent's commands.
Keep a trusted `mise` first on `PATH`. Start each command in its target directory:
changing directories midway through a command leaves its initial environment in place.

## Claude Code

```sh
claude plugin marketplace add https://mise.jdx.dev/claude-code/marketplace.json
claude plugin install mise@mise
```

Start a new session. The plugin uses `CLAUDE_ENV_FILE` to run `mise hook-env`
before Bash or Zsh commands. Skip the plugin if a manual hook already does this.
To remove it, run `claude plugin uninstall mise@mise`.

## OpenCode and Pi

Wait for mise 2026.12.20 or later. Let `mise self-update` respect the 48-hour
window. From a trusted project, verify the lookup succeeds without printing its
contents:

```sh
__MISE_REQUIRE_EXPLICIT_TRUST=agent MISE_YES=0 MISE_AUTO_INSTALL=0 \
  mise env --json --require-trust >/dev/null
```

Stop if this fails. Both adapters silently keep the inherited environment on
failure or timeout. They can add or replace variables but cannot unset inherited ones.

The two agents can share a sparse checkout. The commit below is the source of
`v2026.12.20`. Git and plugin marketplaces do not enforce mise's release delay.
Review the plugin before enabling it.

```sh
plugins="$HOME/.local/share/mise-plugins"
git clone --filter=blob:none --sparse --branch v2026.12.20 \
  https://github.com/jdx/mise.git "$plugins"
git -C "$plugins" sparse-checkout set packaging/agents/mise
git -C "$plugins" rev-parse HEAD
```

Expected commit: `fd0af48d3a53b72064f15880e5cd41867b8c353b`.

### OpenCode 2

Append this URI to the top-level `plugins` array in `config/opencode/opencode.json`.
Create the array if absent:

```json
{
  "plugins": ["file://{env:HOME}/.local/share/mise-plugins/packaging/agents/mise"]
}
```

Restart OpenCode. The plugin loads the project's environment before creating
each shell. Remove the URI and restart to disable it.

### Pi

This package replaces Pi's `bash` tool. Use only one replacement at a time.
`pi-interactive-shell` registers a separate `interactive_shell` tool.

```sh
pi install "$HOME/.local/share/mise-plugins/packaging/agents/mise"
```

Restart Pi. To undo, use `pi remove` with the same path. Both agents' settings
are linked to this repository. Review `git diff` before committing; each machine
needs the plugin checkout before loading those settings.

## Verify

In a trusted project with a known, non-secret `[env]` value, ask the agent to
print just that value and the version of a project tool using plain shell commands.
Compare with `mise exec` in the same directory. Repeat in another project with
a different value. Avoid dumping the full environment into a transcript.

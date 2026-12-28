# Dotfiles

Zsh and development tools for Apple Silicon Macs. Requires Git, Homebrew and mise.

## Bootstrap

Skillshare expects the checkout at `~/dotfiles`. Review `mise.toml` and `config/mise/config.toml` before trusting the checkout.

```sh
git clone https://github.com/jsmenzies/dotfiles.git ~/dotfiles
cd ~/dotfiles
mise trust
mise bootstrap --dry-run
mise dot diff
```

Review the plan, then apply it:

```sh
mise bootstrap
```

Open a new Zsh terminal. Run `gh auth login` if needed so mise can use GitHub CLI credentials.

For project tools in Claude Code, OpenCode and Pi, see [Agent shells](agent-shells.md).

## Maintenance

From `~/dotfiles`:

- Mirror `~/.config` under `config/`. Stage new files with `git add` so mise can link them. Claude's shared settings merge separately into `~/.config/claude/settings.json`.
- `upgrade` updates Homebrew packages, global mise tools and Antidote bundles.
- Mise checks for its own updates daily. It waits 48 hours for dated releases, except Fresh, Bun and Claude Code. Exact tool pins bypass the delay.
- `cleanup --dry-run` previews `cleanup`, which prunes unused mise versions, removes unused Homebrew dependencies and old files, then runs `mo clean` on macOS.
- `mise bootstrap packages upgrade --manager brew-cask` updates mise-managed casks.
- `mise dot diff` previews changes. `mise dot apply` applies them.
- After removing or renaming files, preview obsolete links with `mise dot apply --prune --dry-run`, then run `mise dot apply --prune`.
- `mise use -g <tool>` adds a global tool. Review `git diff` before committing.

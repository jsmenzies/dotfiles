# Dotfiles

Zsh and development tools for Apple Silicon Macs. Requires Git, Homebrew and mise.

## Bootstrap

Mise and Skillshare expect the checkout at `~/dotfiles`. Review `mise.toml` and `config/mise/config.toml` before trusting the checkout.

```sh
git clone https://github.com/jsmenzies/dotfiles.git ~/dotfiles
cd ~/dotfiles
mise trust
mise bootstrap plan --unprivileged
mise dot diff
```

Review the plan, then apply it:

```sh
mise bootstrap --only packages,dotfiles
mise install
```

Open a new Zsh terminal.

## Maintenance

From `~/dotfiles`:

- Mirror `~/.config` under `config/`. Stage new files with `git add` so mise can link them. Claude's shared settings merge separately into `~/.config/claude/settings.json`.
- `upgrade` updates Homebrew packages, global mise tools and Antidote bundles.
- `cleanup --dry-run` previews `cleanup`, which prunes unused mise versions, removes unused Homebrew dependencies and old files, then runs `mo clean` on macOS.
- `mise bootstrap packages upgrade --manager brew-cask` updates mise-managed casks.
- `mise dot diff` previews changes. `mise dot apply` applies them.
- `mise use -g <tool>` adds a global tool. Review `git diff` before committing.

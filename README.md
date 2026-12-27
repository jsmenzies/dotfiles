# Dotfiles

My Zsh and development setup for Apple Silicon Macs. Install Git, Homebrew and mise first. The shell also has WSL support, but the package list targets macOS.

## Preview

Skillshare expects the checkout at `~/dotfiles`. Review `mise.toml` and `mise/global.toml` before trusting the checkout.

```sh
git clone https://github.com/jsmenzies/dotfiles.git ~/dotfiles
cd ~/dotfiles
mise trust
mise bootstrap plan --unprivileged
mise dot diff
```

On an existing machine, back up the checkout and local configuration **before updating the checkout**. Existing links make changes visible immediately. Compare any regular `~/.config/mise/config.toml` with `mise/global.toml` and move the original to a safe place before applying the link. Review changes to existing symlinks too: mise can redirect them without prompting.

## Install

Install Fresh and Harbor through Homebrew first so `brew upgrade` manages both. Mise can hand standard casks to Homebrew, but [third-party casks are excluded](https://mise.jdx.dev/bootstrap/packages/brew-cask.html#let-homebrew-upgrade-them).

```sh
brew install --cask jsmenzies/tap/fresh thsnkhn/harbor/harbor
mise bootstrap --only packages,dotfiles
mise install
```

`mise install` reads the newly linked global config. Open a new Zsh terminal and keep the old one open until you have checked startup and SSH access. Local interactive shells use the 1Password agent when its socket exists. SSH sessions keep the forwarded agent.

## Maintain

- Run `upgrade` in Zsh to update Homebrew packages, global mise tools and Antidote bundles. On WSL it also runs apt when available.
- Run `mise dot diff` and `mise dot apply` from `~/dotfiles` after adding or moving files. Zsh files link individually, so generated caches stay local. Mise merges only the managed status line into Claude settings.
- Review `git diff` after changing global tools. `mise use -g` writes through the link into this checkout. Keep secrets out of tracked files.

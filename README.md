# Homebrew Recall

A Homebrew tap for installing [Recall](https://github.com/naofumi-fujii/recall).

Recall is a clipboard history management app that runs in the macOS menu bar.

## Installation

```bash
brew tap naofumi-fujii/recall
brew install --cask recall
```

## Uninstallation

```bash
brew uninstall --cask recall
brew untap naofumi-fujii/recall
```

## Update

```bash
brew update && brew upgrade --cask recall
```

## How the cask is updated

The [Update Cask](.github/workflows/update-cask.yml) workflow runs every hour.
When recall has a new release, it updates `Casks/recall.rb` and pushes the commit to `main`.
When there is no new release, it does nothing.

GitHub disables scheduled workflows in public repositories after 60 days without activity.
The workflow re-enables itself on each run to prevent this.
If it is disabled anyway, enable it again from the Actions tab, or run it by hand:

```bash
gh workflow enable update-cask.yml -R naofumi-fujii/homebrew-recall
gh workflow run update-cask.yml -R naofumi-fujii/homebrew-recall
```

## Links

- [Recall Repository](https://github.com/naofumi-fujii/recall)

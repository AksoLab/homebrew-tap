# Homebrew tap for Dis

[Dis](https://disein.app/) — design tool for you and your coding agents (macOS).

```sh
brew tap aksolab/tap
brew trust aksolab/tap   # Homebrew 6+ asks you to trust third-party taps
brew install --cask aksolab/tap/dis
```

Dis updates itself (`auto_updates true`), so `brew upgrade` skips it unless you pass `--greedy`.

Uninstall: `brew uninstall --cask dis` (add `--zap` to also remove settings, caches and `~/.dis`; `.dis` documents are never touched).

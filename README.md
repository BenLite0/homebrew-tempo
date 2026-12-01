# Homebrew tap for Tempo

[Tempo](https://github.com/BenLite0/tempo-player) plays Spotify, SoundCloud and your own music files in one queue, with mixes across all three and Listen together sessions.

## Install

```sh
brew install --cask benlite0/tempo/tempo
```

Homebrew asks you to trust this tap the first time. Update with `brew upgrade --cask tempo`, and remove with `brew uninstall --cask tempo` (add `--zap` to also delete Tempo's settings, caches and history; your music folder is never touched).

Tempo isn't notarized by Apple yet, so the first launch of each version needs **System Settings → Privacy & Security → Open Anyway**.

Universal app (Apple Silicon and Intel), macOS 11 or later.

This tap is updated automatically when a new Tempo release is published.

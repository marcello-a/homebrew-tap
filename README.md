# Homebrew tap for Planchette

[Planchette](https://github.com/marcello-a/Planchette) — run many AI coding agents at once,
and see which one needs you. A native macOS terminal built on Ghostty.

```sh
brew trust --cask marcello-a/tap/planchette   # Homebrew loads third-party casks only when trusted
brew install --cask marcello-a/tap/planchette
```

The app updates itself afterwards (`auto_updates`), so `brew upgrade` leaves it alone.
The release workflow of Planchette bumps `Casks/planchette.rb` after each release.

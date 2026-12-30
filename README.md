# wannabespace/homebrew-tap

Homebrew casks for [Wannabe Space](https://wannabespace.com)'s apps.

```sh
brew tap wannabespace/tap
brew install --cask final
```

| Cask | App |
| --- | --- |
| `final` | [Final](https://final.marrowkit.com), a Mac app for Claude Code, Codex, Antigravity and Grok. Apple silicon, macOS 15 or later. |

Final updates itself, so `brew upgrade` leaves it alone. `brew uninstall --cask final` keeps your chats in `~/.final`; adding `--zap` moves them to the Trash too.

## A new version

Put its `version` and the DMG's `sha256` in `Casks/final.rb`. Both are in the [release feed](https://dl.marrowkit.com/d/wannabespace/final/latest-mac-arm64.json).

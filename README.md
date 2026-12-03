# 🐝 Worklog — Homebrew tap

Mac menu-bar app that asks every 15 minutes what you're working on and gets your hours ready for Jira/Tempo.
*Italiano più sotto.*

## Install

```bash
brew tap tntano/worklog https://github.com/tnTano/worklog
brew trust tntano/worklog
brew install --cask worklog
```

Requires macOS 14 (Sonoma) or later. The app updates itself (menu → "Check for updates"); `brew upgrade --cask worklog` works too.

Uninstall: `brew uninstall --cask worklog` (add `--zap` to also delete your log and settings).

---

## Installazione

```bash
brew tap tntano/worklog https://github.com/tnTano/worklog
brew trust tntano/worklog
brew install --cask worklog
```

Serve macOS 14 (Sonoma) o successivo. L'app si aggiorna da sola (menu → "Cerca aggiornamenti"); funziona anche `brew upgrade --cask worklog`.

Disinstallare: `brew uninstall --cask worklog` (con `--zap` cancella anche log e impostazioni).

This repository only contains the Homebrew cask; the app is downloaded from the release CDN.

# brew-safe-upgrade

Upgrades everything Homebrew manages, with `--greedy`, but leaves alone the apps you have open. Those get downloaded ahead of time and updated the moment you quit them, or right away when you press their key.

One file, Python 3 standard library only, no install step. It runs on `/usr/bin/python3` from the Xcode Command Line Tools, which Homebrew already needs.

## Install

```sh
brew tap cfrolich13/smart-upgrader
brew install brew-safe-upgrade
```

Then run `brew-safe-upgrade`, or `brew safe-upgrade`. `brew upgrade` keeps it current like anything else.

## What a run does

1. Runs `brew update` once.
2. Shows a checklist of everything that's outdated. Checked items update; space unchecks one for this run, `s` holds it every time, `a` flips them all, Enter starts and `q` quits. Open apps stay checked and wait until you quit them.
3. Upgrades formulae, then every outdated app that isn't open. Homebrew 5's parallel downloads do the downloading.
4. Downloads the held-back apps with `brew fetch`, so updating them later is quick.
5. Watches the waitlist:
   - when you quit an open app, it updates it by itself
   - press an app's key to update it now; Homebrew quits it and reopens it, like a normal `brew upgrade`
   - press `A` to do that for all of them, or `q` to stop watching

## Flags

| Flag | What it does |
|---|---|
| `-n`, `--dry-run` | Show the preview and stop |
| `-y`, `--yes` | Skip the preview prompt |
| `-x NAME` | Hold back an app for this run only (repeat it or separate names with commas) |
| `--hold NAME` / `--unhold NAME` | Add to or remove from your saved hold list |
| `--holds` | Show the saved hold list |
| `--no-update` | Skip `brew update` |
| `--no-fetch` | Don't download held-back apps ahead |
| `--no-watch` | Don't wait for open apps to quit |

You can also hold things from the checklist, so these flags are mostly for scripts. NAME can be the cask token (`vivaldi`) or the app's name (`Vivaldi`). The saved list is at `~/.config/brew-safe-upgrade/holds`, one name per line. Apps on it are downloaded ahead but only updated when you press their key, because the script can't tell when an app it didn't detect gets quit.

## How it decides an app is open

It reads each cask's app bundles from `brew info --json=v2`. An app counts as open when either of these is true:

- the app's own program is running (its `CFBundleExecutable`). Background helpers inside the bundle, like 1Password's browser helper or a login item, don't count
- for command-line casks such as Claude Code, one of the cask's commands is running (any session in any terminal counts)
- macOS (`lsappinfo`) lists the app itself as running. Background-only entries are skipped, and the extra ids a cask asks Homebrew to quit only count for casks that install no app

If the app is the terminal you're running the script in, it's held back, and you can update it from another terminal.

## Good to know

- During a run, it sets `HOMEBREW_NO_ASK` (it shows its own preview), `HOMEBREW_NO_AUTO_UPDATE` after its own update, and `HOMEBREW_NO_INSTALL_CLEANUP`, so cleanup doesn't remove the downloads it saved for later. Your next normal `brew` command cleans up as usual. Nothing is changed outside the run.
- Pinned formulae are skipped, as `brew upgrade` already does.
- Updates that need admin rights ask for your password when Homebrew gets to them. Touch ID works there if you turn it on for sudo. The script tells you how if it's off, and it never changes that file for you.
- Command-line tools are never stopped for you. Close them and they update right after, or press their key: sessions already running keep the old version until you restart them.

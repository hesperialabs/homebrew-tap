# homebrew-tap

Homebrew tap for MacThermal, MacPower and Keepalive.

## How to Add the Tap

To tap this repository to your Homebrew installation:

```sh
brew tap hesperialabs/tap
```

---

## Formulae (Command-Line Tools)

### MacThermal (CLI)

A command-line macOS temperature and fan-speed analyzer that reads SMC keys directly via IOKit.

- **Source Code:** [hesperialabs/macthermal](https://github.com/hesperialabs/macthermal)
- **Installation:**
  ```sh
  # Direct install
  brew install hesperialabs/tap/macthermal

  # Or after tapping:
  brew install macthermal
  ```

---

## Casks (GUI Applications)

These packages require `--cask` to install.

### Keepalive

Keep your Mac awake for a timed session, a download or a recurring schedule.
Click the cup to start or stop, Option-click for the session panel, or
right-click for the menu. Requires macOS 14 or later on Apple silicon or Intel.

```sh
brew install --cask hesperialabs/tap/keepalive
brew update && brew upgrade --cask hesperialabs/tap/keepalive
```

**Moving from KaiCorpLabs?** Finish your current session and review the
[cask](Casks/keepalive.rb) first. If Homebrew still lists `kaicorplabs/tap` as
the source, these commands switch the installation without deleting preferences.
Skip the first line if you already have the Hesperia Labs tap.

```sh
brew tap hesperialabs/tap
brew update
brew trust --cask hesperialabs/tap/keepalive
brew reinstall --cask hesperialabs/tap/keepalive
```

You can also [download Keepalive 0.11.0](https://github.com/hesperialabs/homebrew-tap/releases/tag/keepalive-v0.11.0).
Direct installations can keep using **Buscar actualizaciones…** from the cup menu.
Keepalive verifies signed update manifests. The app is ad hoc signed and has
not been notarized by Apple. Only the optional local activity mode requires
Accessibility access.

### MacPower

A live macOS power-consumption visualizer app (no root or helper tool required by default).

- **Source Code:** [guillerDev/macpower](https://github.com/guillerDev/macpower)
- **Installation:**
  ```sh
  # Direct install
  brew install --cask hesperialabs/tap/macpower

  # Or after tapping:
  brew install --cask macpower
  ```

### MacThermal (App)

A menu-bar macOS temperature and fan-speed monitor application.

- **Source Code:** [hesperialabs/macthermal](https://github.com/hesperialabs/macthermal)
- **Installation:**
  ```sh
  # Direct install
  brew install --cask hesperialabs/tap/macthermal

  # Or after tapping:
  brew install --cask macthermal
  ```

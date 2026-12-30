# homebrew-tap

Homebrew tap for MacThermal and MacPower, two macOS tools.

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


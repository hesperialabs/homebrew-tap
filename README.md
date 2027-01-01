# homebrew-tap

Homebrew tap for MacThermal, MacPower, Keepalive and Vaelik.

## How to Add the Tap

To tap this repository to your Homebrew installation:

```sh
brew tap hesperialabs/tap
```

---

## Formulae (Command-Line Tools)

### MacThermal (CLI)

Read temperatures and fan speeds from the terminal on macOS 13 or later.
The [formula](Formula/macthermal.rb) installs a universal executable for Apple
silicon and Intel. It does not need a compiler or access to the development repository.

```sh
brew install --formula hesperialabs/tap/macthermal
macthermal --help
brew update && brew upgrade --formula hesperialabs/tap/macthermal
```

Use `macthermal` for an overview, `macthermal --all` for individual sensors
or `macthermal --watch 2 --json` to stream readings. The stable formula
replaces the previous source build. The `--HEAD` option is no longer available.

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

Monitor temperatures, fan speeds and thermal pressure in the menu bar.
Open the dashboard for history, comparisons and recordings. The
[cask](Casks/macthermal.rb) supports macOS 13 or later on Apple silicon and Intel.

```sh
brew install --cask hesperialabs/tap/macthermal
```

Finish any recording and quit MacThermal before updating.

```sh
brew update && brew upgrade --cask hesperialabs/tap/macthermal
```

The CLI and app can be installed independently or together. Existing users of
`hesperialabs/tap` can keep their installations. Review the selected recipe
if Homebrew asks about trust.

[MacThermal releases](https://github.com/hesperialabs/homebrew-tap/releases?q=macthermal-v)
include the app ZIP, CLI archive, MIT notice and SHA-256 checksums.
The binaries are ad hoc signed and have not been notarized by Apple.
Verify downloads and review [Apple’s guidance](https://support.apple.com/guide/mac-help/mh40616/mac)
if macOS asks for confirmation. Report issues in this tap without attaching
private recordings, process names or device identifiers.

### Vaelik

SSH client with SFTP, tunnels and persistent terminals. It works locally and
without an account. The [cask](Casks/vaelik.rb) supports macOS 13 or later on
Apple silicon and Intel.

```sh
brew install --cask hesperialabs/tap/vaelik
brew update && brew upgrade --cask hesperialabs/tap/vaelik
```

**Moving from OpenWard?** Vaelik is its new name and installs next to it, with
its own data. Before you open Vaelik for the first time, follow
[how to move yours](https://github.com/hesperialabs/vaelik/blob/main/docs/notas/v0.5.md#pasa-tus-datos)
(in Spanish). OpenWard and its data stay as they are.

[Vaelik releases](https://github.com/hesperialabs/homebrew-tap/releases?q=vaelik-v)
include the disk image and its SHA-256. It is ad hoc signed and has not been
notarized by Apple: the first time you open each version, macOS asks for
confirmation in System Settings → Privacy & Security. Windows and Linux packages
are in [Vaelik's own releases](https://github.com/hesperialabs/vaelik/releases).

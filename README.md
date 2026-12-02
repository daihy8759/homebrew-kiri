# Kiri for Homebrew

The Homebrew tap for [Kiri](https://runkiri.com), the container runtime that works with the Docker CLI, Compose and buildx.

## Desktop app (cask)

```sh
brew install --cask libracoder/kiri/kiri
```

This installs `Kiri.app` into `/Applications`, the same signed app as the DMG on the [releases page](https://github.com/libracoder/kiri/releases). Opening Kiri sets up the `kiri` Docker context and keeps itself up to date.

To remove the desktop app:

```sh
brew uninstall --cask kiri         # the app
brew uninstall --zap --cask kiri   # the app, Kiri's setup, and its images and volumes
```

## Headless CLI and engine (formula)

For terminal-only workflows managed with `brew services`:

```sh
brew install libracoder/kiri/kiri
brew services start kiri
kiri setup --use --no-agent
```

This installs the signed bundle under Homebrew's prefix (`$(brew --prefix)/opt/kiri/libexec/Kiri.app`), links `kiri` onto `PATH`, and manages `kiri daemon` through `brew services`. Updates come through `brew upgrade kiri`.

To remove the formula:

```sh
kiri setup --uninstall
brew services stop kiri
brew uninstall kiri
```

Note: the cask and the formula both manage the Kiri engine, so install one or the other.

## Kiri Forge

[Kiri Forge](https://runkiri.com/forge/) is Kiri's image builder. It builds your Dockerfiles from one binary, with no daemon.

```sh
brew install libracoder/kiri/forge
```

This installs the `kfg` command, and `kiri-forge`, which is the same program under its long name. The files are the signed ones from the [releases page](https://github.com/libracoder/kiri-forge/releases). Homebrew lists it as `kiri-forge`; `forge` and `kfg` are other names for the same formula.

To remove it:

```sh
brew uninstall kiri-forge
```

Problems with Kiri Forge go to [libracoder/kiri-forge](https://github.com/libracoder/kiri-forge/issues).

Problems with Kiri itself go to [libracoder/kiri](https://github.com/libracoder/kiri/issues). Problems with the tap go here.

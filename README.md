# Kiri for Homebrew

The Homebrew tap for [Kiri](https://runkiri.com), the container runtime that works with the Docker CLI, Compose and buildx.

```sh
brew install --cask libracoder/kiri/kiri
```

This installs `Kiri.app`, the same signed app as the DMG on the [releases page](https://github.com/libracoder/kiri/releases). The app keeps itself up to date.

To remove Kiri:

```sh
brew uninstall --cask kiri         # the app
brew uninstall --zap --cask kiri   # the app, Kiri's setup, and its images and volumes
```

The cask is on its way to Homebrew's main list too. Once it lands there, `brew install --cask kiri` will work without this tap.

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

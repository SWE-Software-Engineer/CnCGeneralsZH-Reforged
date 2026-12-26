[O‘zbekcha](oyin-fayllari.md) · **English** · [Mac install](../README.md)

# Getting the game files legally

This repository and its releases hold the game engine only. The maps, models, textures, sounds and music (the `.big` files) belong to Electronic Arts. They are not in this repository and never will be. To play you need your own purchased copies of **Generals** and **Zero Hour**.

## Where to get them

- **Steam** — the [Command & Conquer The Ultimate Collection](https://store.steampowered.com/bundle/39394) bundle. It includes both Generals and [Zero Hour](https://store.steampowered.com/app/2732960).
- **EA app** — Electronic Arts' own store sells the same collection.

Prices change often and sales are frequent, so check the store page.

## What Mac owners need to know

These store versions are Windows only. Steam on a Mac will not download them. So:

1. Install **Generals** and **Zero Hour** on a Windows computer through Steam or the EA app.
2. Copy both installed game folders in full to your Mac, on a USB stick, an external drive or over the network.
3. On the Mac, lay them out like this: everything inside the Zero Hour folder goes into `~/Games/Zero Hour/`, and the base Generals files go into `~/Games/Zero Hour/ZH_Generals/`. Any of the folder names listed under [install discovery](configuration.md#macos-and-linux-install-discovery) works.

A script can lay out a folder copied from Windows for you: `./extract-game.sh <folder>`. It also handles original discs and `.iso` images; see [the configuration guide](configuration.md#extracting-from-discs-or-an-iso).

Original discs work too. But discs carry version 1.00 and the engine is built for 1.04, so files from Steam or the EA app are the safer choice.

## Check your setup

From the project root:

```bash
./check-install-macos.sh
```

The script checks your Mac, the app and both game folders and tells you what is missing. Its output is in Uzbek; ✓ means a check passed and ✗ means it failed. If your folders are somewhere else, pass their paths:

```bash
./check-install-macos.sh "/path/to/Zero Hour" "/path/to/Generals"
```

## What not to do

Do not upload game files, installers, `.iso` images or archives to this repository, its releases or its discussions, and do not pass them on to others. “Free” repacks found online are illegal and may carry malware.

<picture><source media="(prefers-color-scheme: dark)" srcset=".github/media/banner-dark.png"><img alt="Zero Hour Reforged" src=".github/media/banner-light.png" width="800"></picture>

**English** · [O‘zbekcha](README.uz.md) · [Other platforms and features](docs/overview.md) · [Developer guides](#for-developers)

# Play Zero Hour on an Apple Silicon Mac

This community build runs natively with Metal. You can install it in Finder without Windows, Wine or Terminal.

**Before you download** · You need macOS 13 or later, a Mac with an Apple M-series chip and the installed game files from your own copies of **Generals** and **Zero Hour**. The DMG contains the engine only. Check your chip in **Apple menu → About This Mac**. This download does not support Intel Macs.

[**Download Zero Hour Reforged 5.1.0 R5 for Mac (.dmg)**](https://github.com/SWE-Software-Engineer/CnCGeneralsZH-Reforged/releases/download/macos-5.1.0-r5-arm64/Zero-Hour-Reforged.dmg) · [Release notes and checksum](https://github.com/SWE-Software-Engineer/CnCGeneralsZH-Reforged/releases/tag/macos-5.1.0-r5-arm64)

## Install and play

1. Double-click **Zero-Hour-Reforged.dmg** in Downloads.
2. Drag **Zero Hour Reforged** onto **Applications** in the window. Wait for the copy to finish, then eject the disk image.
3. Open **Finder → Applications → Zero Hour Reforged**. If macOS shows a warning, see [First launch](#first-launch).
4. If asked, select the **Zero Hour** folder containing `INIZH.big` and click **Use This Folder**. If asked again, select the **Generals** folder containing `Textures.big`.

Keep both game folders on your Mac. Next time, open the app directly from Applications.

## First launch

**macOS can’t verify the developer** · This build is ad-hoc signed and has no Apple notarization. If you trust this download, check [Apple’s guide to opening apps safely](https://support.apple.com/en-us/102445). After the first attempt, **System Settings → Privacy & Security → Open Anyway** may be available. Stop if macOS reports malware or damage.

**Can’t find the right folder?** In Finder, search for `INIZH.big`, then choose its enclosing folder in the game. The two filenames above identify full installations. Keep the rest of the files too. A compressed archive, a Windows installer or a folder of `.bin` files won’t work directly. [Where the app looks for game data](docs/configuration.md#macos-and-linux-install-discovery)

## Playing in Uzbek

From R4 the whole game is available in Uzbek: menus, options, buttons and their tooltips, unit and building names, general's powers, mission texts and hints, 6,740 strings in all. Unit voices stay in English.

1. Start the game and click the ⚙ (options) button in the top right corner.
2. Find the **Language** list (General page, Game group) and pick **O'zbekcha**. The same switch is `TextLanguage = 7` in `Options.ini`, or `-language uzbek` on the command line.
3. Click **Accept**, quit and start the game again. The language changes on the next launch.

The translation is `GeneralsMD/Code/Data/Uzbek/Generals.str`; `python3 GeneralsMD/Code/Tools/gametext.py check` verifies it against the English table.

The Uzbek text names keys the way a Mac keyboard labels them: **Control**, **Option**, **Return**.

![The skirmish menu in Uzbek](docs/uzbekcha-menyu.jpg)

## Game files and how to play

**Game files** · The Generals and Zero Hour data belongs to Electronic Arts. It is not in this repository and never will be. The legal source is [Command & Conquer The Ultimate Collection](https://store.steampowered.com/bundle/39394) on Steam, or the EA app. Those copies are Windows only, so you install the games on a Windows computer and copy their folders to your Mac. [Step-by-step guide](docs/game-files.md)

**Check your setup** · Run `./check-install-macos.sh` from the project folder in Terminal. It checks your Mac, the app and both game folders and says what is missing (output in Uzbek).

**Learn to play** · [How to play](docs/how-to-play.md): the three sides, mouse setup, money and power, the first 10 minutes, network play.

![A battle near two oil derricks](.github/media/hero.jpg)

## For developers

[Build from source](docs/building.md) · [Package and test the DMG](docs/macos-release.md) · [Architecture](docs/architecture.md) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md)

This is a modified community build of [Zero Hour Reforged](https://github.com/olcayseygan/CnCGeneralsZH-Reforged). It includes fixes for range indicators and water foam on Metal. It is independent of Electronic Arts. [Credits and notices](NOTICE.md) · [GPL v3 and EA additional terms](LICENSE.md)

# Package an Apple Silicon release

Run these commands from the repository root on an Apple Silicon Mac with Xcode Command Line Tools, Python 3, CMake and Ninja. The disk image uses a Finder window with the app on the left and a shortcut to Applications on the right.

## Build and verify the app

```bash
./GeneralsMD/Code/Tools/vendor.sh --no-art
cmake -S GeneralsMD/Code -B build-mac -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_OSX_ARCHITECTURES=arm64
cmake --build build-mac --parallel 7 --target macos_app test_sdl_reach test_sdl_classic_foam test_install_root
ctest --test-dir build-mac --output-on-failure -R '^(test_install_root|test_sdl_reach(_gpu)?|test_sdl_classic_foam(_gpu)?|build_fingerprint_manifest|build_fingerprint_check)$'
```

Check for skipped GPU tests. A machine with an active Metal device is required for both GPU checks. The app is ad-hoc signed. Public downloads may trigger a macOS warning. See [Apple’s guidance](https://support.apple.com/en-us/102445).

## Make the DMG

```bash
python3 -m venv build-mac/dmg-venv
build-mac/dmg-venv/bin/python -m pip install dmgbuild==1.6.5
build-mac/dmg-venv/bin/dmgbuild -s Tools/macos-dmg.py "Zero Hour Reforged" build-mac/Zero-Hour-Reforged.dmg
hdiutil verify build-mac/Zero-Hour-Reforged.dmg
(cd build-mac && shasum -a 256 Zero-Hour-Reforged.dmg > SHA256SUMS)
```

The [packaging settings](../Tools/macos-dmg.py) check the app signature and reject symlinks, game archives and personal saves inside the bundle. Keep game data outside the source tree.

## Before publishing

1. Mount the image. Copy the app into an empty folder, eject the image and verify the copy with `codesign --verify --deep --strict`.
2. Start that copy with your own installed game data. Check that it can load a match without the image mounted.
3. Update the version and release links in [English](../README.md) and [Uzbek](../README.uz.md). Use a tag such as `macos-5.1.0-arm64` on the matching source commit. The separate cross-platform workflow uses tags starting with `v`.
4. Attach only `Zero-Hour-Reforged.dmg` and `SHA256SUMS` to the GitHub release. Verify the published download against the local checksum.

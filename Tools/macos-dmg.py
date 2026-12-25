"""Finder layout for dmgbuild. Run from the repository root (docs/macos-release.md)."""
import os
import subprocess

app = os.path.abspath("build-mac/Zero Hour Reforged.app")
subprocess.run(["codesign", "--verify", "--deep", "--strict", app], check=True)
for root, dirs, names in os.walk(app):
    for name in dirs + names:
        path = os.path.join(root, name)
        if os.path.islink(path) or name.lower().endswith((".big", ".rar", ".iso", ".sav", ".rep")):
            raise ValueError("Unexpected entry in the application bundle: " + path)

format = "UDZO"
files = [app]
symlinks = {"Applications": "/Applications"}
icon = os.path.join(app, "Contents/Resources/AppIcon.icns")
background = "builtin-arrow"
window_rect = ((160, 160), (640, 240))
icon_locations = {"Zero Hour Reforged.app": (145, 110), "Applications": (495, 110)}
icon_size = 112
text_size = 13
show_toolbar = False
show_status_bar = False

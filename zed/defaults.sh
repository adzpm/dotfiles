#!/bin/sh
# macOS settings that Zed needs but cannot keep in settings.json.
# Restart Zed after running this.
set -eu

app=dev.zed.Zed

# Open every project as a tab of one window. Only for Zed: other apps keep
# the system setting. To undo: defaults delete dev.zed.Zed AppleWindowTabbingMode
defaults write "$app" AppleWindowTabbingMode -string always

#!/bin/sh
# iTerm2 settings that live outside the profiles.
# Quit iTerm2 first and run this from another terminal.
set -eu

app=com.googlecode.iterm2

# Theme: Automatic, with a regular title bar to drag the window by.
defaults write "$app" TabStyleWithAutomaticOption -int 4

# Tabs on the left.
defaults write "$app" TabViewType -int 2

# Keep the tab bar in full screen.
defaults write "$app" ShowFullScreenTabBar -bool true

# Copy only with Cmd+C, not on selection.
defaults write "$app" CopySelection -bool false

# Open new windows with the profile from profiles.json.
defaults write "$app" "Default Bookmark Guid" -string DF22EB32-0945-46A0-A04C-69EB6A5E5CB9

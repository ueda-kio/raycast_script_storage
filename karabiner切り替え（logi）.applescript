#!/usr/bin/osascript

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Checkout karabiner -logi-
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 🤖

# Documentation:
# @raycast.author KiO

do shell script "
cd /Users/uu211784/.config/karabiner
git checkout logi
"


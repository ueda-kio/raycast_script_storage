#!/usr/bin/osascript

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title 勤務開始-start-
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 🟢

# Documentation:
# @raycast.author KiO

do shell script "blueutil -p 1 &"
do shell script "
cd /Users/uu211784/Desktop/my-repos/slack-api/
/Users/uu211784/.local/share/mise/installs/node/20/bin/node dist/startOfWork.js
"
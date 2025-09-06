#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title 業務終了
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 🤖

blueutil -p 0
/opt/cisco/secureclient/bin/vpn -s disconnect "リクルートエニーコネクト"
pmset sleepnow

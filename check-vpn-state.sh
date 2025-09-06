#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title check vpn state
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 🤖

# Documentation:
# @raycast.author KiO

echo "$(/opt/cisco/secureclient/bin/vpn state 'リクルートエニーコネクト' | grep 'state')"

#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title disconnect VPN
# @raycast.mode compact

# Optional parameters:
# @raycast.icon ⛔️

set -eu

# 設定
CISCO_VPN=/opt/cisco/secureclient/bin/vpn
TARGET_SERVER='旧リクルートエニーコネクト'

# VPN接続解除
output=$($CISCO_VPN -s disconnect $TARGET_SERVER)

echo "disconnected!"
#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title connect VPN
# @raycast.mode compact

# Optional parameters:
# @raycast.icon ✅

set -eu

# 設定
VPN_COMMAND=/opt/cisco/secureclient/bin/vpn
USER="UU211784"
PASS=$(security find-generic-password -a vpn_user -s vpn_service -w)
TARGET_SERVER='旧リクルートエニーコネクト'

# vpnコマンドがなければエラー
if [ ! -e $VPN_COMMAND ]; then
  echo "Cisco \`vpn\` command is not installed" >&2
  exit 1
fi

# 既にVPN接続されていれば終了
if $VPN_COMMAND state | grep -q "Connected"; then
  echo "VPN already connected."
  exit 0
fi

# VPN接続
output=$(printf "${USER}\n${PASS}" | $VPN_COMMAND -s connect $TARGET_SERVER)
echo "$output"

# 接続時にエラーがあれば既存プロセスをkillして終了
if echo "$output" | grep -q "error"; then
  echo "An error occurred during the VPN connection process. The VPN process is currently being killed. Please try again later." >&2
  sudo pkill vpn
  sudo pkill cisco
  exit 1
fi

echo "connected!"
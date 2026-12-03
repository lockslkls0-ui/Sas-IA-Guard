#!/bin/bash
CONF="$HOME/.config/qBittorrent/qBittorrent.conf"
killall qbittorrent 2>/dev/null
sleep 1
if grep -q "Session\\\\Encryption=1" "$CONF"; then
    sed -i "s/Session\\\\Encryption=1/Session\\\\Encryption=0/" "$CONF"
    MSG="Mode NORMAL (accepte tous les pairs)"
else
    sed -i "s/Session\\\\Encryption=0/Session\\\\Encryption=1/" "$CONF"
    MSG="Mode FORCÉ (chiffrement strict)"
fi
notify-send "qBittorrent" "$MSG"
nohup qbittorrent >/dev/null 2>&1 &

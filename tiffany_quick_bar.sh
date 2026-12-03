#!/usr/bin/env bash
CMD=$(zenity --entry --title="🌹 Tiffany — Commande Rapide" --text="Parle ou donne un ordre à Tiffany :" --width=460 2>/dev/null)
[ -z "$CMD" ] && exit 0
REP=$(bash "$HOME/tiffany/tiffany_actions.sh" "$CMD" | sed 's/\x1b\[[0-9;]*m//g' | grep -v "^$" | tail -n 3)
[ -n "$REP" ] && notify-send -u normal -t 4000 "🌹 Tiffany" "$REP"

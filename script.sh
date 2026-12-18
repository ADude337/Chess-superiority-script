#!/bin/bash
set -u

#####################################################################
## Variables
#####################################################################

neededPackages=("inotify" "sqlite")

history=$(find ~/.config/mozilla/firefox -name "places.sqlite" | head -n 1)
tmpDirectory="/tmp/places_copy.sqlite"
lastURL=""

#####################################################################
## Script
#####################################################################

inotifywait -m -e modify "${history}-wal" 2>/dev/null | while read -r _; do
  cp "$history" "$tmpDirectory" || continue
  cp "${history}-wal" "${tmpDirectory}-wal" 2>/dev/null || true

  currentURL=$(sqlite3 "$tmpDirectory" "SELECT url FROM moz_places ORDER BY last_visit_date DESC LIMIT 1;")

  if [[ -n "$currentURL" && "$currentURL" != "$lastURL" ]]; then
    echo "Visited: $currentURL"
    lastURL="$currentURL"
    if [[ "$currentURL" == "https://lichess.org/"* ]]; then
      firefox "~/Projects/Chess-superiority-script/My ordinary life slowed bass boosted reverb.webm" &
    fi

  fi
done

#!/usr/bin/env bash

devices=$(upower -e | grep 'battery_hid_')

wired=""
wireless=""

while IFS= read -r device; do
  [[ -z "$device" ]] && continue

  info=$(upower -i "$device")
  model=$(awk -F ': *' '/model:/ {print $2}' <<<"$info")
  percentage=$(awk -F ': *' '/percentage:/ {print $2}' <<<"$info")
  state=$(awk -F ': *' '/state:/ {print $2}' <<<"$info")
  present=$(awk -F ': *' '/present:/ {print $2}' <<<"$info")

  [[ "$model" != *"ATTACK SHARK R5 Ultra"* ]] && continue
  [[ "$present" != "yes" ]] && continue
  [[ -z "$percentage" ]] && continue

  if [[ "$model" == *"2.4G"* ]]; then
    wireless="$percentage|$state"
  else
    wired="$percentage|$state"
  fi
done <<<"$devices"

result="${wired:-$wireless}"

if [[ -z "$result" ]]; then
  echo '{"text":"","class":"unavailable"}'
  exit 0
fi

IFS='|' read -r percentage state <<<"$result"

class="normal"
icon="󰍽"

if [[ "$state" == "charging" ]]; then
  icon="󰂄"
fi

numeric=${percentage%\%}

if ((numeric <= 15)); then
  class="critical"
elif ((numeric <= 50)); then
  class="warning"
fi

printf '{"text":"%s %s","tooltip":"Attack Shark R5 Ultra: %s (%s)","class":"%s"}\n' \
  "$icon" "$percentage" "$percentage" "$state" "$class"

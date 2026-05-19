#!/bin/sh
# Claude Code status line: context window, session, weekly — with bar graphs

input=$(cat)

# Context window
ctx_used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
ctx_remaining=$(echo "$input" | jq -r '.context_window.remaining_percentage // empty')

# Session (5-hour) rate limit
sess_pct=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
sess_resets=$(echo "$input" | jq -r '.rate_limits.five_hour.resets_at // empty')

# Weekly rate limit
week_pct=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')
week_resets=$(echo "$input" | jq -r '.rate_limits.seven_day.resets_at // empty')

# Format a Unix timestamp as "Xh Ym" remaining from now
time_remaining() {
  ts="$1"
  now=$(date +%s)
  diff=$((ts - now))
  if [ "$diff" -le 0 ]; then
    echo "now"
  else
    h=$((diff / 3600))
    m=$(( (diff % 3600) / 60 ))
    if [ "$h" -gt 0 ]; then
      echo "${h}h ${m}m"
    else
      echo "${m}m"
    fi
  fi
}

# Build a bar: ████░░░░░░ 42%
# Usage: make_bar <percentage> <width>
make_bar() {
  pct=$1
  width=${2:-10}
  pct_int=$(printf '%.0f' "$pct")
  filled=$(( pct_int * width / 100 ))
  empty=$(( width - filled ))
  bar=""
  i=0; while [ "$i" -lt "$filled" ]; do bar="${bar}█"; i=$((i+1)); done
  i=0; while [ "$i" -lt "$empty" ];  do bar="${bar}░"; i=$((i+1)); done
  echo "$bar"
}

parts=""

# Context window block
if [ -n "$ctx_used" ]; then
  ctx_int=$(printf '%.0f' "$ctx_used")
  bar=$(make_bar "$ctx_used" 10)
  parts="Ctx ${bar} ${ctx_int}%"
fi

# Session block
if [ -n "$sess_pct" ]; then
  sess_int=$(printf '%.0f' "$sess_pct")
  bar=$(make_bar "$sess_pct" 8)
  [ -n "$parts" ] && parts="${parts} | "
  parts="${parts}5h ${bar} ${sess_int}%"
  if [ -n "$sess_resets" ]; then
    rem=$(time_remaining "$sess_resets")
    parts="${parts} (${rem})"
  fi
fi

# Weekly block
if [ -n "$week_pct" ]; then
  week_int=$(printf '%.0f' "$week_pct")
  bar=$(make_bar "$week_pct" 8)
  [ -n "$parts" ] && parts="${parts} | "
  parts="${parts}7d ${bar} ${week_int}%"
  if [ -n "$week_resets" ]; then
    rem=$(time_remaining "$week_resets")
    parts="${parts} (${rem})"
  fi
fi

printf '%s' "$parts"

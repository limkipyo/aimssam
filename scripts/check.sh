#!/usr/bin/env bash
# Repo health check. Prints CHECK_OK and exits 0, or prints one line per problem and exits 1.
# Error codes: CONFIG_INVALID, SECRET_SUSPECTED, STATUS_INVALID, BOT_INVALID, ITEM_KEY_MISSING,
#              ITEM_DUPLICATE, APP_INDEX_MISSING, APP_EXTERNAL_URL
set -u
cd "$(dirname "$0")/.."
fail=0
err() { echo "$1: $2"; fail=1; }

# 0) Config line: exactly one of A | B | C.
grep -qE '^현재 구성: [ABC]$' AGENTS.md || err CONFIG_INVALID "AGENTS.md (need a line '현재 구성: A|B|C')"

# 1) Secrets: card-like numbers (4x4 digits) and resident registration numbers.
while IFS= read -r hit; do
  [ -n "$hit" ] && err SECRET_SUSPECTED "$hit"
done < <(grep -rnE --exclude-dir=.git --exclude=check.sh \
  '([0-9]{4}[- ]){3}[0-9]{4}|[0-9]{6}-[1-4][0-9]{6}' . | cut -d: -f1,2)

# 2) Shopping items: enums, required key, duplicates among non-cancelled items.
field() { sed -n "s/^$2:[[:space:]]*\([^#[:space:]]*\).*/\1/p" "$1" | head -n 1; }
seen=""
for f in shopping/items/*.md; do
  [ -e "$f" ] || continue
  st=$(field "$f" status); bot=$(field "$f" bot); key=$(field "$f" item_key)
  case "$st" in WAITING_APPROVAL|APPROVED|ORDERED|DELIVERED|CANCELLED) ;;
    *) err STATUS_INVALID "$f (status='$st')";; esac
  case "$bot" in pickle|muse) ;; *) err BOT_INVALID "$f (bot='$bot')";; esac
  if [ -z "$key" ]; then err ITEM_KEY_MISSING "$f"; continue; fi
  [ "$st" = CANCELLED ] && continue
  case " $seen " in *" $key "*) err ITEM_DUPLICATE "$f (item_key='$key' already open)";; esac
  seen="$seen $key"
done

# 3) Mini-apps: one index.html per app folder, no external resources.
for d in apps/*/; do
  [ -d "$d" ] || continue
  if [ ! -f "${d}index.html" ]; then err APP_INDEX_MISSING "$d"; continue; fi
  if grep -qE '(src|href)=["'"'"']https?://' "${d}index.html"; then
    err APP_EXTERNAL_URL "${d}index.html"
  fi
done

[ "$fail" -eq 0 ] && echo CHECK_OK
exit "$fail"

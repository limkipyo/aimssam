#!/usr/bin/env bash
# Repo health check. Prints CHECK_OK and exits 0, or prints one line per problem and exits 1.
# Error codes: CONFIG_INVALID, SECRET_SUSPECTED, STATUS_INVALID, BOT_INVALID, ITEM_KEY_MISSING,
#              ITEM_DUPLICATE, APP_INDEX_MISSING, APP_EXTERNAL_URL, NOTE_IMAGE_FILE, NOTE_KIND_INVALID,
#              FINANCE_FILE_INVALID, FINANCE_ROW_INVALID, FINANCE_DATE_INVALID,
#              LOG_PATH_INVALID, LOG_TOO_LONG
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

# 4) Image notes: text only (no image files), kind enum on line 2.
for f in notes/*; do
  [ -e "$f" ] || continue
  case "$f" in
    *.md) ;;
    *) err NOTE_IMAGE_FILE "$f (notes/ holds .md text only)"; continue;;
  esac
  kind=$(sed -n 's/.*종류:[[:space:]]*\([A-Z]*\).*/\1/p' "$f" | head -n 1)
  case "$kind" in NOTICE|RECEIPT|CARD|SCREEN|HANDWRITING|OTHER) ;;
    *) err NOTE_KIND_INVALID "$f (종류='$kind')";; esac
done

# Finance: one file per month (YYYY-MM.md). Every table row (not just well-formed ones) must have
# a YYYY-MM-DD payment date inside the file's month, numeric amount, a card, category/source enums.
for f in finance/*; do
  [ -e "$f" ] || continue
  base=$(basename "$f")
  case "$base" in
    [0-9][0-9][0-9][0-9]-0[1-9].md|[0-9][0-9][0-9][0-9]-1[0-2].md) ;;
    *) err FINANCE_FILE_INVALID "$f (need finance/YYYY-MM.md)"; continue;;
  esac
  while IFS= read -r bad; do
    [ -z "$bad" ] && continue
    case "$bad" in
      D\ *) err FINANCE_DATE_INVALID "$f:${bad#D }";;
      *)    err FINANCE_ROW_INVALID "$f:${bad#R }";;
    esac
  done < <(awk -F'|' -v month="${base%.md}" '/^\|/ {
      d=$2; amt=$4; card=$5; cat=$6; src=$7
      gsub(/^ +| +$/,"",d); gsub(/^ +| +$/,"",amt); gsub(/^ +| +$/,"",card)
      gsub(/^ +| +$/,"",cat); gsub(/^ +| +$/,"",src); split(src,s," ")
      if (d == "날짜" || d ~ /^:?-+:?$/) next
      if (d !~ /^[0-9][0-9][0-9][0-9]-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])$/) print "D " NR " (date=" d ", need YYYY-MM-DD)"
      else if (substr(d,1,7) != month) print "D " NR " (date=" d " is not in month " month ")"
      else if (amt !~ /^-?[0-9]+$/) print "R " NR " (amount=" amt ")"
      else if (card == "") print "R " NR " (card is empty: write which card, or 미확인)"
      else if (cat !~ /^(FOOD|LIVING|TRANSPORT|SHOPPING|EDUCATION|MEDICAL|SUBSCRIPTION|OTHER)$/) print "R " NR " (category=" cat ")"
      else if (s[1] !~ /^(STATEMENT_IMAGE|PURCHASE_ITEM|USER_SAID)$/) print "R " NR " (source=" s[1] ")"
    }' "$f")
done

# Memory logs: memory/log/<bot id>/<YYYY-MM>[-N].md, one file per month, rolled over after 60 lines.
for f in memory/log/*; do
  [ -e "$f" ] || continue
  if [ ! -d "$f" ]; then err LOG_PATH_INVALID "$f (logs live in memory/log/<bot id>/<YYYY-MM>.md)"; continue; fi
  case "$(basename "$f")" in pickle|muse|duet|grokbot) ;; *) err LOG_PATH_INVALID "$f (unknown bot id)"; continue;; esac
  for g in "$f"/*; do
    [ -e "$g" ] || continue
    if ! basename "$g" | grep -qE '^[0-9]{4}-(0[1-9]|1[0-2])(-[2-9])?\.md$'; then
      err LOG_PATH_INVALID "$g (need <YYYY-MM>.md or <YYYY-MM>-N.md)"; continue
    fi
    n=$(wc -l < "$g" | tr -d ' ')
    [ "$n" -gt 80 ] && err LOG_TOO_LONG "$g ($n lines; start <YYYY-MM>-2.md after 60)"
  done
done

[ "$fail" -eq 0 ] && echo CHECK_OK
exit "$fail"

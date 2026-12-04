#!/usr/bin/env bash
# privacy-scan.sh — keep private details off this public repo.
#
#   scripts/privacy-scan.sh            scan lines added in the staged diff (pre-commit)
#   scripts/privacy-scan.sh FILE...    scan whole files (e.g. a draft before publishing)
#
# Checks:
#   1. gitleaks — credentials, keys, tokens (staged mode only)
#   2. privacy list — patterns from .claude/privacy-list.local.txt (gitignored;
#      the real list lives in a private repo, see README "Drafts and privacy")
#   3. images — refuses JPEG/PNG/HEIC/WebP that still carry GPS data
#
# Exit 0 clean (warnings allowed), 1 blocked, 2 setup problem.
set -uo pipefail

root=$(git rev-parse --show-toplevel)
list="$root/.claude/privacy-list.local.txt"
blocked=0

if [ ! -r "$list" ]; then
  echo "privacy-scan: no privacy list at .claude/privacy-list.local.txt (see README)." >&2
  echo "privacy-scan: refusing to continue without it; bypass deliberately with --no-verify." >&2
  exit 2
fi

if [ $# -eq 0 ]; then
  mode=staged
  if command -v gitleaks >/dev/null; then
    gitleaks git --pre-commit --staged --redact --no-banner -l warn "$root" || blocked=1
  else
    echo "privacy-scan: gitleaks not installed (brew install gitleaks)" >&2; exit 2
  fi
  # added lines only, as file:line:content (line = position in the new file)
  text=$(git diff --cached -U0 --no-color --diff-filter=ACMR | awk '
    /^\+\+\+ b\//{f=substr($0,7); next}
    /^@@/{split($3,a,","); n=substr(a[1],2)+0; next}
    /^\+/ && !/^\+\+\+/{print f":"n":"substr($0,2); n++}')
  images=$(git diff --cached --name-only --diff-filter=ACMR | grep -iE '\.(jpe?g|png|heic|webp|tiff?)$' || true)
else
  mode=files
  text=$(for f in "$@"; do grep -n '' "$f" 2>/dev/null | sed "s|^|$f:|"; done)
  images=$(printf '%s\n' "$@" | grep -iE '\.(jpe?g|png|heic|webp|tiff?)$' || true)
fi

# patterns are private too: report them by line number in the list, never by value
while IFS=: read -r n line; do
  read -r level pattern <<< "$line"
  case "$level" in block|warn) ;; *) continue ;; esac
  hits=$(printf '%s\n' "$text" | grep -iE -- "$pattern" || true)
  [ -z "$hits" ] && continue
  # show where (file:line), not the matched value
  where=$(printf '%s\n' "$hits" | cut -d: -f1-2 | sort -u | head -5 | tr '\n' ' ')
  if [ "$level" = block ]; then
    echo "privacy-scan: BLOCK  rule $n  in: $where" >&2; blocked=1
  else
    echo "privacy-scan: warn   rule $n  in: $where" >&2
  fi
done < <(grep -n '' "$list")

if [ -n "$images" ]; then
  if ! command -v exiftool >/dev/null; then
    echo "privacy-scan: exiftool not installed (brew install exiftool)" >&2; exit 2
  fi
  while IFS= read -r img; do
    [ -f "$root/$img" ] || [ -f "$img" ] || continue
    f=$([ -f "$root/$img" ] && echo "$root/$img" || echo "$img")
    if [ -n "$(exiftool -q -q -gps:all "$f")" ]; then
      echo "privacy-scan: BLOCK  GPS data in $img — run: exiftool -all= -tagsfromfile @ -orientation -overwrite_original '$img'" >&2
      blocked=1
    fi
  done <<< "$images"
fi

if [ $blocked -ne 0 ]; then
  echo "privacy-scan: blocked ($mode). Fix the lines above; this repo is public." >&2
  exit 1
fi
exit 0

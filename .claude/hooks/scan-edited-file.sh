#!/usr/bin/env bash
# Claude Code PostToolUse hook: run the privacy scan on any content file Claude
# just wrote, so a leak is caught when it's written, not only at commit time.
# Exit 2 sends the scanner's report back to Claude.
f=$(jq -r '.tool_input.file_path // empty')
[ -n "$f" ] && [ -f "$f" ] || exit 0
case "$f" in
  */_posts/*|*/_drafts/*|*/heart-of-gold/blog/drafts/*|*.md|*.html|*.yml|*.xml) ;;
  *) exit 0 ;;
esac
out=$("$CLAUDE_PROJECT_DIR"/scripts/privacy-scan.sh "$f" 2>&1); rc=$?
# drafts are allowed to hold private detail; only report, never block there
case "$f" in */_drafts/*|*/heart-of-gold/blog/drafts/*) [ -n "$out" ] && echo "$out (draft: OK to keep, must be generalised before publishing)"; exit 0 ;; esac
[ $rc -eq 0 ] && { [ -n "$out" ] && echo "$out" >&2; exit 0; }
echo "$out" >&2; exit 2

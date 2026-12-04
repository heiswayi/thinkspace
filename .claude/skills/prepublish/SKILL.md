---
name: prepublish
description: Pre-publish check for a dboi.dev post (privacy, facts, front matter, links, images, build) and, on request, open the PR. Use before any post goes live, or when the user says a post is ready.
argument-hint: "<path to post or draft>"
---

Run every check. Report as a checklist: ✅ pass, ❌ fix needed (with file:line), ⚠️ judgement call for the user. Don't publish anything yourself.

1. **Location:** if the post is still in `_drafts/`, create branch `post/<slug>` from an up-to-date `master` and copy it to `_posts/YYYY-MM-DD-slug.md` (date = publish date). The draft stays where it is.
2. **Privacy (blocking):** run `scripts/privacy-scan.sh <post> <its images>`. Fix every BLOCK by generalising (`10.0.10.0/24`, `example.lan`, `switch-01`…), never by quoting the value back. Review each warn with the user. Then read the post yourself for what patterns can't catch: home location, schedules, who lives there, workplace internals, customer names, screenshots showing tabs, tokens, addresses or notifications.
3. **Images:** under `assets/img/posts/<slug>/`. Strip metadata: `exiftool -all= -tagsfromfile @ -orientation -overwrite_original <file>`. Flag anything over ~500 KB. Every image has alt text.
4. **Facts:** no `TODO(dboi)` left. Every command, number, version and outcome came from the user or a source, not inferred; list any you can't trace. External claims link to a source.
5. **Front matter:** `layout: post`, quoted `title`, one-line `description` (≤160 chars), `categories` is `[homelab]` or `[professional]`, `keywords` present, no leftover `published: false`.
6. **Voice and shape:** reads like the other posts; dead ends kept; ends with what was learned. Suggest edits, don't rewrite.
7. **Build:** `bundle exec jekyll build` then `bundle exec htmlproofer _site --disable-external`. Open the local preview path for the user.
8. **Hand-off:** if all ✅, offer to commit (explicit paths), push the branch and open a PR. Merging is the user's call (T2).

---
name: new-post
description: Start a new dboi.dev blog post draft in the private drafts folder from the house template. Use when the user wants to start writing up a project, fix or investigation.
argument-hint: "<working title> [homelab|professional]"
---

Create a draft in `_drafts/` (a symlink to the private repo; it may hold real detail).

1. Check `_drafts/` resolves. If not, stop and tell the user the symlink to the private drafts folder is missing (see README "Drafts and privacy").
2. Filename: `_drafts/<today YYYY-MM-DD>-<slug>.md`, slug from the title, lowercase, hyphens. Don't overwrite an existing file.
3. Ask (in one message) for anything you don't have: the category, a one-line summary, and the raw material: notes, commands, logs, the session or issue this came from. If the work happened in another repo (e.g. a heart-of-gold issue or decision), offer to read that file.
4. Write the file from this template, filling only what you know. Everything else stays as a `TODO(dboi):`.

```markdown
---
layout: post
title: "<title>"
description: "TODO(dboi): one sentence — what happened and why it's worth reading"
categories: [<homelab|professional>]
keywords: "TODO(dboi): 4–8 comma-separated terms"
---

<!-- Hook: the symptom or the goal, concretely. One short paragraph. -->

## What I expected
<!-- The assumption going in. Readers learn most from where this turns out wrong. -->

## What I tried (and ruled out)
<!-- Each dead end: what, why it seemed right, what the evidence said. Real commands and output. -->

## What actually fixed it
<!-- The fix, and *why* it works. -->

## What I'd do differently
<!-- Lessons, follow-ups, what this changed about how I work. -->
```

5. Tell the user the file path and list the TODOs. Remind them the draft lives in the private repo and gets committed there, not here.

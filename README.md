# dboi.dev

Personal site and blog for professional IT Support Engineer write-ups and home lab / hobby experiments, published at [dboi.dev](https://dboi.dev) via GitHub Pages.

Built with [Jekyll](https://jekyllrb.com/), plain CSS, and [Bootstrap](https://getbootstrap.com/) (via CDN — no Sass build step).

Built and deployed by GitHub Actions (`.github/workflows/pages.yml`): every pull request is built, secret-scanned and link-checked; merging to `master` publishes.

## Local development

Ruby is pinned in `.ruby-version` (macOS: `brew install rbenv ruby-build gitleaks exiftool`, then `rbenv install`).

```
bundle config set --local path vendor/bundle
bundle install
git config core.hooksPath .githooks     # privacy pre-commit hook
bundle exec jekyll serve                # http://localhost:4000
```

## Writing a post

Add a Markdown file to `_posts/` named `YYYY-MM-DD-title.md` with front matter, e.g.:

```
---
layout: post
title: "Post title"
description: "One-line summary for SEO/social previews"
categories: [homelab]   # or [professional]
---

Post content here.
```

`categories` drives the small badge shown next to the post on the home page and post header — use `professional` or `homelab` to signal which hat was on.

## Drafts and privacy

This repo is public, so post drafts don't live here. They're kept in a private repo and linked in locally through two gitignored symlinks:

```
ln -sfn ../heart-of-gold/blog/drafts _drafts
ln -sfn ../../heart-of-gold/blog/privacy-list.txt .claude/privacy-list.local.txt
bundle exec jekyll serve --drafts       # preview drafts
```

The pre-commit hook (`scripts/privacy-scan.sh`) runs [gitleaks](https://github.com/gitleaks/gitleaks), checks staged changes against the private pattern list, and refuses images that still carry GPS data. It won't run without the list.

## Placeholder pages

`/projects/` and `/homelab/` currently show a "coming soon" placeholder (`_includes/coming-soon.html`). Their real content lives in `drafts/` with `published: false`, so GitHub Pages never builds it. To preview locally:

```
bundle exec jekyll serve --unpublished
```

then visit `/drafts/projects/` or `/drafts/homelab/`. When a page is ready, move it back to the repo root, set its `permalink` to `/projects/` (or `/homelab/`), delete the `published: false` line, and remove the placeholder file it replaces.

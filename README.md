# dboi.dev

Personal site and blog for professional IT Support Engineer write-ups and home lab / hobby experiments, published at [dboi.dev](https://dboi.dev) via GitHub Pages.

Built with [Jekyll](https://jekyllrb.com/), plain CSS, and [Bootstrap](https://getbootstrap.com/) (via CDN — no Sass build step).

## Local development

```
bundle install
bundle exec jekyll serve
```

Then open http://localhost:4000.

## Writing a post

Add a Markdown file to `_posts/` named `DD-MM-YYYY-title.md` with front matter, e.g.:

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

## Draft pages

`/projects/` and `/homelab/` currently show a "coming soon" placeholder (`_includes/coming-soon.html`). Their real content lives in `drafts/` with `published: false`, so GitHub Pages never builds it. To preview locally:

```
bundle exec jekyll serve --unpublished
```

then visit `/drafts/projects/` or `/drafts/homelab/`. When a page is ready, move it back to the repo root, set its `permalink` to `/projects/` (or `/homelab/`), delete the `published: false` line, and remove the placeholder file it replaces.

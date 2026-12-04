# dboi.dev — blog repo

Instructions for Claude working in this repo. The repo is **public**, and so is this file. Everything committed here, history included, is readable by anyone.

## What this site is for

Write-ups of projects that other people working on similar problems might find useful, from IT support engineering work and from the homelab. Secondary goal, and it shapes the writing: show how I think and work. That means how I diagnose, what I ruled out and why, what I'd do differently. The finished config is the least interesting part. Readers include future employers and clients.

## Decisions (with reasons)

These are current defaults, **open to review**. If something better comes along, say so and argue it against the reason given. Don't quietly work around a decision, and don't treat one as off-limits. Every new decision gets its reason written here.

| Decision | Reason |
|---|---|
| Jekyll 4 + plain CSS + Bootstrap via CDN, no Sass/JS build | Smallest thing that works; nothing to maintain between posts |
| Built and deployed by GitHub Actions (`.github/workflows/pages.yml`), not the legacy Pages builder | Legacy builder ignores the Gemfile (pins Jekyll 3.x); Actions builds exactly what runs locally and checks every PR |
| Ruby pinned in `.ruby-version`, gems in `vendor/bundle` | Same Ruby locally and in CI |
| Categories: `professional` or `homelab` | Tells readers which hat I was wearing |
| Drafts live in a private repo, symlinked in as `_drafts/` (gitignored) | A draft in a public repo is public, even with `published: false` or on a branch |
| `master` is protected: changes land through a PR whose build passes | Merging = publishing; the PR build is the last check before the world sees it |
| Projects / Homelab pages show a placeholder; real content in `drafts/` (`published: false`) | Template content shouldn't be live; these hold no private detail |

## Change tiers

State the tier before proposing a change.

| Tier | Examples | Requirement |
|---|---|---|
| T0 | Reading, building, serving locally, running the privacy scan | Just do it |
| T1 | Editing a draft or a post on a branch, layout/CSS tweaks, repo tooling | Do it on a branch; show the diff or a local preview |
| T2 | Merging to `master` (= publishing), anything touching an already-published post's URL, GitHub repo settings | Explicit go-ahead from me, each time |
| T3 | Rewriting git history, deleting a published post, changing the domain/CNAME | Confirmation naming the exact thing. Never bundled with other work |

## Privacy: this repo is public

- `scripts/privacy-scan.sh` runs as the pre-commit hook (`git config core.hooksPath .githooks`). It runs gitleaks, checks the private pattern list (`.claude/privacy-list.local.txt`) and refuses images that carry GPS data. **Never bypass it** (`--no-verify`). If it blocks, fix the content or ask me.
- Homelab specifics get generalised on the way in: real domains, subnets, IPs, MACs, hostnames, port numbers, people's names and anything that locates the house. Use obvious placeholders (`10.0.10.0/24`, `example.lan`, `switch-01`) and say they're placeholders where it matters to the reader.
- Strip image metadata before adding images: `exiftool -all= -tagsfromfile @ -orientation -overwrite_original <file>`. Check screenshots by eye for addresses, tokens, tab titles, notifications.
- Never commit secrets, `.env` files, or anything from the private drafts repo except a post that has passed `/prepublish`.
- The privacy list must never be committed or quoted. When the scan blocks, report which file and line. Don't repeat the matched value.
- If the privacy list is missing (`.claude/privacy-list.local.txt`), stop and tell me. Don't commit without it.

## Writing

- My voice: first person, practical, a bit dry. Concrete numbers and real commands over adjectives. See the existing posts in `_posts/` before drafting.
- Structure that shows the thinking: **the problem → what I expected → what I tried and ruled out (and why) → what actually fixed it → what I'd do differently / what I learned.** Dead ends stay in; they're the interesting part.
- **Never invent facts:** commands, output, numbers, versions, timings, outcomes. If I haven't given it, leave `TODO(dboi): …` and ask. A post with a TODO doesn't get published.
- Credit sources, upstream projects and anyone who helped. Link to docs and issues.
- Keep posts self-contained: a reader shouldn't need my homelab to follow along.

## Workflow

1. **Draft**: in the private repo (`_drafts/` here). Usually written in the session doing the actual work. `/new-post` starts one from the template.
2. **Prepare**: on a branch here: `post/<slug>`. Copy the draft into `_posts/YYYY-MM-DD-slug.md`, generalise private details, add images.
3. **Check**: `/prepublish <file>`: privacy scan, facts and TODOs, front matter, links, images, local build.
4. **Publish**: push the branch, open a PR, CI builds and checks links. Merge on my go-ahead (T2).

## Commands

```
bundle exec jekyll serve                # http://localhost:4000
bundle exec jekyll serve --drafts       # include _drafts/
bundle exec jekyll serve --unpublished  # include published: false (Projects/Homelab drafts)
bundle exec jekyll build && bundle exec htmlproofer _site --disable-external
scripts/privacy-scan.sh <file>...       # scan files; no args = staged changes
```

## How to work with me

- Get to the work. No recap of the whole project each session.
- Recommendation with the trade-off, not a menu. A default I can override.
- Scannable output: checklists, tables, code blocks.
- Stage files by explicit path (never `git add -A` or `commit -a`).
- If a change conflicts with something already here, flag it. Never silently overwrite.
- Say plainly if something couldn't be done or checked. Never claim a build, scan or push that didn't happen.

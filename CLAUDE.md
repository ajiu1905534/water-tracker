# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

"小猫咪的水碗" — kawaii-style water drinking reminder PWA. Single-file vanilla HTML/CSS/JS app, no framework, no build step.

## Architecture

- **index.html** — entire app: HTML structure, CSS (Nunito font, 44 themes via CSS custom properties), and JS (IIFE-scoped)
- **sw.js** — service worker, cache-first strategy. Bump `CACHE_NAME` version when changing cached assets
- **manifest.json** — PWA manifest
- **images/** — dog state images (dog-0 through dog-5, dog-water, dog-celebrate, dog-sleep, dog-ws, dog-night, dog-gift, dog-love)
- **icons/** — SVG app icons

## Key Technical Details

- All JS runs inside an IIFE; functions like `drink()` and `celebrate()` are not globally accessible unless explicitly assigned to `window`
- Data persistence via `localStorage` (records, settings, theme index, streak flags)
- Theme system: `THEMES` array with 44 entries, each defining `--primary`, `--primary-dark`, `--primary-light`, `--bg-from`, `--bg-to`, `--gradient` CSS vars. `DARK_THEME_INDICES` marks dark themes
- Time-based UI: morning banner (6-10am), night banner (10pm-4am), dog image changes at night (8pm-4am)
- Service Worker caches all listed assets; version bump required for cache invalidation

## Run / Test

```bash
# Local dev server (Python, bind to all interfaces for mobile testing)
python -m http.server 8081 --bind 0.0.0.0

# Then open on phone via http://<local-ip>:8081
# Force refresh: Ctrl+Shift+R to bypass SW cache
```

## Skill routing

When the user's request matches an available skill, invoke it via the Skill tool. When in doubt, invoke the skill.

Key routing rules:
- Product ideas/brainstorming → invoke /office-hours
- Strategy/scope → invoke /plan-ceo-review
- Architecture → invoke /plan-eng-review
- Design system/plan review → invoke /design-consultation or /plan-design-review
- Full review pipeline → invoke /autoplan
- Bugs/errors → invoke /investigate
- QA/testing site behavior → invoke /qa or /qa-only
- Code review/diff check → invoke /review
- Visual polish → invoke /design-review
- Ship/deploy/PR → invoke /ship or /land-and-deploy
- Save progress → invoke /context-save
- Resume context → invoke /context-restore

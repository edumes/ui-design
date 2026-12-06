# Refactor: an online store dashboard

**Mode:** Refactor. **Reference loaded:** `hierarchy-and-affordances.md`.

Stock Claude Code built the dashboard from [`prompts/1-generate.txt`](prompts/1-generate.txt). The [refactor prompt](prompts/2-refactor.txt) then went to Claude Code twice, once without the skill and once with it:

> index.html is the admin dashboard of our online store. Refactor its UI: make it cleaner, easier to scan and easier to use. Keep the same data and features, keep it a single self-contained file with plain HTML and CSS, and overwrite index.html.

The prompt doesn't mention the skill; it triggered on its own.

| Before | Refactored without the skill | Refactored with the skill |
| :---: | :---: | :---: |
| [![Before](screenshots/before.png)](screenshots/before.png) | [![Without the skill](screenshots/without-skill.png)](screenshots/without-skill.png) | [![With the skill](screenshots/with-skill.png)](screenshots/with-skill.png) |
| [`before/index.html`](before/index.html) | [`without-skill/index.html`](without-skill/index.html) | [`with-skill/index.html`](with-skill/index.html) |

## What changed

The starting dashboard was already clean, so neither refactor is dramatic. Both highlighted November in the chart, dropped the decorative KPI icons, numbered the top products and removed a 30d/90d/12m switch that did nothing.

Most of the difference is in the CSS:

| | Before | Without the skill | With the skill |
| :--- | :--- | :--- | :--- |
| Font sizes | 9, in px (11, 11.5, 12, 12.5, 13, 15, 17, 22, 28) | 9, same as before | 5-step `rem` scale (0.75 to 1.75) |
| Font weights | 5 (550, 600, 620, 650, 700) | 6 | 2 (400, 600) |
| Spacing | Ad hoc values | Ad hoc values | 4/8/12/16/24/32/48px scale |

The skill also fixed things the version without it left alone:

- **Fake links.** Order numbers were blue but did nothing on click. They now open the order (`HIER-12`: one link color, used only for links).
- **Hover-only controls.** The row actions were bare icons. They now have borders, so they're visible on touch screens (`HIER-13`).
- **Faint text.** The 11px sidebar section labels were at 3.6:1 contrast and the light grey text at 3.9:1, both under the 4.5:1 minimum. They now pass (`COLOR-06`).
- **Number alignment.** The Items column is right-aligned like the other numeric columns.

The version without the skill made its own changes: a light sidebar, the KPI cards merged into one strip, and a "View" text button on every row.

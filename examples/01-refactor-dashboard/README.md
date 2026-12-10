# Refactor: an online store dashboard

**Mode:** Redesign. **References loaded:** `anti-slop.md`, `states-and-feedback.md`, `accessibility-wcag-aria.md`, `heuristics-and-cognition.md`, `data-heavy-patterns.md`, among others.

Stock Claude Code built the dashboard from [`prompts/1-generate.txt`](prompts/1-generate.txt). The [refactor prompt](prompts/2-refactor.txt) then went to Claude Code twice, once without the skill and once with it:

> index.html is the admin dashboard of our online store. Refactor its UI: make it cleaner, easier to scan and easier to use. Keep the same data and features, keep it a single self-contained file with plain HTML and CSS, and overwrite index.html.

The prompt doesn't mention the skill; it triggered on its own.

| Before | Refactored without the skill | Refactored with the skill |
| :---: | :---: | :---: |
| [![Before](screenshots/before.png)](screenshots/before.png) | [![Without the skill](screenshots/without-skill.png)](screenshots/without-skill.png) | [![With the skill](screenshots/with-skill.png)](screenshots/with-skill.png) |
| [`before/index.html`](before/index.html) | [`without-skill/index.html`](without-skill/index.html) | [`with-skill/index.html`](with-skill/index.html) |

## What changed

The starting dashboard was already clean, so neither refactor is dramatic. Both removed a 30d/90d/12m switch that did nothing and dropped the decorative KPI icons.

| | Before | Without the skill | With the skill |
| :--- | :--- | :--- | :--- |
| Font sizes | 9, in px (11 to 28) | 9, same as before | 7, in `rem`, none below 12px |
| Font weights | 5 (550, 600, 620, 650, 700) | 6 | 2 (400, 600) |
| Spacing | Ad hoc values | Ad hoc values | One spacing scale |

The skill also fixed things the version without it left alone:

- **Fake links.** Order numbers were blue but did nothing. They now open the order.
- **Faint text.** Grey text and the search box border were under the WCAG minimums. They now pass, in light and dark mode.
- **States.** Deleting every order showed a blank table; it now shows "No recent orders". After a refund or delete, focus moves to the next order instead of getting lost.
- **Confirmations.** The confirm button names the order ("Delete order #10475"), and Cancel has the initial focus.
- **Screen-reader names.** Each row action is named after its order ("Refund order #10481") instead of repeating "Refund order".
- **Decoration.** The gradient logo became a flat color.

## Verification

The skill took screenshots in light and dark mode at 1440, 390 and 320 px wide and looked at each one. They showed two bugs, which it fixed before answering: the page scrolled sideways on narrow screens (a visually hidden table label escaped the table), and the chart's month labels spilled out of the card. It said it could not click through the view, refund and delete flows in a browser, because only screenshots were allowed.

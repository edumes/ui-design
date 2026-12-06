# Audit: a SaaS sign-up page

**Mode:** Audit, then fix. **References loaded:** `copy-forms-and-accessibility.md`, `hierarchy-and-affordances.md`, `color-and-contrast.md`.

Stock Claude Code built the sign-up page from [`prompts/1-generate.txt`](prompts/1-generate.txt). Claude Code with the skill then got [this prompt](prompts/2-audit.txt):

> index.html is the sign-up page of our product. Audit its UI and usability and write the findings to audit.md. Then apply the fixes in a new file, after.html, keeping it a single self-contained file with plain HTML, CSS and vanilla JavaScript. Leave index.html unchanged.

The prompt doesn't mention the skill; it triggered on its own.

| Before | After |
| :---: | :---: |
| [![Before](screenshots/before.png)](screenshots/before.png) | [![After](screenshots/after.png)](screenshots/after.png) |
| [`before/index.html`](before/index.html) | [`with-skill/after.html`](with-skill/after.html) |

## The audit

The full report is in [`with-skill/audit.md`](with-skill/audit.md): 18 findings ordered by severity, each written as symptom, violated rule and fix. The page looked finished, and the report still found:

- **A dark pattern.** The $12 Pro plan was pre-selected, while "14-day free trial, no credit card" appeared only in the side panel, which is hidden below 960px. Mobile users never saw it. The trial note now sits inside each paid plan, and the button reads "Start free Pro trial" (`COPY-05`, Golden Rule 14).
- **Invisible fields.** Input borders were `#b9bfd0` on white, 1.84:1 against the 3:1 minimum for UI components (`HIER-12`, `COLOR-06`).
- **Data the task doesn't need.** Phone was collected and never used. Company was required even though "Just me" was a team-size option. Phone is gone, Team size is optional, and Company became "Workspace name" with a hint (`FORM-03`, `COPY-01`).
- **A strength meter that disagreed with the validator.** "Abcdefgh" showed "Fair" in amber and was then rejected for missing a number.
- **No token scale.** About 11 font sizes and spacing values closer than 25% apart, replaced by a 5-step type scale and a 4–48px spacing scale (`LAY-02`, `TYPE-01`).

The report also lists where users would hesitate ("Is the $12 plan going to charge me?", "Can I use my Gmail?"), what it left alone on purpose and why, contrast checks for the new colors, and the 14-check self-audit it ran on `after.html`.

Every rule ID in the report exists in [`references/`](../../references), and each finding above was checked against the code of the "before" page.

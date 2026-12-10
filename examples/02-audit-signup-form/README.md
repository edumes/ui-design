# Audit: a SaaS sign-up page

**Mode:** Audit, then fix. **References loaded:** `heuristics-and-cognition.md`, `accessibility-wcag-aria.md`, `anti-slop.md`, `copy-forms-and-accessibility.md`, among others.

Stock Claude Code built the sign-up page from [`prompts/1-generate.txt`](prompts/1-generate.txt). Claude Code with the skill then got [this prompt](prompts/2-audit.txt):

> index.html is the sign-up page of our product. Audit its UI and usability and write the findings to audit.md. Then apply the fixes in a new file, after.html, keeping it a single self-contained file with plain HTML, CSS and vanilla JavaScript. Leave index.html unchanged.

The prompt doesn't mention the skill; it triggered on its own.

| Before | After |
| :---: | :---: |
| [![Before](screenshots/before.png)](screenshots/before.png) | [![After](screenshots/after.png)](screenshots/after.png) |
| [`before/index.html`](before/index.html) | [`with-skill/after.html`](with-skill/after.html) |

## The audit

The full report is in [`with-skill/audit.md`](with-skill/audit.md): 22 findings rated Blocker (2), Major (6), Minor (8) and Polish (6), each with the symptom, where it is, why it matters and the fix. The page looked finished, and the report still found:

- **Fields and focus nobody could see.** Input borders were about 1.9:1 and the focus glow about 1.8:1, under the 3:1 WCAG minimum for UI components. Both are Blockers. The fix is a darker border token for both themes and a solid 2px focus outline.
- **Hidden trial terms.** The $12 Pro plan was pre-selected, while "14-day free trial, no credit card" appeared only in a side panel that is hidden on mobile. The terms now sit under "Choose a plan" at every width. Pro stays the default.
- **No failure path.** The simulated sign-up always succeeded. The fixed page handles an email that is already registered (with "Sign in instead"), no connection and a server error, and keeps what the user typed.
- **A strength meter that disagreed with the validator.** `Abcdefgh!` showed "Good" and was then rejected for missing a number. The hint became a live checklist.
- **A vague error summary and a dead-end success screen.** The summary now lists and links each wrong field; the success screen gained "Resend email" and a real "Use a different email" button.

One finding was left for a person to decide: the form asks for 8 things, and company, team size and phone aren't needed to create an account. The audit recommends moving them to onboarding but did not remove them, because that changes the sign-up flow.

The report also lists what was already good and kept, the order to fix things in, and what it could not verify.

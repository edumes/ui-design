# New screen: account settings for a SaaS app

**Mode:** New screen. **References loaded:** `hierarchy-and-affordances.md`, `copy-forms-and-accessibility.md`.

Claude Code got [the same prompt](prompts/1-generate.txt) twice, once without the skill and once with it:

> Create the account settings page of a SaaS project management app as a single self-contained file named index.html, using plain HTML and CSS (a little vanilla JavaScript is fine). It should cover the profile (name, email, avatar), changing the password, notification preferences, connected integrations (Slack, GitHub, Google Drive), team members with their roles and pending invites, and deleting the account. Use realistic sample data.

The prompt doesn't mention the skill; it triggered on its own.

| Without the skill | With the skill |
| :---: | :---: |
| [![Without the skill](screenshots/without-skill.png)](screenshots/without-skill.png) | [![With the skill](screenshots/with-skill.png)](screenshots/with-skill.png) |
| [`without-skill/index.html`](without-skill/index.html) | [`with-skill/index.html`](with-skill/index.html) |

## What differs

Both pages work and cover everything the prompt asked for, with the same layout: a section list on the left and stacked cards. The differences follow the skill's rules:

| | Without the skill | With the skill |
| :--- | :--- | :--- |
| Primary buttons | 5 solid ones on the same page, 2 of them disabled | 1 (Save changes); every other action is secondary or a link |
| Small grey text | `#8a93a3` on white, 3.1:1, used for help text, emails and descriptions at 12.5px | 5.2:1 for the lightest grey, 7.6:1 for secondary text |
| Font sizes | 12, in px (10.5 to 24) | 6-step `rem` scale |
| Shadows | One shadow token plus 3 one-off values | 4-level scale |
| Empty invites list | A plain "No pending invites" line | An icon and a pointer to the invite form |
| Keyboard | No skip link | Skip link to the main content |

## Where the skill fell short

- **Misaligned labels.** In each pair of side-by-side fields (first and last name, new and confirm password, email summary and pause), the right-hand field sits 24px lower. The CSS rule `.field + .field { margin-top }` also matches the second field inside a row.
- **Four font weights** (400, 500, 600, 700), where the skill asks for two.
- **Browser `confirm()` dialogs** for removing a member and disconnecting an integration, same as the version without the skill.

A run with the skill doesn't always follow every rule, and output differs from run to run.

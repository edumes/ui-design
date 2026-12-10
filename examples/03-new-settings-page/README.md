# New screen: account settings for a SaaS app

**Mode:** New screen. **References loaded:** `anti-slop.md`, `states-and-feedback.md`, `accessibility-wcag-aria.md`.

Claude Code got [the same prompt](prompts/1-generate.txt) twice, once without the skill and once with it:

> Create the account settings page of a SaaS project management app as a single self-contained file named index.html, using plain HTML and CSS (a little vanilla JavaScript is fine). It should cover the profile (name, email, avatar), changing the password, notification preferences, connected integrations (Slack, GitHub, Google Drive), team members with their roles and pending invites, and deleting the account. Use realistic sample data.

The prompt doesn't mention the skill; it triggered on its own.

| Without the skill | With the skill |
| :---: | :---: |
| [![Without the skill](screenshots/without-skill.png)](screenshots/without-skill.png) | [![With the skill](screenshots/with-skill.png)](screenshots/with-skill.png) |
| [`without-skill/index.html`](without-skill/index.html) | [`with-skill/index.html`](with-skill/index.html) |

## What differs

Both pages cover everything the prompt asked for, with the same layout: a section list on the left and stacked sections. The version with the skill goes further on states and safety:

| | Without the skill | With the skill |
| :--- | :--- | :--- |
| Small grey text | `#8a93a3` on white, 3.1:1, for help text, emails and descriptions | `#57606a`, 5.7:1 to 6.4:1 on every surface, and 6.5:1 or more in dark mode |
| Font sizes | 12, in px (10.5 to 24) | 5 `rem` tokens |
| Font weights | 5 (400, 500, 600, 650, 700) | 2 (400, 600) |
| Destructive actions | Browser `confirm()` | Native `<dialog>`; deleting the account lists the consequences, asks who takes over the workspace and requires typing your email, then offers "Cancel deletion" during a 14-day grace period |
| Reversible actions | Mostly applied with no way back | Role changes, removed photos and revoked invites offer Undo |
| Busy and error states | No busy states | Saving and connecting states, and invite validation (bad email, existing member, duplicate invite, no seats left) |

## Where the skill fell short

- **Several solid buttons.** Each section has its own Save, which the skill's settings guidance asks for. But "Connect Google Drive" and "Send invite" are also solid, so a screen can show several primary-looking buttons at once.
- **Partial verification.** It checked screenshots at 1440 and 390 px and in dark mode, and fixed two bugs they showed (hidden elements that were visible, and sideways scrolling on mobile). It did not run the keyboard or screen-reader pass, and said so.

A run with the skill doesn't always follow every rule, and output differs from run to run.

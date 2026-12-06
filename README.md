# ui-design

An agent skill that designs, refactors and audits web and mobile interfaces with the rules from two books: *Refactoring UI* for visual craft and *Don't Make Me Think, Revisited* for usability. Its rules carry IDs that point back to the books, and its audits cite them for every finding, so you can check the reasoning instead of taking it on taste.

## Before and after

Stock Claude Code (Opus 5.5) made every "before" screen. Claude Code with this skill made every "after". Click a screenshot for the full example.

### Auditing a sign-up page

| Before | After the audit |
| :---: | :---: |
| [![Sign-up page before](examples/02-audit-signup-form/screenshots/before.png)](examples/02-audit-signup-form) | [![Sign-up page after](examples/02-audit-signup-form/screenshots/after.png)](examples/02-audit-signup-form) |

An excerpt from the first of the 18 findings in [the audit](examples/02-audit-signup-form/with-skill/audit.md):

> **1. The paid plan is pre-selected, and the trial terms are hidden where the choice is made.**
> Pro ($12/user/mo) is checked by default. The only mention of "14-day free trial, no credit card" is in the side panel, and that panel's perks list is `display:none` below 960px. Mobile users never see it.
> **Rules broken:** Be upfront about prices `COPY-05 [DMMT-C11-04]`. Resist deceptive patterns (Golden Rule 14).

### Refactoring a dashboard

| Before | Refactored with the skill |
| :---: | :---: |
| [![Dashboard before](examples/01-refactor-dashboard/screenshots/before.png)](examples/01-refactor-dashboard) | [![Dashboard refactored with the skill](examples/01-refactor-dashboard/screenshots/with-skill.png)](examples/01-refactor-dashboard) |

Same data and features. The skill replaced 9 ad hoc font sizes and 5 weights with a 5-step scale and 2 weights, fixed text below 4.5:1 contrast, made the blue order numbers real links, and gave the row actions borders so they show without hover. The example also has the [same refactor done without the skill](examples/01-refactor-dashboard).

### Designing a settings page from scratch

| Without the skill | With the skill |
| :---: | :---: |
| [![Settings page without the skill](examples/03-new-settings-page/screenshots/without-skill.png)](examples/03-new-settings-page) | [![Settings page with the skill](examples/03-new-settings-page/screenshots/with-skill.png)](examples/03-new-settings-page) |

Same prompt. With the skill: one solid primary button instead of five, grey text at 5.2:1 instead of 3.1:1, and a 6-step `rem` type scale instead of 12 px sizes. It also misaligned its paired form fields; [the example](examples/03-new-settings-page) lists what it got wrong.

## Examples

Each example folder has its prompts, every file Claude Code generated, and the screenshots. None of them were made by hand; [How the examples were made](#how-the-examples-were-made) explains the setup.

| Example | Mode | What it shows |
| :--- | :--- | :--- |
| [Refactor a dashboard](examples/01-refactor-dashboard) | Refactor | The same refactor prompt with and without the skill. Without it, the CSS still had 9 font sizes and 6 weights. With it, a 5-step type scale, 2 weights, and fixes for failing contrast, fake links and hover-only buttons. |
| [Audit a sign-up page](examples/02-audit-signup-form) | Audit | 18 findings ordered by severity, each tied to a rule, then the fixed page. The first finding is a pre-selected paid plan whose trial terms were hidden on mobile. |
| [Design a settings page](examples/03-new-settings-page) | New screen | The same prompt with and without the skill: one solid primary button instead of five, and grey text at 5.2:1 instead of 3.1:1. Also lists where the skill fell short in that run. |
| [Plan a usability test](examples/04-usability-test-plan) | Usability test plan | A two-round plan for a team with no budget and no testing experience: recruiting, a word-for-word script, tasks, a debrief and printable templates. |

## What it does

The skill sorts each request into one of four modes and shapes its output to match:

| Mode | You ask for | You get |
| :--- | :--- | :--- |
| New screen | A screen or component from scratch | Markup on a constrained token scale, a clear primary/secondary/tertiary hierarchy, and an empty state where content is user-generated |
| Refactor | A cleanup of a cluttered or confusing screen | The changed code and a list of the problems it fixed |
| Audit | A review of a screen, token set, copy, navigation or form | Findings ordered by how badly they block users, each written as `Symptom → Rule [ID] → Fix` |
| Usability test plan | A plan to test a screen with real people | Tasks, a neutral moderation script and a debrief template |

Before it writes anything, it ranks every element on the screen as primary, secondary or tertiary and lists each spot where a user would hesitate. It then loads only the reference files the task touches, out of nine: process and tokens, hierarchy and affordances, layout and spacing, typography, color and contrast, depth and polish, navigation and search, copy and forms, and usability testing. Before it answers, it runs a 14-check self-audit (contrast, one primary action per page, values on the spacing scale, visible labels and more) and fixes whatever fails.

Rule IDs come in two layers. `HIER-11` is the skill's own rule. `[RUI-C02-07]` points to chapter 2 of *Refactoring UI* and `[DMMT-C12-01]` to chapter 12 of *Don't Make Me Think*, so any recommendation can be traced back to the book.

It leaves alone application architecture, state, performance, backend logic, brand direction, marketing copy and legal WCAG compliance audits.

## Install

With the [skills CLI](https://github.com/vercel-labs/skills), for any agent it supports:

```sh
npx skills add edumes/ui-design
```

Or by hand, for Claude Code:

```sh
git clone https://github.com/edumes/ui-design ~/.claude/skills/ui-design
```

## Usage

Ask for UI work the way you normally would. The skill loads on requests to create or change a page, screen, form, dashboard or component, even when they don't mention design, and on requests to review UI or plan a usability test. In Claude Code you can also call it directly:

```text
/ui-design audit the checkout page in src/pages/checkout.tsx
```

The kinds of requests it is written for:

- "This settings page feels cluttered. Clean it up."
- "Review our pricing page for usability problems."
- "Our badges are hard to read. Fix the colors without losing contrast."
- "Plan a usability test for the onboarding flow. We have no budget."

## How the examples were made

[`examples/reproduce.sh`](examples/reproduce.sh) runs every prompt through `claude -p` in a fresh temporary folder:

- Both sides use the same model (Opus 5.5) and the same prompt.
- "With skill" installs this repository as a project skill. "Without skill" is stock Claude Code.
- Both leave out user settings, plugins, MCP servers and `CLAUDE.md` files, so the skill is the only difference. Claude Code's built-in skills stay on for both, as they would for anyone.
- The prompts, in `examples/*/prompts/`, never mention the skill. It triggered on its own in every run that had it installed.

To regenerate everything, run `./examples/reproduce.sh`. It makes 8 Claude Code runs on your account, and the output will differ from run to run.

## Sources

- Adam Wathan and Steve Schoger, [*Refactoring UI*](https://www.refactoringui.com/)
- Steve Krug, [*Don't Make Me Think, Revisited: A Common Sense Approach to Web Usability*](https://sensible.com/dont-make-me-think/)

The skill restates the books' rules as instructions for an agent. It does not include the books.

## License

[MIT](LICENSE)

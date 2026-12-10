# ui-design

An agent skill that designs, redesigns, audits and aligns web and mobile screens. It works inside your project's own design system, checks each screen against established usability and accessibility principles (Nielsen's heuristics, Norman, Shneiderman, WCAG 2.2, the patterns of enterprise design systems, *Refactoring UI* and *Don't Make Me Think*), and removes the generic look of AI-made UI. Each audit finding names the principle it breaks, so you can check the reasoning instead of taking it on taste.

## Before and after

Stock Claude Code (Opus 5.5) made every "before" screen. Claude Code with this skill made every "after". Click a screenshot for the full example.

### Redesigning a screen inside an existing design system

| Before | Redesigned without the skill | Redesigned with the skill |
| :---: | :---: | :---: |
| [![Orders list before](examples/05-redesign-in-design-system/screenshots/before.png)](examples/05-redesign-in-design-system) | [![Orders list without the skill](examples/05-redesign-in-design-system/screenshots/without-skill.png)](examples/05-redesign-in-design-system) | [![Orders list with the skill](examples/05-redesign-in-design-system/screenshots/with-skill.png)](examples/05-redesign-in-design-system) |

An ERP's sales orders page, written before the app had a design system, redesigned in a folder that now has one. Both versions found the system and used its tokens. Without the skill, the table no longer fits a 1440px screen and the Total column is cut off. With the skill, the redesign checked itself in screenshots. It replaced 9 sideways-scrolling tabs with a Status filter that shows counts, kept rows to one line, moved row actions into a menu with Cancel set apart, and removed a subtitle that only repeated the title.

### Auditing a sign-up page

| Before | After the audit |
| :---: | :---: |
| [![Sign-up page before](examples/02-audit-signup-form/screenshots/before.png)](examples/02-audit-signup-form) | [![Sign-up page after](examples/02-audit-signup-form/screenshots/after.png)](examples/02-audit-signup-form) |

An excerpt from [the audit](examples/02-audit-signup-form/with-skill/audit.md), which has 22 findings rated Blocker, Major, Minor and Polish:

> **3. Major — The paid plan is pre-selected and shows "$12 / user / mo", but the trial terms are only in the side panel** (`.perks`, hidden at ≤960 px). On mobile, nothing on screen says that Pro is free for 14 days or that no card is needed.
> → Heuristic 6, recognition over recall (bring decision information to the decision). Honesty rule: no hidden costs.
> → Put "Pro and Business start with a 14-day free trial. No credit card required." as a hint under the "Choose a plan" legend, visible at every width.

### Refactoring a dashboard

| Before | Refactored with the skill |
| :---: | :---: |
| [![Dashboard before](examples/01-refactor-dashboard/screenshots/before.png)](examples/01-refactor-dashboard) | [![Dashboard refactored with the skill](examples/01-refactor-dashboard/screenshots/with-skill.png)](examples/01-refactor-dashboard) |

Same data and features. The skill cut 5 font weights to 2, fixed text below the contrast minimum, made the blue order numbers real links, added an empty state for the orders table and named each row action after its order. Its own screenshots caught two layout bugs, which it fixed before answering. The example also has the [same refactor done without the skill](examples/01-refactor-dashboard).

### Designing a settings page from scratch

| Without the skill | With the skill |
| :---: | :---: |
| [![Settings page without the skill](examples/03-new-settings-page/screenshots/without-skill.png)](examples/03-new-settings-page) | [![Settings page with the skill](examples/03-new-settings-page/screenshots/with-skill.png)](examples/03-new-settings-page) |

Same prompt. With the skill: grey text at 5.7:1 or more instead of 3.1:1, 2 font weights instead of 5, real dialogs instead of `confirm()`, Undo for reversible actions, and a guarded account deletion with a grace period. It still shows several solid buttons at once; [the example](examples/03-new-settings-page) lists what it got wrong.

## Examples

Each example folder has its prompts, every file Claude Code generated, and the screenshots. None of them were made by hand; [How the examples were made](#how-the-examples-were-made) explains the setup.

| Example | Mode | What it shows |
| :--- | :--- | :--- |
| [Refactor a dashboard](examples/01-refactor-dashboard) | Redesign | The same refactor prompt with and without the skill. With it: 2 font weights, passing contrast, real links, an empty state, named row actions, and two layout bugs found in its own screenshots. |
| [Audit a sign-up page](examples/02-audit-signup-form) | Audit | 22 findings rated by severity, each naming the principle it breaks, then the fixed page: visible borders and focus, upfront trial terms, failure states and a working success screen. |
| [Design a settings page](examples/03-new-settings-page) | New screen | The same prompt with and without the skill: readable grey text, 2 weights, dialogs, Undo and a guarded deletion. Also lists where the skill fell short. |
| [Plan a usability test](examples/04-usability-test-plan) | Usability test plan | A dated two-round plan for a team with no budget and no testing experience, with participants and tasks chosen for the page's known risks. |
| [Redesign inside a design system](examples/05-redesign-in-design-system) | Redesign | An old orders page moved onto the app's design system, with and without the skill. Without it, the table overflows the screen. |

## What it does

The skill sorts each request into a mode and shapes its output to match:

| Mode | You ask for | You get |
| :--- | :--- | :--- |
| Audit | A review of a screen, flow, form or component | Findings ordered by severity (Blocker, Major, Minor, Polish), each written as `Symptom → Principle → Concrete fix` |
| Redesign | A better version of an existing screen | A short diagnosis, the changes applied in code with every original feature kept, and before/after screenshots |
| New screen | A screen or component from scratch | The screen built from the project's own components and tokens, with its loading, empty, error and validation states |
| Consistency sweep | Screens of the same kind brought in line | A screens × conventions matrix of divergences, then fixes toward the best existing screen |
| Adapter | A description of your design system for the skill | A project adapter document (see below) |
| Usability test plan | A plan to test a screen with real people | Tasks, a neutral moderation script and a debrief template |

Every task runs the same six phases:

1. **Load the project's system.** It reads the project adapter, or the tokens, component library and two or three of the best existing screens of the same type. The project's system decides how things look; the skill decides what a good screen must do.
2. **Understand the screen.** It works out who uses the screen and how often (this sets the density: compact for daily operational screens, comfortable for occasional ones), the primary task, the screen type, the real data, and every state the screen can be in.
3. **Diagnose.** A five-second glance test, Nielsen's ten heuristics, a WCAG 2.2 AA pass, a scan for generic AI output, conformance to the system, and visual craft.
4. **Build** from the system's components and tokens: structure before decoration, every state designed, copy in the domain's words. When a component is missing, it composes one from existing parts or proposes a shared component instead of a one-off.
5. **Verify in the browser.** Before and after screenshots on desktop and mobile, light and dark, plus keyboard, zoom and contrast checks. It says so when it could not verify.
6. **Self-audit** against 11 checks, fixing whatever fails.

### No AI slop

[`references/anti-slop.md`](references/anti-slop.md) lists what generic AI output looks like and how to detect it in a diff:

- **Ignoring the system:** raw colors, arbitrary values, hand-rolled controls, and new looks for things the system already has.
- **Template visuals:** gradients, glassmorphism, cards inside cards, emoji icons, an icon on everything, centered everything, decorative stat cards.
- **AI copy:** welcome text, subtitles that repeat the title, feature selling inside the product, and vague buttons like "Submit".

### Project adapters

An adapter is a short document kept in your repository. It tells the skill where your tokens live, which component to use for each need, which existing screen is the reference for each screen type, your copy and i18n conventions, how to run the app for visual checks, and your known UI debts so the skill doesn't copy them. [`references/design-system-adapter.md`](references/design-system-adapter.md) describes the format. Ask the skill to write one ("document our design system for the ui-design skill"), or let it build a quick inventory on the fly when there is none.

### References

It loads only the references the task needs, out of fifteen: heuristics and cognition, WCAG 2.2 and ARIA patterns, data-heavy screens (tables, filters, forms, detail pages, settings, dashboards), states and feedback, anti-slop, design-system adapters, process and tokens, hierarchy and affordances, layout and spacing, typography, color and contrast, depth and polish, navigation and search, copy and forms, and usability testing.

It leaves alone application architecture, state management, performance, backend logic, brand creation, illustration, marketing copy and legal WCAG conformance reports.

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
- "Make all our list pages follow the same pattern."
- "Plan a usability test for the onboarding flow. We have no budget."

## How the examples were made

[`examples/reproduce.sh`](examples/reproduce.sh) runs every prompt through `claude -p` in a fresh temporary folder:

- Both sides use the same model (Opus 5.5) and the same prompt.
- "With skill" installs this repository as a project skill. "Without skill" is stock Claude Code.
- Both leave out user settings, plugins, MCP servers and `CLAUDE.md` files, so the skill is the only difference. Claude Code's built-in skills stay on for both, as they would for anyone.
- Both may take screenshots with Playwright's CLI (`npx -y playwright screenshot`), the only shell command allowed, so the skill can check its own work in a browser.
- The prompts, in `examples/*/prompts/`, never mention the skill. It triggered on its own in every run that had it installed.

To regenerate everything, run `./examples/reproduce.sh`. It makes 12 Claude Code runs on your account, and the output will differ from run to run.

## Sources

- Jakob Nielsen, [10 Usability Heuristics for User Interface Design](https://www.nngroup.com/articles/ten-usability-heuristics/), severity ratings and response-time limits (Nielsen Norman Group)
- Ben Shneiderman, *Designing the User Interface*: the eight golden rules of interface design
- Don Norman, *The Design of Everyday Things* (revised edition)
- ISO 9241-110:2020, *Ergonomics of human-system interaction: Interaction principles*
- Jon Yablonski, [*Laws of UX*](https://lawsofux.com/)
- W3C, [WCAG 2.2](https://www.w3.org/TR/WCAG22/) and the [ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/)
- Design systems: [IBM Carbon](https://carbondesignsystem.com/), [Atlassian](https://atlassian.design/), [Shopify Polaris](https://polaris.shopify.com/), [GOV.UK](https://design-system.service.gov.uk/), [Material 3](https://m3.material.io/)
- Adam Wathan and Steve Schoger, [*Refactoring UI*](https://www.refactoringui.com/)
- Steve Krug, [*Don't Make Me Think, Revisited*](https://sensible.com/dont-make-me-think/)

The skill restates these sources as instructions for an agent. It does not include them.

## License

[MIT](LICENSE)

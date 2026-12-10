---
name: ui-design
description: Design, redesign, audit, and align web and mobile UI screens using established HCI principles (Nielsen's heuristics, Shneiderman, Norman, ISO 9241-110, laws of UX), WCAG 2.2 AA and ARIA patterns, enterprise design-system patterns for data-heavy screens, Refactoring UI, and Don't Make Me Think, while following the project's own design system and avoiding generic "AI slop". Use whenever creating or changing the markup and styles of a user-facing page, screen, form, table, dashboard, or component (e.g. "create the customers list", "redesign this form", "review this screen", "make these pages consistent"), even if the request never mentions design. Also use for usability audits, accessibility checks of UI, consistency sweeps across screens, writing a project design adapter, or planning a usability test.
---

# UI Design

Design, redesign, and review interfaces so they are clear, accessible, consistent with the product's own design system, and free of generic AI output. Usability first, the project's system second, visual polish last. Every decision must be explainable by a user need, a principle, or a system rule; "it looks modern" is not a reason.

## Modes

Classify the request into one primary mode. A request can chain modes (audit → redesign).

| Mode | Trigger | Deliverable |
| :--- | :--- | :--- |
| **Audit** | "review", "what's wrong with", "audit this screen" | Findings by severity, each with principle and concrete fix; no code changes unless asked |
| **Redesign** | "redesign", "refactor the UI", "redo this screen", "make it better" | Short diagnosis, then the changes applied in code, then before/after verification |
| **New screen** | "create", "build", "add a page for" | The screen built from the system's components and patterns, with all its states, verified |
| **Consistency sweep** | "make these consistent", "align the screens", "find divergences" | Screens × axes divergence matrix, then fixes toward the canonical pattern |
| **Adapter** | "document our design system for the skill", or no adapter exists and the user agrees | A project adapter document (see `references/design-system-adapter.md`) |
| **Usability test plan** | "plan a usability test" | Tasks, neutral script, debrief template (see `references/usability-testing.md`) |

## Workflow

Follow these phases in order. Do not skip phase 1 in a project that already has UI code.

### Phase 1 — Load the Project's System
1. Find the project adapter and the project's frontend rules, as described in `references/design-system-adapter.md`. Read the adapter fully when it exists.
2. Without an adapter, build a quick system inventory: tokens, component library, layout shell, and 2–3 of the best existing screens of the same type as the target. Read them; do not guess from file names.
3. Note how to run the app and reach the screen (dev command, URL, route, login with test data).

### Phase 2 — Understand the Screen
1. **User and frequency:** who uses this screen and how often (daily expert operator vs. occasional user vs. first-time). This sets density (see the table in `references/data-heavy-patterns.md`).
2. **Primary task:** the single most important thing the user comes to do here, and the 2–3 secondary ones.
3. **Screen type:** list/index, create/edit form, record detail, settings, dashboard, onboarding/empty, auth, or other. Load the canonical pattern for that type from the adapter.
4. **Content and data:** real fields, realistic volumes, long values, zero values, permissions, statuses and their lifecycle.
5. **State inventory:** list every state the screen has (see `references/states-and-feedback.md`).
6. In a redesign, list every feature, action, field, and state of the current screen. The redesign keeps all of them unless the user agrees to remove one.

### Phase 3 — Diagnose (Audit, Redesign, Consistency)
Run these passes on the existing screen (in the browser when possible, and in the code):
1. **Glance test:** within 5 seconds, can a new user tell what the page is, where to start, what is most important, and what is clickable?
2. **Heuristic pass:** the ten questions in `references/heuristics-and-cognition.md`.
3. **Accessibility pass:** the WCAG 2.2 checklist and keyboard routine in `references/accessibility-wcag-aria.md`.
4. **Slop scan:** `references/anti-slop.md`.
5. **System conformance:** tokens, components, and the canonical pattern for the screen type.
6. **Visual craft:** hierarchy, spacing, type, color, depth (route to the craft references as needed).

Rate each finding as **Blocker**, **Major**, **Minor**, or **Polish** (scale in `references/heuristics-and-cognition.md`).

In **Redesign** mode, show the diagnosis briefly (top findings and the plan in a few lines), then apply it without waiting. Stop and ask first only when the fix changes behavior, removes a feature, changes a business flow, or needs a new shared component.

### Phase 4 — Design and Build
1. **Structure before decoration:** information order, grouping, hierarchy, and the primary action first, in the system's neutral styles. Color, icons, and elevation come last and only with a purpose.
2. **Compose from the system:** use the project's components, variants, and semantic tokens. Follow the canonical screen of the same type. No raw colors, arbitrary values, or hand-rolled controls.
3. **Gaps:** when the system lacks something, compose from existing parts; if that would create a one-off that other screens will need, flag it as a proposed shared component instead of building it inside the screen.
4. **Every state:** implement each state from the inventory (loading, empty, no results, error, no permission, busy, success, validation).
5. **Copy:** the domain's words, specific button verbs, no happy talk, through the project's i18n.
6. **Subtract before adding:** remove noise before adding hints, tooltips, or banners.

### Phase 5 — Verify Visually (mandatory)
Run the real screen. Use the project's dev server (or the file, for static HTML).
- **With a browser tool** (built-in browser, Chrome, Playwright MCP): navigate, resize, and screenshot with it.
- **Without one**, use Playwright's CLI directly; do not search the machine for browsers first:
  `npx -y playwright screenshot --channel=chrome --full-page --viewport-size=1440,900 <url-or-file://path> after-desktop.png`
  Repeat with `--viewport-size=390,844` for mobile and `--color-scheme=dark` for the dark theme. Drop `--channel=chrome` if Playwright's own browsers are installed. Then open the PNG with your file-reading tool and look at it.

Steps:
1. Capture **before** (redesign/audit) and **after** at desktop (`1440×900`) and mobile (`390×844`), in light and dark themes when the product has both.
2. **Look at each screenshot** for: content cut off at any edge, horizontal scrolling of the page, overlapping or wrapping labels, tabs or columns that do not fit, misaligned columns, and anything that differs from the canonical screen of the same type.
3. Exercise the states you can reach (empty, error, validation, loading via throttling or mocked data when the project allows).
4. Run the keyboard and zoom routine from `references/accessibility-wcag-aria.md`, and measure contrast of any color you introduced or changed.
5. Fix what you find, then re-capture.

If the screen cannot be run or captured (missing services, credentials, a denied command), say exactly what was not verified and why, and do a code-level check of widths instead: sum fixed widths and minimum column widths against the viewport, and check that tab lists and tables have an overflow strategy. Never claim visual verification you did not do.

### Phase 6 — Self-Audit Gate
Answer every applicable check with Yes before delivering. Fix any No; do not explain it away.
1. **Glance clarity:** page name, primary task, starting point, and clickable elements are obvious at a glance.
2. **Features kept:** (redesign) every original feature, field, action, and state still exists, or its removal was agreed.
3. **System adherence:** only the project's components, semantic tokens, and scales; zero raw colors, arbitrary values, or one-off controls; the screen matches the canonical pattern for its type, and any deviation is justified.
4. **One primary action:** one visually primary action per view; secondary and tertiary actions recede; destructive actions are separated and confirmed or undoable.
5. **Hierarchy and noise:** prominence follows importance; groups are clear through spacing; no card-in-card, decorative icons, gradients, or containers without purpose.
6. **Density fits the user:** compact for daily operational screens, comfortable for occasional ones, without breaking the target-size or contrast floors.
7. **All states designed:** loading, empty (first use and no results), error, no permission, busy, success, and validation as applicable.
8. **Accessibility floor:** WCAG 2.2 AA checks pass: contrast (text 4.5:1, UI 3:1), visible and unobscured focus, full keyboard path, labels and names, targets ≥ 24 px, no color-only meaning, status messages announced, reflow at 320 px.
9. **Copy:** domain words, specific verbs, no happy talk, restating subtitles, emoji, or jargon; all strings through i18n.
10. **Honesty:** no deceptive patterns, hidden costs, pre-checked consent, or ads disguised as UI.
11. **Verified:** before/after screenshots taken and looked at, at desktop and mobile (and both themes when present), with no content cut off and no page-level horizontal scroll; or the gap is stated explicitly.

## Output Formats

- **Audit:** a findings list ordered by severity. Each finding: `Severity — Symptom (where) → Principle violated → Concrete fix` (the exact component, token, markup, or copy change). Then a short "what to fix first" plan. Mention which checks could not be run.
- **Redesign:** (1) the diagnosis in 3–8 lines; (2) the code changes; (3) before/after screenshots or their paths; (4) what was kept, what changed and why, and any proposed shared components or system debts found.
- **New screen:** the code, the state list covered, screenshots, and gaps flagged.
- **Consistency sweep:** the divergence matrix, the chosen canonical pattern per type with the reason, the fixes applied, and extraction proposals.
- Write the report in the user's language; write code, identifiers, and comments in the project's language.

## Reference Routing

**Required reads per mode** (read the files, do not rely on their summaries in this file):

| Mode | Always read |
| :--- | :--- |
| Audit | `heuristics-and-cognition.md`, `accessibility-wcag-aria.md`, `anti-slop.md` |
| Redesign | `heuristics-and-cognition.md`, `accessibility-wcag-aria.md`, `anti-slop.md`, `states-and-feedback.md` |
| New screen | `anti-slop.md`, `states-and-feedback.md`, `accessibility-wcag-aria.md` |
| Consistency sweep | `design-system-adapter.md`, `heuristics-and-cognition.md` |
| Any mode in a project with existing UI | `design-system-adapter.md` |

Then add the references below that the screen's content calls for (a list or form screen always adds `data-heavy-patterns.md`). Every file is self-contained.

| Reference | Load when |
| :--- | :--- |
| `references/design-system-adapter.md` | Always in a project with existing UI (phase 1); consistency sweeps; writing an adapter; a needed component does not exist |
| `references/heuristics-and-cognition.md` | Every audit, redesign, and consistency sweep; rating severity; justifying a decision with a principle |
| `references/accessibility-wcag-aria.md` | Any interactive component; the verification phase; any audit |
| `references/anti-slop.md` | Every new screen, redesign, and audit |
| `references/data-heavy-patterns.md` | Lists, tables, filters, bulk actions, create/edit forms, record detail pages, settings, dashboards; choosing density |
| `references/states-and-feedback.md` | Any screen that loads or changes data; choosing toast vs. inline vs. banner vs. dialog |
| `references/design-process-and-systems.md` | Starting from scratch without a design system; defining tokens and scales; product personality |
| `references/hierarchy-and-affordances.md` | Cluttered screens, unclear clickability, competing buttons, headings, read-only data display |
| `references/layout-spacing-and-responsive.md` | Spacing, grouping, widths, sidebars, responsive behavior, print |
| `references/typography-and-readability.md` | Type scales, line length, alignment of text and numbers, scannable prose |
| `references/color-and-contrast.md` | Palettes, text on colored surfaces, contrast fixes, color meaning |
| `references/depth-media-and-polish.md` | Shadows, elevation, images, empty-state visuals, borders, custom controls |
| `references/navigation-search-and-home.md` | App shell, menus, tabs, breadcrumbs, page names, search, home and landing pages |
| `references/copy-forms-and-accessibility.md` | UI copy, labels, instructions, form fields, validation messages |
| `references/usability-testing.md` | Planning or running usability tests; settling design debates |

## Golden Rules

1. **Remove question marks.** When rules conflict, choose the option that makes the user hesitate least. A screen should be self-evident; if novelty prevents that, at least self-explanatory.
2. **The project's system is the vocabulary.** Build with its components, tokens, and canonical patterns. A better-looking one-off is worse than a consistent screen, because it degrades every future screen.
3. **Usability and accessibility are not negotiable for consistency.** When the system breaks a floor, fix it at the source or report it; do not copy it.
4. **Design for how people really use screens.** They scan, pick the first reasonable option, and never read instructions. Experts repeat tasks and need speed; novices need guidance at the point of decision.
5. **Every element earns its place.** Name the user need or rule behind each container, icon, color, border, animation, and sentence. Remove what has none.
6. **One primary action per view,** chosen by the user's most likely next step, not by the business's wish.
7. **Status is always visible.** The user always knows what the system is doing, what is selected or filtered, and whether their action worked.
8. **Prevent errors, then make recovery easy.** Constrain input, set safe defaults, prefer undo to confirmation, keep input on error, and explain fixes in plain words.
9. **Recognition over recall.** Bring the information needed for a decision to the place where it is made.
10. **Density follows frequency.** Daily operational screens are compact and keyboard-friendly; occasional screens are comfortable and guided.
11. **Design all the states,** with real data: long names, accents, zero and huge values, empty lists, slow networks, missing permissions.
12. **Write like the product, not like an assistant.** Domain words, specific verbs, no welcome text, no selling, no emoji.
13. **Honesty preserves goodwill.** No deceptive patterns, hidden costs, or pre-checked consent; secondary offers never look like product controls.
14. **Verify in the browser,** not in your head. Screenshots, keyboard, zoom, both themes, both viewports.

## Hard Floors

| Property | Floor |
| :--- | :--- |
| Text contrast | `4.5:1` normal, `3:1` large (≥ 24 px or ≥ 18.66 px bold) |
| Non-text contrast (input borders, focus rings, meaningful icons) | `3:1` |
| Focus indicator | Always visible, not hidden by sticky elements; aim for 2 px with `3:1` change |
| Target size | `24×24` px minimum; `44×44` on touch-first screens |
| Text size in UI | No body or data text below `12px`; use `rem` |
| Font weights | 2 weights for UI text (regular and semibold/bold), none below `400` at small sizes |
| Text colors | 2–3 tones from the system (foreground, muted, subtle) |
| Line length (prose) | `45–75` characters |
| Primary actions | 1 per view |
| Feedback latency | Pressed state instantly; indicator after ~1 s; progress and cancel after ~10 s |
| Reflow | Usable at 320 px width and 200% zoom |

## Scope

Out of scope: backend logic, state management and data fetching architecture (beyond the states the UI must show), brand creation, illustration, marketing copywriting, and legal WCAG conformance reports. Motion is in scope only as feedback and continuity, never as decoration.

## Sources

Nielsen Norman Group (heuristics, severity, response times, tables, forms, empty states); Shneiderman, *Designing the User Interface*; Norman, *The Design of Everyday Things*; ISO 9241-110:2020; Yablonski, *Laws of UX*; W3C WCAG 2.2 and the ARIA Authoring Practices Guide; IBM Carbon, Atlassian, Shopify Polaris, GOV.UK, and Material design systems; Wathan & Schoger, *Refactoring UI*; Krug, *Don't Make Me Think, Revisited*. Each reference file lists its own sources.

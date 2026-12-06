---
name: ui-design
description: Design, build, refactor, and audit web and mobile UI with rules from Refactoring UI and Don't Make Me Think—hierarchy, spacing, typography, HSL color, depth, navigation, search, home pages, forms, UI copy, basic accessibility, and DIY usability tests. Use whenever creating or changing the markup and styles of a user-facing page, screen, form, dashboard, or component (e.g. "create a settings page", "build a sign-up form", "make a landing page in HTML/CSS"), even if the request never mentions design. Also use when fixing cluttered layouts or unclear clickability, tuning contrast or type scales, reviewing navigation, copy, or forms, or planning a usability test.
---

# UI Design

Executable design, refactoring, and audit skill for web and mobile interfaces, independent of framework or component library. It combines two sources: *Refactoring UI* (visual craft, tagged `[RUI-…]`) and *Don't Make Me Think* (usability, tagged `[DMMT-…]`). Solve hierarchy, clarity, and generous spacing first, and decorate last.

## Scope Boundaries

### In Scope
- Feature-first visual workflow, grayscale-first prototyping, short design-to-code cycles, constrained token systems, and product personality via font, color, `border-radius`, and language.
- Visual hierarchy, cognitive load reduction, scannable layout, functional zones, visual noise removal, read-only data labels, semantic vs. visual headings (`h1`–`h6`), icon/border weight, and action hierarchy (including destructive flows).
- Clickability and input affordances, touch (no-hover) interfaces, visited link states, mobile prioritization, and print stylesheets.
- White space discipline, non-linear spacing scales, unambiguous grouping, content-driven widths (`max-width`), fixed sidebars, and non-proportional responsive scaling.
- Non-linear type scales (`rem`/`px`), UI typeface filtering, `45`–`75` character line length, `baseline` alignment, `line-height`, `letter-spacing`, text/number alignment, link emphasis, and scannable prose.
- HSL palettes (`100`–`900`), grey temperature, saturation compensation, hue rotation, text on colored surfaces, WCAG contrast (`4.5:1` / `3:1`), contrast flipping, and never relying on color alone.
- Light-from-above depth, ~5-level and two-part shadow systems, photos and text over images, image and icon scaling, user-uploaded image framing, empty states, border hygiene, accent borders, background decoration, and upgraded controls.
- Navigation shells, search, breadcrumbs, Home/landing pages and taglines, UI microcopy, candid information, form ergonomics, inline error recovery, and high-leverage accessibility (`alt`, `<label>` binding, heading structure, keyboard access, skip links, text contrast).
- Protecting user goodwill against deceptive patterns, and DIY usability testing (task design, neutral moderation, debriefs, settling UI debates).

### Out of Scope
Do NOT apply this skill to:
- Application architecture, state management, data fetching, runtime performance, automated testing, or backend logic.
- Pre-project market research (validating whether a product is *useful* or *desirable* via focus groups, surveys, or pricing studies) and marketing copywriting.
- Brand direction, custom illustration (beyond simple low-contrast background shapes and patterns), or decorative motion design.
- Exhaustive legal WCAG compliance audits.

## Execution Protocol

Follow these four phases in order on every request.

### Phase 1 — Diagnose Context
1. Classify the task into one primary mode:
   - **New Screen / Feature:** designing a screen or component from scratch.
   - **Refactor:** cleaning up noisy dashboards, cramped forms, competing buttons, unclear clickability, or awkward responsive layouts.
   - **Audit:** reviewing an existing screen, token set (spacing, type, color, shadows), copy, navigation, or forms.
   - **Usability Test Plan:** planning, moderating, or debriefing a usability test.
2. Identify the target platform (desktop web, responsive mobile web, or native mobile) and the styling system already in use, so fixes are expressed in its terms.
3. Identify the single primary user task on the screen.
4. Rank every visible element as **Primary**, **Secondary**, or **Tertiary**, and list every visible "question mark" (hesitation point) before writing markup or CSS.
5. Flag high-risk surfaces: empty states, destructive actions, user-uploaded images, colored banners with text, numeric table columns, ads/promos near primary actions, and forms.

### Phase 2 — Route and Load References
Load ONLY the reference files the active task needs from the table below.
- **Depth limit = 1:** every file in `references/` is self-contained and never depends on another reference file.
- **Zero speculative loads:** load several files only when the task genuinely spans several domains (e.g., auditing a Home page that contains a search form).

| Reference File | Read Condition (Trigger) |
| :--- | :--- |
| `references/design-process-and-systems.md` | Starting a new feature or screen from scratch, establishing design tokens/scales, choosing product personality (`border-radius` + copy), or preventing upfront over-design. |
| `references/hierarchy-and-affordances.md` | Structuring dashboards, cards, tables, read-only data, or headings; grouping content into zones; removing visual noise; balancing icon/border weight; styling buttons, links, and inputs; destructive flows; hover-only cues; visited links. |
| `references/layout-spacing-and-responsive.md` | Fixing cramped or ambiguous spacing, defining spacing scales, sizing containers (`max-width` vs. fluid grids), fixed sidebars, responsive variants, mobile feature parity and deep links, or print stylesheets. |
| `references/typography-and-readability.md` | Setting type scales, choosing UI fonts, line length, `baseline` alignment, `line-height`, `letter-spacing`, text/number alignment, link emphasis, small low-contrast text, browser text resizing, or making text-heavy pages scannable. |
| `references/color-and-contrast.md` | Building HSL palettes (`100`–`900`), tuning grey temperature, extreme-lightness saturation, or hue, fixing WCAG contrast, styling text on colored surfaces, flipping badge contrast, or encoding meaning with color. |
| `references/depth-media-and-polish.md` | Raised/inset light cues, shadow scales, flat depth, overlapping layers, photos and text over images, screenshots/icons/favicons, user-uploaded images, empty states, border hygiene, accent borders, background decoration, or custom controls. |
| `references/navigation-search-and-home.md` | Global headers, sidebars, footers, menus, tabs, breadcrumbs, page names, lower-level navigation, site search, Home or landing pages, taglines, or stakeholder fights over Home page space. |
| `references/copy-forms-and-accessibility.md` | Button/menu labels, UI copy, onboarding/instructions, hidden prices/fees/contacts, FAQs, form inputs, autocomplete, validation/errors, or basic HTML accessibility. |
| `references/usability-testing.md` | Planning or moderating usability tests, writing test tasks, running debriefs, prioritizing UX bugs, settling team UI arguments, or winning management buy-in. |

### Phase 3 — Execute or Refactor
1. **Structure before decoration:** establish hierarchy, grouping, and generous white space in neutral tones before adding accent color or shadows.
2. **Constrained scales:** draw every spacing, sizing, typography, shadow, and color value from discrete scales; reject arbitrary `1px` tweaks and hex guesswork.
3. **Semantic structure and clear affordances:** use HTML landmarks and headings (`<header>`, `<nav>`, `<main>`, `<h1>`–`<h6>`, `<label>`), explicit `Button` variants, bordered inputs, and one dedicated link color never shared with headings.
4. **Subtract before adding:** remove competing clutter before adding helper text, tooltips, or instruction banners.
5. **Preserve documented exceptions:** never remove `<label>` from interactive form inputs, and never merge table columns that must stay independently sortable.
6. **Verify states:** confirm WCAG contrast, hover/active/focus feedback (never hover-only), inline error states, and empty states before returning output.
7. **Resolve disagreements by context** `[DMMT-C08-01]`**:** reject the "average user" myth and frame recommendations as *"Does this control with this wording work on this page?"* rather than abstract preference; if doubt remains, build a rough version and run a quick DIY usability test instead of debating further (`TEST-01`).

### Phase 4 — Run the Self-Audit Gate
Evaluate every applicable check in the Self-Audit Gate below. If any applicable check returns `No`, fix the deliverable before responding. Do not bypass failed checks with narrative disclaimers.

## Output Standards by Task Mode

- **New screen:** start with the core feature markup, constrained spacing/type/color tokens, clear primary/secondary/tertiary hierarchy, and an empty state if user-generated content applies.
- **Refactor:** list each detected anti-pattern briefly with its rule ID, apply concrete style and markup changes in the project's own styling system, and verify zero regression on form accessibility or sortable table columns.
- **Audit:** order findings strictly by severity (highest user blockage first). Format each as `Symptom → Violated Rule [ID] → Concrete Fix`, with the exact CSS property, token, or semantic HTML change when code is provided. Then state whether removing clutter resolves the issue before adding copy or controls, and confirm the gate status.
- **Usability test plan:** deliver tasks, a neutral moderation script, and a debrief template following `references/usability-testing.md`.

## Hard Numeric Floors and Limits

| Property | Hard Constraint | Rule |
| :--- | :--- | :--- |
| UI text font weights | 2 weights (`400/500` and `600/700`); never `< 400` in UI text (lighter weights only on large headings) | `HIER-05` `[RUI-C02-02]` |
| UI text colors | 2–3 tones (primary dark, secondary grey, tertiary light grey) | `HIER-05` `[RUI-C02-02]` |
| Primary actions | Most pages have 1 true primary action (solid, high contrast); a couple of secondary, a few tertiary | `HIER-11` `[RUI-C02-07]` |
| Spacing/sizing scale | Adjacent values at least `~25%` apart | `LAY-02` `[RUI-C03-02]` |
| Type scale units | `px` or `rem` only, never `em` for scale tokens; prefer `rem` so text responds to browser Text Size | `TYPE-01`, `TYPE-03` `[RUI-C04-01, DMMT-C12-01]` |
| UI font directory filter | 5+ weights (`10+` styles including italics) | `TYPE-02` `[RUI-C04-07]` |
| Line length | `45`–`75` characters per line (≈ `20`–`35em`) | `TYPE-11` `[RUI-C04-09]` |
| Centered copy length | Maximum `2`–`3` lines | `TYPE-06` `[RUI-C04-05]` |
| WCAG contrast ratios | `>= 4.5:1` normal (`< ~18px`), `>= 3:1` large | `COLOR-06` `[RUI-C05-03]` |
| Color palette depth | `8`–`10` greys (no pure black); `5`–`10` shades per hue (`100`–`900`) | `COLOR-02` `[RUI-C05-04, RUI-C05-06]` |
| Hue rotation | At most `20`–`30°` when shifting brightness via hue; gradients between hues `<= ~30°` apart | `COLOR-04`, `DEPTH-08` `[RUI-C05-07, RUI-C08-05]` |
| Elevation shadow system | `~5` fixed z-axis levels | `DEPTH-02` `[RUI-C06-02]` |
| Clicks per choice | Rule of thumb: 3 mindless, unambiguous clicks equal 1 click that requires thought | `[DMMT-C04-01]` |
| UI copy | Cut at least 50% of the words, then try cutting half of the rest | `COPY-02` `[DMMT-C05-02]` |
| Top utility links | 4–5 high-frequency links | `NAV-03` `[DMMT-C06-02]` |
| Tagline length | About 6–8 words | `NAV-09` `[DMMT-C07-04]` |
| DIY testing cadence | 3 users one morning a month, or 2 users every two weeks (Agile) | `TEST-03` `[DMMT-C09-01]` |

## Quick Symptom Triage

Map visible defects straight to the governing rule:

| Observed Symptom | Root Cause | Rule |
| :--- | :--- | :--- |
| Stuck debating navbar vs. sidebar before building | Designing the app shell instead of a core feature | `PROC-01` |
| Screen looks noisy despite decent fonts and colors | Equal visual weight everywhere; no deliberate de-emphasis | `HIER-04`, `HIER-06` |
| Users can't tell which region is navigation, content, or promo | No visually distinct functional zones | `HIER-03` |
| Solid icons or thin `1px` borders feel harsh or faint | Pixel surface area and contrast are out of balance | `HIER-10` |
| Red, blue, and green buttons competing on cards | Action semantics overriding action hierarchy | `HIER-11` |
| Users don't notice what's clickable or editable | Flat buttons, borderless inputs, or link color reused on headings | `HIER-12`, `HIER-13` |
| Actions disappear on phones | Hover-only reveals and menus | `HIER-13` |
| Unclear which label belongs to which input or group | Outer group spacing equals inner group spacing | `LAY-03` |
| Login or cart card stretched awkwardly on desktop | Forced full-width layout or rigid fluid grid columns | `LAY-04`, `LAY-05` |
| Mobile users land on Home from shared links | Deep links redirected to the mobile front door | `LAY-07` |
| Computed font sizes drift off scale when nested | Type scale tokens in `em` instead of `rem`/`px` | `TYPE-01` |
| Paragraphs span the full width of a wide screen | Line length ignored (beyond ~75 characters) | `TYPE-11` |
| Wide text is hard to track or headlines feel loose | Fixed global `line-height` ignoring width and font size | `TYPE-05` |
| Wall of text nobody reads | Long paragraphs, sparse headings, inline enumerations | `TYPE-08`, `TYPE-09` |
| Badges/alerts dominate the page to pass `4.5:1` | White text on dark fills instead of flipped contrast | `COLOR-06` |
| Pale/dark shades look dull or grey clashes on color | Constant HSL saturation or neutral grey over color | `COLOR-04`, `COLOR-05` |
| Colorblind users can't tell good from bad metrics | Meaning carried by red/green alone | `COLOR-07` |
| Headline unreadable over a hero photo | Image dynamics not reduced (no overlay, contrast cut, colorize, or glow) | `DEPTH-04` |
| User photos vanish into cards or clash with borders | Missing `inset box-shadow` or translucent inner border | `DEPTH-04` |
| Page feels cluttered with lines or empty on first use | Redundant borders on distinct fills; neglected empty state | `DEPTH-05`, `DEPTH-06` |
| Users get lost on deep pages | Missing persistent navigation, "you are here", or page name; lower levels never designed | `NAV-01`, `NAV-07`, `NAV-12` |
| Page title doesn't match the link users clicked | Link wording and `<h1>` diverge | `NAV-05` |
| Search box cluttered with scope dropdowns or radios | Filtering before results instead of after | `NAV-08` |
| Home page crowded with competing promos | Stakeholders overgrazing shared Home space | `NAV-11` |
| Users misread labels | Clever, branded, or internal names instead of obvious ones | `COPY-01` |
| Welcome paragraphs and instructions nobody reads | Happy talk and avoidable instructions | `COPY-03` |
| Users can't find prices, fees, or a support number | Information users want is hidden | `COPY-05` |
| Users lose form context or fail validation repeatedly | Placeholder-only labels, strict formats, errors only on submit | `FORM-01`, `FORM-02`, `FORM-04` |
| Team stuck on "users like X" debates | Arguing preferences instead of testing in context | `TEST-01` |

## Universal Golden Rules

Apply these rules across every task, even when only one reference file is loaded.

1. **Eliminate Question Marks (Ultimate Tie-Breaker)** `[DMMT-C01-01, DMMT-C01-02, DMMT-C01-06]`
   - **IF** a trade-off conflicts with secondary guidelines (strict click counts, rigid consistency, aesthetic minimalism) → **THEN** choose the option that produces zero user hesitation. When novelty or complexity prevents a screen from being *self-evident*, make it at least *self-explanatory* (understood with minimal effort through size, layout, clear labels, and minimal targeted copy).
   - **IF** inspecting any screen → **THEN** verify it answers immediately: Where am I? Where should I begin? Where did they put what I need? What is most important here? Why did they call it that? Is this an ad or part of the product?
   - **Anti-pattern:** Dismissing half-second hesitations, or shipping screens that need close study to find the starting point.
   - **When NOT to apply:** Games and puzzles where mental challenge is the point.

2. **Design for Scanning, Satisficing, and Muddling Through** `[DMMT-C02-01, DMMT-C02-02]`
   - **IF** placing actions, links, or categories → **THEN** assume users scan like passing a billboard, click the first reasonable match, and never learn the system's internal model. This applies to experts and engineers too.
   - **Anti-pattern:** A tempting generic link placed above the real target, or omitting clear labels because "our users are technical."

3. **Feature Before Shell** `[RUI-C01-01, RUI-C01-03, RUI-C01-06, RUI-C01-08]`
   - **IF** starting a new screen or application → **THEN** design one concrete feature in grayscale, defer `nice-to-have` extras, and iterate in working code before designing the navigation shell.
   - **Anti-pattern:** Designing empty shells or 20 speculative static screens before building a working feature.

4. **Constrained Systems Over Arbitrary Values** `[RUI-C01-04, RUI-C01-05, RUI-C03-02, RUI-C05-01]`
   - **IF** choosing spacing, sizing, typography, shadow, or color values → **THEN** pick from pre-defined non-linear scales or HSL palettes by elimination instead of hand-tweaking pixels or hex codes.
   - **Anti-pattern:** Arbitrary gaps (`13px`, `21px`, `26px`) or near-identical hex values (`#3381B8` vs. `#2F7DB3`).

5. **Clarity Trumps Consistency and Novelty** `[DMMT-C03-01, DMMT-C03-07]`
   - **IF** a web or platform convention exists (native scrollbars, standard buttons, inputs, tabs, breadcrumbs, logo top-left) → **THEN** adopt it by default. Break internal consistency only for a **significant** clarity gain, and ship a novel pattern only if it is instantly self-evident or worth a small learning curve.
   - **Anti-pattern:** Blocking clearer designs with "it wouldn't be consistent", or rebuilding native controls purely for aesthetics.

6. **Weight and Color Before Size** `[RUI-C02-01, RUI-C02-02, RUI-C02-03]`
   - **IF** establishing text hierarchy → **THEN** use 2 weights (`400/500` and `600/700`, never `< 400` in UI text except large headings) and 2–3 text tones, and emphasize primary items by de-emphasizing competing neighbors.
   - **Anti-pattern:** Relying solely on extreme size jumps, or stacking borders/bold/color onto active items while neighbors stay dark.

7. **One Primary Action, Unmistakable Affordances** `[RUI-C02-07, RUI-C02-08, DMMT-C01-04, DMMT-C03-08, DMMT-C10-02]`
   - **IF** displaying multiple actions → **THEN** design by hierarchy, not semantics: one true primary action (most pages have only one) in a solid high-contrast style, secondary actions clear but not prominent, tertiary actions link-styled, and big red destructive styling only in the confirmation step.
   - **IF** rendering anything interactive → **THEN** make it distinguishable from static text without hover: filled or bordered buttons, bordered inputs, and one dedicated link color.
   - **Anti-pattern:** Solid red, blue, and green buttons competing side by side, or flat buttons identical to section headers.

8. **Mindless Choices Beat Rigid Click Limits** `[DMMT-C04-01]`
   - **IF** choosing between one overloaded screen and a clean multi-step split → **THEN** judge how hard each click is, not how many there are: as a rule of thumb, 3 mindless, unambiguous clicks equal 1 click that requires thought. Clear links keep a strong "scent of information". When a choice needs help, make guidance brief, timely (at the decision point), and unavoidable.
   - **Anti-pattern:** Cramming confusing paths and fields into one screen to satisfy a "max N clicks" rule.
   - **When NOT to apply:** Minimize clicks aggressively for paths users repeat daily or when page transitions are slow.

9. **Subtract Before Adding** `[DMMT-C03-03, DMMT-C05-02, RUI-C08-01]`
   - **IF** reviewing any page, component, or copy → **THEN** treat every element as noise until proven useful, strip borders between already-contrasted fills, and cut at least 50% of the words. When users misunderstand a screen, remove competing clutter before adding explanations.
   - **Anti-pattern:** Piling tooltips, welcome paragraphs, helper banners, and redundant borders onto a noisy screen.

10. **Generous Space and Content-Driven Widths** `[RUI-C03-01, RUI-C03-03, RUI-C03-04, RUI-C03-08]`
    - **IF** structuring layouts → **THEN** start with excess white space and trim deliberately, keep outer group spacing larger than inner spacing, and size blocks via `max-width` and fixed sidebars.
    - **Anti-pattern:** Cramped defaults, ambiguous equal spacing, or narrow cards stretched to full screen width.

11. **Legible Type Geometry** `[RUI-C04-01, RUI-C04-02, RUI-C04-03, RUI-C04-05, RUI-C04-09, DMMT-C12-01, DMMT-C13-01]`
    - **IF** styling typography → **THEN** define scales in `rem` (or `px`; never `em` for scale tokens), never pair small sizes with low contrast, keep prose at `45`–`75` characters per line, align mixed inline sizes on `baseline`, open `line-height` for wide/small text and tighten headlines toward `1`, and right-align numeric table columns.
    - **Anti-pattern:** Nested `em` drift, light grey micro-copy, full-width paragraphs, vertically centered mixed sizes, or left-aligned table numbers.

12. **Accessible, Harmonious HSL Color** `[RUI-C02-09, RUI-C05-03, RUI-C05-05, RUI-C05-06, RUI-C05-08]`
    - **IF** applying color → **THEN** use HSL with 8–10 greys (no pure black) and 5–10 shades per hue (`100`–`900`), raise saturation away from `50%` lightness, avoid neutral grey text on colored surfaces, pass WCAG (`4.5:1` / `3:1`)—flipping to dark text on a light tint when dark badges dominate—and never use color as the only carrier of meaning.
    - **Anti-pattern:** Neutral grey text on colored banners, dark saturated badges overpowering primary CTAs, or red/green as the only signal of a trend.

13. **Intentional Depth and Designed Empty States** `[RUI-C06-01, RUI-C06-02, RUI-C06-05, RUI-C08-02]`
    - **IF** separating or elevating elements → **THEN** simulate light from above with a ~5-level shadow scale (or flat lightness/zero-blur cues). **IF** a feature relies on user-generated content → **THEN** design its empty state with a visual, a clear creation CTA, and hidden inactive controls.
    - **Anti-pattern:** Random one-off shadows, or empty tables exposing useless tabs and filters.

14. **Resist Deceptive Patterns and Preserve Goodwill** `[DMMT-C01-02, DMMT-C11-04, DMMT-C13-02]`
    - **IF** placing ads, promotions, upsells, or opt-ins near primary flows → **THEN** separate them visually from product controls, never disguise sponsored links as site UI, never bury the real task action, never pre-check hidden opt-ins, never hide information users want (prices, fees, support contacts), and never request data the task doesn't need.
    - **Anti-pattern:** A fake "Start Download" ad more prominent than the real download button, or a barely visible pre-checked newsletter box.
    - **Note:** Users start with a limited, situational reservoir of goodwill; each problem drains it and a single bad moment (e.g., a huge registration form) can empty it.

## Core Trade-Offs Reference

| Tension | Default Choice | When to Switch |
| :--- | :--- | :--- |
| Consistency vs. clarity | Follow established system conventions | A slight local deviation creates a **significant** clarity gain |
| Convention vs. novelty | Reuse recognized web/OS patterns | The novel pattern is instantly self-evident OR adds major value |
| More easy clicks vs. fewer clicks | 3 mindless clicks ≈ 1 hard click; favor mindless steps | The path is repeated constantly OR page loads are slow |
| Read-only labels `[RUI-C02-04]` | Omit obvious labels or merge (`12 left in stock`) | Keep labels on interactive forms, KPI dashboards (secondary), and technical spec lists (darker label) |
| Border reduction `[RUI-C02-06, RUI-C08-01]` | Replace borders with a `box-shadow`, different background colors, or extra spacing | A soft border that must stay but looks too faint gets wider (e.g., `2px`), not darker |
| Accent borders `[RUI-C08-03]` | No decorative borders by default | A bland functional UI can gain flair from colored accent borders (card top, active nav, alert side, under a headline) |
| Section title size vs. page name `[RUI-C02-05, DMMT-C06-05]` | Section titles that act as labels stay small | The page name must stay prominent enough to spot at a glance |
| High-contrast badges `[RUI-C05-03]` | Dark colored text on light colored background | White text on dark fill only when the element is the deliberate primary focal point |
| Merged table columns `[RUI-C08-04]` | Combine closely related columns for rich hierarchy | Keep columns separate when the secondary column must stay independently sortable |
| Exact link→title match vs. space | Match the clicked wording verbatim in `<h1>` | Tight space requires a shorter label with obvious equivalence |
| Search simplicity vs. ambiguity | No pre-search scope or attribute options by default | Ambiguous scope → state it in a static label (`Search THIS SITE`); offer scoping on the results page |
| Ideal test persona vs. cadence | Keep a monthly/biweekly cadence via loose recruiting | The site requires specific domain knowledge → recruit some (not all) participants who have it |
| Deliberately annoying tactics (e.g., pop-ups) `[DMMT-C11-04]` | Avoid them; they drain goodwill | Only as an informed business decision, never by accident and never deceptive |

## Self-Audit Gate

Validate every applicable check before delivering output (`Yes` required on all applicable checks):

1. **Glance clarity:** Can a first-time user tell what the screen is and where to begin at a glance, with every required click an unambiguous choice (respecting exceptions for high-frequency repeat paths)? (`Yes`/`No`)
2. **Scope discipline:** Did the solution start from concrete feature requirements without speculative shell/edge-case bloat or unbuilt `nice-to-have` clutter? (`Yes`/`No`)
3. **System adherence:** Are all spacing, sizing, typography (`rem`/`px` only), shadow, and HSL color values drawn from discrete scales with zero arbitrary `1px` tweaks? (`Yes`/`No`)
4. **Hierarchy and noise:** Does the eye spot primary content via `400/500` vs. `600/700` weights, 2–3 text tones, and de-emphasized competitors; do prominence, grouping, and nesting reflect what belongs to what; and was non-essential noise removed? (`Yes`/`No`)
5. **Actions and affordances:** Does each page have one clear primary action with secondary and tertiary actions visibly downgraded, are non-primary destructive actions downgraded until a confirmation step, and is every interactive element distinguishable from static text without hover? (`Yes`/`No`)
6. **Layout and grouping:** Do unbordered groups have strictly more space outside than inside, and do containers respect content-driven `max-width` and fixed sidebar widths? (`Yes`/`No`)
7. **Typography craft:** Does prose stay within `45`–`75` characters per line, do mixed inline sizes align on `baseline`, do headlines tighten `line-height` while wide/small blocks open up, do numeric columns right-align, does all-caps text widen `letter-spacing`, and is there zero small low-contrast text? (`Yes`/`No`)
8. **Color and contrast:** Do all text pairs pass WCAG (`4.5:1` normal / `3:1` large), avoid pure black, avoid neutral grey on colored backgrounds, flip contrast where dark badges would dominate, and pair every color-coded meaning with a non-color cue? (`Yes`/`No`)
9. **Surfaces and polish:** Do shadows follow light-from-above on a ~5-level scale, is text over photos consistently readable, do user-uploaded images sit in fixed containers with an `inset box-shadow` or translucent inner border, were redundant borders removed, and do user-generated-content features have a designed empty state? (`Yes`/`No`)
10. **Ruthless copy:** Were happy talk, redundant instructions, internal jargon, and ~50% of needless words eliminated, while information users want (prices, fees, contacts) stays upfront? (`Yes`/`No`)
11. **Orientation and scent:** Do persistent navigation, "You are here" indicators, page names, and search labels keep the user oriented, and does each page name match the wording clicked to reach it? (`Yes`/`No`)
12. **Forgiving interaction and accessibility:** Are inputs tolerant/assisted with inline error recovery, and are semantic headings, `<label>` bindings, keyboard access, and `alt` attributes properly applied? (`Yes`/`No`)
13. **Goodwill and honesty:** Are ads, promos, and secondary offers clearly separated from real task controls with zero deceptive mimicry? (`Yes`/`No`)
14. **Reference coverage:** Were all relevant `references/*.md` files consulted per the routing table, without loading unrelated ones? (`Yes`/`No`)

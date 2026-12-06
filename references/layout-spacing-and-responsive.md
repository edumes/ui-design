# Layout, Spacing, and Responsive

Read this reference when laying out new screens, defining spacing tokens, fixing cramped or ambiguous element grouping, sizing containers and sidebars, adapting layouts and features across desktop and mobile viewports, or adding print stylesheets.

## Spacing

### LAY-01: Start with Too Much White Space and Trim Deliberately `[RUI-C03-01, RUI-C03-07]`

- **Trigger:** Laying out any new screen, dashboard, form, card, or table, or cleaning up a congested interface.
- **Rule (IF → THEN):**
  - **IF** starting a new layout → **THEN** give elements noticeably more white space than the bare minimum, then trim space **only** where tightening clearly improves density, grouping, or scannability.
  - **IF** a layout feels crowded → **THEN** do not force content into artificially squeezed boxes; treat space removal as a deliberate exception rather than the starting default.
  - **IF** a dashboard genuinely needs a lot of information visible at once → **THEN** a compact, busier layout is acceptable, but make density a deliberate decision rather than the default.
- **Anti-pattern:** Packing headings, stat cards, and table rows tightly together by default and adding just enough margin or padding afterward to stop the UI from looking actively bad.
- **Contrast (Bad → Good):**
  - *Bad:* Cramped card/table layout with tight edges and touching rows.
  - *Good:* Generous `24px` outer container padding and `12px`/`24px` internal rhythm trimmed only where scanning genuinely improves.
- **Audit check:** Did the layout start with generous white space and tighten only where intentional density adds clarity? (`Yes`/`No`)

### LAY-02: Establish a Non-Linear Spacing and Sizing Scale `[RUI-C03-02]`

- **Trigger:** Assigning `margin`, `padding`, `gap`, `width`, or `height` across components or tokens.
- **Rule (IF → THEN):**
  - **IF** defining a spacing/sizing scale → **THEN** use a **non-linear discrete scale** built from factors and multiples of a sensible base (such as `16px`, the default browser font size): tightly spaced steps at small values and progressively wider jumps at larger values (e.g., `4, 8, 12, 16, 24, 32, 48, 64, 96, 128, 192, 256, 384, 512, 640, 768`).
  - **IF** checking the scale → **THEN** make sure no two adjacent values are closer than about **25%**; at the small end a few pixels matter (`12px` → `16px` is `+33%`), at the large end they are imperceptible (`500px` → `520px` is `+4%`).
  - **IF** a spacing step feels slightly too tight → **THEN** move directly to the next step in the scale rather than inventing an intermediate value.
- **Anti-pattern:** Mixing arbitrary pixel values inside one component (`26px`, `24px`, `12px`, `15px`, `21px`, `25px`, `13px`, `22px`), or relying on a naive linear rule like "multiples of `4px`", which still leaves you choosing between `120px` and `125px`.
- **Contrast (Bad → Good):**
  - *Bad:* Card combining `13px`, `21px`, `22px`, and `26px` gaps.
  - *Good:* Consistent `24px` outer padding and `12px` internal stack gaps drawn strictly from the discrete scale.
- **Audit check:** Are all `margin`, `padding`, `gap`, and dimension values taken strictly from a non-linear discrete scale with zero ad-hoc pixel tweaks? (`Yes`/`No`)

### LAY-03: Avoid Ambiguous Spacing in Unbordered Groups `[RUI-C03-08]`

- **Trigger:** Grouping related elements without explicit borders or background fills (stacked form fields, heading + paragraph sections, list rows, inline metadata clusters).
- **Rule (IF → THEN):**
  - **IF** elements form a logical group without a surrounding border or background color → **THEN** ensure the spacing **outside** the group is strictly larger than the spacing **inside** the group.
  - **IF** a label pairs with an input or a heading pairs with a paragraph → **THEN** pull the paired elements closer together than the gap separating them from adjacent groups (give article section headings more space above than below).
  - **IF** styling bulleted lists or horizontally laid-out components → **THEN** apply the same test: space between bullets must exceed the line-height inside one bullet, and horizontal groups need more space around them than within them.
- **Anti-pattern:** Applying identical spacing (`16px`) between a field label and its input as between that input and the next field's label, equal top/bottom margins around section headings, or bullet gaps equal to the line-height of a single bullet.
- **Contrast (Bad → Good):**
  - *Bad:* Stacked form fields with uniform `16px` vertical gaps everywhere (visually ambiguous ownership).
  - *Good:* `4px`–`8px` gap between label and input paired with `24px` gap between distinct fields.
- **Audit check:** For every unbordered group, is outer separation visibly larger than inner item spacing? (`Yes`/`No`)

## Widths and Containers

### LAY-04: Size Each Section by Its Content and Shrink the Initial Canvas `[RUI-C03-03]`

- **Trigger:** Designing focused screens (login, shopping cart, single-column settings, simple forms) on wide desktop monitors.
- **Rule (IF → THEN):**
  - **IF** laying out a focused block on desktop → **THEN** give it only the width its content requires—do **NOT** stretch it full-width merely because the navbar or page header is full-width.
  - **IF** designing a compact UI on a large desktop canvas feels awkward or encourages artificial filler → **THEN** shrink the canvas (start responsive web design around a `~400px` mobile canvas), then bring it to larger screens and adjust only what felt like a compromise.
  - **IF** a narrow element (e.g., a form) feels unbalanced inside a wide UI → **THEN** split supporting content into a separate column instead of widening the element past its optimal width.
  - **IF** content genuinely needs a lot of space → **THEN** use it; don't cram it into a small area either.
- **Anti-pattern:** Stretching a login form or shopping cart across a `1440px` desktop viewport just to align its edges with a full-width top navigation bar.
- **Contrast (Bad → Good):**
  - *Bad:* Full-width stretched login inputs spanning the entire desktop viewport.
  - *Good:* Full-width navbar paired with a narrow, centered `Welcome Back!` card surrounded by clean open space.
- **Audit check:** Does every block use only the width its content needs, without artificial full-width stretching? (`Yes`/`No`)

### LAY-05: Use `max-width` and Fixed Sidebars Instead of Rigid Fluid Grids `[RUI-C03-04, RUI-C03-06]`

- **Trigger:** Defining responsive container widths, sidebar + workspace layouts, or widths of internal sub-elements.
- **Rule (IF → THEN):**
  - **IF** a component has an optimal width (e.g., a `500px` login card) → **THEN** assign `max-width: 500px` and let it shrink **only** when the viewport becomes narrower than `500px`—do not bind it to fluid column fractions (like `6/12` on large screens vs. `8/12` on medium screens) that make the card paradoxically wider on medium screens than large screens.
  - **IF** building a sidebar + main content layout → **THEN** give the sidebar a **fixed width** optimized for its contents and let the main content area flex into the remaining space (using its own internal grid for children).
  - **IF** sizing sub-elements inside a component → **THEN** avoid percentage widths unless you explicitly want them to scale proportionally with the parent.
- **Anti-pattern:** Giving a sidebar `3/12` columns (`25%`) so it wastes space on ultra-wide monitors and wraps/truncates text on narrower screens, or shrinking a `500px` card before viewport space actually runs out.
- **Audit check:** Do components keep their ideal width via `max-width` until viewport space runs out, and do sidebars use fixed widths with a flexible main area? (`Yes`/`No`)

## Responsive, Mobile, and Print

### LAY-06: Scale Viewports and Component Variants Non-Proportionally `[RUI-C03-05]`

- **Trigger:** Adapting typography/layouts from desktop down to mobile, or designing `sm`/`md`/`lg` variants of a component (such as buttons).
- **Rule (IF → THEN):**
  - **IF** scaling from desktop to smaller viewports → **THEN** shrink large elements (e.g., `45px` headlines) **faster** than already-small elements (e.g., `18px` body text) instead of locking rigid ratios like `2.5em`, reducing extreme disparity on mobile.
  - **IF** creating size variants of one component (`sm`, `md`, `lg`) → **THEN** tune `font-size`, horizontal padding, and vertical padding independently per variant instead of multiplying every property by a uniform zoom percentage.
- **Anti-pattern:** Applying a uniform `-25%` scale across mobile viewports, or scaling button font size and horizontal/vertical padding proportionally like zooming an image.
- **Audit check:** Do large elements shrink faster than small elements on compact screens, and do component variants tune font size and paddings independently? (`Yes`/`No`)

### LAY-07: Prioritize Mobile Tasks Without Crippling Full Capability or Deep Links `[DMMT-C10-02]`
- **IF** adapting a full web application to small viewports **→ THEN** never sacrifice usability to manage screen real estate:
  1. Do not permanently strip capabilities assuming mobile users only act "on the go"—place urgent/frequent tasks close at hand and keep secondary capabilities reachable in a few obvious taps.
  2. Never redirect mobile deep links (from email or social shares) to the mobile Home page; route directly to the target content.
  3. Keep responsive bundles and images appropriately sized for unreliable cellular networks (avoid shipping desktop-scale payloads to mobile screens).
  4. Always offer a link to the full site, especially if the mobile version omits features (the convention is a `Mobile Site / Full Site` toggle at the bottom of every page).
  5. Never block pinch-zoom; a site that has not been adapted for mobile must at least let users zoom in on its text.
- **Note:** Mobile structures can be deeper than desktop ones; extra taps are fine as long as users stay confident that what they want is further down that path.
- **Anti-pattern:** Dead-end mobile subsets, deep links dumping users at the mobile front door, or oversized responsive assets stalling over cellular connections.

### LAY-08: Build Mobile Learnability and Memorability Into the UI—Not Tutorials `[DMMT-C10-02]`
- **IF** designing gesture-driven or minimalist mobile interfaces **→ THEN** make core actions visibly discoverable and easy to learn on first use—because if an app is easy to learn the first time, it is easy to relearn the second time (memorability). Never rely on upfront onboarding tours or hidden gestures to compensate for invisible controls, and never pursue "delight" at the expense of basic usability.
- **Anti-pattern:** Requiring a 10-screen gesture tutorial for basic CRUD actions that users forget by their second session, leading to app abandonment.

### LAY-09: Provide Clean Printer-Friendly Stylesheets `[DMMT-C11-01]`
- **IF** building articles, reports, receipts, invoices, or multi-section reference pages **→ THEN** add `@media print` rules that strip ads, banners, and navigation chrome while **preserving** all editorial illustrations, photos, charts, and figures.
- **Anti-pattern:** Printing banner ads onto paper or stripping informative images/diagrams out of print views.

## Quick-Reference: CSS Layout Patterns

```css
/* Content-driven narrow card: shrinks only when viewport < 500px */
.auth-card {
  width: 100%;
  max-width: 500px;
  margin-inline: auto;
  padding: 24px;
}

/* Fixed sidebar + flexible main area with internal grid */
.app-shell { display: flex; }
.sidebar   { width: 240px; flex-shrink: 0; }
.workspace { flex: 1; min-width: 0; }

/* Unambiguous form group spacing (inner < outer) */
.field-group { display: flex; flex-direction: column; gap: 8px; }
.form-stack  { display: flex; flex-direction: column; gap: 24px; }
```

## Quick-Reference: Layout Strategy Selector

| Layout Problem | Recommended Strategy | Avoid |
| :--- | :--- | :--- |
| Narrow card on desktop | `max-width: 500px` centered | `6/12` (`50%`) → `8/12` (`66%`) fluid column jumps |
| App sidebar + workspace | Fixed sidebar width + `flex: 1` main workspace | `25%` / `75%` fluid grid columns |
| Unbordered form groups | Tight inner gap (`4px`–`8px`) + wider outer gap (`24px`) | Identical `16px` spacing everywhere |
| Component size variants | Independent `font-size`, `padding-x`, `padding-y` per size | Uniform percentage zoom multiplier |
| Narrow element in a wide UI (`LAY-04`) | Split supporting content into a second column | Stretching the element past its optimal width |
| Clean print output (`LAY-09`) | `@media print` hiding `<header>`, `<nav>`, `<aside>`, and ad slots | Hiding `<figure>` or charts |

## Domain Audit Checklist
- [ ] Layout begins with generous white space and tightens only where clearly justified.
- [ ] Every margin, padding, gap, and dimension comes from a non-linear discrete scale whose adjacent values are at least `~25%` apart.
- [ ] Outer spacing around unbordered groups is visibly larger than inner spacing.
- [ ] Focused views use content-driven `max-width` and fixed sidebars instead of forced full-width or percentage grids.
- [ ] Mobile breakpoints and component size variants scale non-proportionally.
- [ ] Mobile deep links land on target content, zoom is allowed, a full-site link exists, assets fit cellular speeds, and core controls do not depend on tutorials.
- [ ] Print views strip ads and navigation chrome while keeping figures and charts.

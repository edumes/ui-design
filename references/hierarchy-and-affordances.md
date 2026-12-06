# Hierarchy and Affordances

Read this reference when structuring dashboards, cards, tables, navigation bars, read-only data displays, or headings (`h1`–`h6`); when grouping content into zones or removing visual noise; when balancing icon/border weight; or when styling buttons, links, inputs, and destructive action flows so clickability is unmistakable.

## Conventions and Structure

### HIER-01: Default to Platform Conventions Over Novelty `[DMMT-C03-01, DMMT-C03-07]`
- **IF** designing standard UI controls or page placement (logo top-left in LTR layouts, nav top/left, native inputs, tabs, scrollbars) **→ THEN** reuse established web/OS conventions (standard buttons, text inputs, tabs, selects, native scrollbars) so users recognize them at a glance. Innovate when you know you have a better idea; otherwise use the convention.
- **IF** strict internal consistency hurts comprehension **→ THEN** introduce a slight inconsistency whenever it delivers a **significant** clarity gain (*clarity trumps consistency*).
- **Anti-pattern:** Reinventing basic controls for visual originality or defending confusing layouts with "it keeps the design system consistent."
- **When NOT to apply:** Introduce a novel pattern only if it is either (a) instantly self-evident with zero learning curve, or (b) adds enough practical value to outweigh a small learning curve.

### HIER-02: Encode Structure via Prominence, Grouping, and Nesting `[DMMT-C03-02]`
- **IF** laying out a screen with multiple content levels **→ THEN** express relationships visually before users read a word:
  1. **Prominence:** Make higher-priority elements larger, bolder, higher-contrast, surrounded by more whitespace, or closer to the top.
  2. **Grouping:** Place logically related items in shared containers, consistent styles, or under a shared heading.
  3. **Nesting:** Constrain every heading and container border strictly to the elements it governs (e.g., keep a section title aligned inside the content column, never spanning above the global sidebar).
- **Anti-pattern:** A full-width subsection header stretching across both the main sidebar navigation and the content panel, falsely implying global sections belong to that subsection.
- **Contrast:** `Bad: <header>Computer Books</header> spanning above sidebar [Books, Music, Movies] and main list → Good: Sidebar sits independently; Computer Books header spans only the right-hand book cards.`

### HIER-03: Partition Screens Into Clearly Defined Functional Zones `[DMMT-C03-06]`
- **IF** composing a dense dashboard, catalog, or editorial page **→ THEN** divide the viewport into visually distinct regions (using a layout grid, surface contrast, cards, or separators) so users instantly decide which zones to focus on and which to safely ignore. Users decide this in their first glances and rarely look at the other parts again; banner blindness is the extreme case.
- **IF** auditing zone clarity **→ THEN** run the *$25,000 Pyramid* check: point to each screen region and verify a user can label its role immediately ("Navigation", "What I can do here", "Main content", "Promotions").
- **Anti-pattern:** Blending navigation, editorial content, secondary widgets, and ads into one uniform grid where users must read text to separate functional zones.

## Visual Hierarchy and Emphasis

### HIER-04: Establish Deliberate Visual Hierarchy Before Styling `[RUI-C02-01]`

- **Trigger:** Designing information-dense screens (dashboards, financial tables, overview panels) or refactoring a cluttered UI.
- **Rule (IF → THEN):**
  - **IF** a screen looks noisy or flat despite reasonable fonts and colors → **THEN** rank every element as **Primary**, **Secondary**, or **Tertiary** relative to the user's task, amplify primary elements (headline metrics, active state, primary identifiers), and actively recede secondary/tertiary elements (inactive nav links, table headers, row metadata, repetitive row buttons) before touching palette or layout.
- **Anti-pattern:** Equal dark weight on active and inactive nav items, flat KPI blocks matching label sizes, loud column headers, and solid red/blue `Buy`/`Sell` buttons repeating on every table row.
- **Contrast (Bad → Good):**
  - *Bad:* Portfolio overview with all-dark nav, plain white KPI box, flat tabs, single-line ticker+name, and solid blue/red row buttons.
  - *Good:* Bold active `Dashboard` + grey inactive links, blue KPI banner with large white values + subtle uppercase labels, pill active tab, stacked bold ticker over muted description, and neutral outline row buttons.
- **Audit check:** Without altering palette or grid, can a viewer identify the primary metric/state within 2 seconds while supporting UI recedes? (`Yes`/`No`)

### HIER-05: Control Text Hierarchy with Weight and Color, Not Size Alone `[RUI-C02-02]`

- **Trigger:** Styling titles, prices, descriptions, dates, review counts, and footnotes in cards or lists.
- **Rule (IF → THEN):**
  - **IF** emphasizing primary text → **THEN** increase `font-weight` (`600` or `700`) at a moderate `font-size` instead of inflating size excessively.
  - **IF** softening secondary or tertiary text → **THEN** lighten text color instead of shrinking font size to unreadable extremes.
  - **IF** defining UI text tokens → **THEN** restrict text to **2–3 colors** (dark primary, medium grey secondary, lighter grey tertiary) and **2 font weights** (`400` or `500` normal; `600` or `700` bold/emphasis), avoiding weights below `400` in UI copy.
- **Anti-pattern:** Keeping every text element at weight `400` and dark color while pushing titles to `30px` and shrinking captions to tiny sizes, or using thin (`100`–`300`) weights in small UI copy.
- **When NOT to apply:** Weights below `400` can work on very large display headings, but compromise legibility at standard/small UI sizes.
- **Contrast (Bad → Good):**
  - *Bad:* Title `30px/400`, price `24px/400`, `per person*` and `28 reviews` at `14px/400` all in dark ink.
  - *Good:* Title `24px/700` dark (`hsl(202, 57%, 15%)`), price `18px/700` dark, description + `per person*` `18px/400` grey (`hsl(201, 23%, 34%)`), reviews + footnote `16px/400` light grey (`hsl(203, 15%, 47%)`).
- **Audit check:** Does text hierarchy rely on at most 3 text colors and 2 weights (`400/500` and `600/700`) with zero UI text below weight `400`? (`Yes`/`No`)

### HIER-06: Emphasize by De-Emphasizing Competing Elements `[RUI-C02-03]`

- **Trigger:** An active navigation item or primary content panel fails to stand out even after receiving accent color or highlight styling.
- **Rule (IF → THEN):**
  - **IF** an active nav item still blends in after coloring it → **THEN** shift inactive nav items to a softer grey so they recede into the background instead of piling bold, borders, and underlines onto the active item.
  - **IF** a sidebar competes visually with the primary workspace → **THEN** remove the card container/background fill from the sidebar and let its content sit directly on the page background.
- **Anti-pattern:** Stacking adornments onto an active link while inactive links remain dark black, or placing a `STEP 1 OF 5` sidebar in a white card identical to the primary form card.
- **Contrast (Bad → Good):**
  - *Bad:* Dark `Dashboard / Products / Discounts` fighting purple `Orders`; white boxed stepper fighting white `Your Itinerary` card.
  - *Good:* Medium-grey inactive links letting purple `Orders` pop immediately; bare stepper directly on page background yielding focus to `Your Itinerary`.
- **Audit check:** Were competing neighbors softened (muted text color or removed container fill) instead of over-decorating the target? (`Yes`/`No`)

### HIER-07: Eliminate Visual Noise ("Guilty Until Proven Innocent") `[DMMT-C03-03]`
- **IF** reviewing any completed screen or component **→ THEN** assume every border, badge, icon, divider, promotional box, and decorative cue is visual noise until it proves an active contribution to the user's task; delete anything that fails the test.
- **IF** diagnosing a noisy page **→ THEN** name which of the three kinds of noise is present:
  1. **Shouting:** everything clamors for attention (exclamation points, many typefaces, bright colors, auto-playing slideshows, pop-ups) because nobody decided what is most important.
  2. **Disorganization:** elements strewn around without a grid to align them.
  3. **Clutter:** simply too much stuff, giving a low signal-to-noise ratio.
- **Anti-pattern:** Keeping low-value widgets, redundant borders, or competing callouts on screen "just in case" someone needs them.

### HIER-08: Treat Read-Only Data Labels as a Last Resort `[RUI-C02-04]`

- **Trigger:** Presenting read-only database records in profile cards, product/real-estate listings, KPI dashboards, or technical spec sheets.
- **Rule (IF → THEN):** Apply this priority order before rendering `Label: Value` pairs:
  1. **Omit the label** when data format (`janedoe@example.com`, `(555) 765-4321`, `$19.99`) or context (`Customer Support` directly beneath a name) already makes meaning obvious.
  2. **Combine label and value** into one styled unit so the value stands out (`In stock: 12` → `**12** left in stock`; `Bedrooms: 3` → `[icon] **3** Bedrooms`).
  3. **Keep labels secondary** when multiple similar numbers require scannability (e.g., dashboards): emphasize the metric and soften the label.
  4. **Slightly darken labels in technical spec lists** (`Height`, `Width`, `Depth`) where users scan by attribute name, pairing them with a slightly lighter—still readable—value color.
- **Anti-pattern:** Rendering database fields as flat `Name:`, `Job Title:`, `Email:`, `Phone:` stacks where every field receives identical visual emphasis.
- **When NOT to apply:** Never apply this rule to interactive form controls (`<input>`, `<select>`, `<textarea>`)—forms require labels for accessibility. Retain labels on KPI dashboards and dense technical spec tables where scannability depends on them.
- **Audit check:** Is every visible read-only label strictly necessary (not inferable by format/context or combinable into a phrase) and weighted properly against its value? (`Yes`/`No`)

### HIER-09: Separate Visual Hierarchy from Semantic Document Hierarchy `[RUI-C02-05]`

- **Trigger:** Styling `h1`–`h6` page titles or section headers inside web application UIs.
- **Rule (IF → THEN):**
  - **IF** adding a title to a page or section → **THEN** select the HTML tag (`h1`, `h2`, `h3`) strictly for semantics and accessibility, and style its visual size/weight strictly by UI task priority.
  - **IF** a section title acts merely as contextual support (or the content is self-evident) → **THEN** keep it visually small (e.g., `16px`)—or visually hidden while preserved in semantic markup for screen readers.
- **Anti-pattern:** Rendering `<h1>Manage Account</h1>` at `24px+` simply because browsers default `h1` to large editorial sizes, stealing attention from tabs and form controls.
- **Contrast (Bad → Good):**
  - *Bad:* `<h1>Manage Account</h1>` styled at `24px` towering over settings tabs and `Profile`.
  - *Good:* Same semantic `<h1>Manage Account</h1>` styled at `16px`, letting tabs and active form fields lead.
- **When NOT to apply:** This applies to section titles that act like labels. A **page name** still has to be spotted effortlessly: it frames the page's unique content and is usually its most prominent heading (`NAV-05`, `[DMMT-C06-05]`).
- **Audit check:** Are `h1`–`h6` visual styles decoupled from browser default document sizes and calibrated to UI task priority? (`Yes`/`No`)

### HIER-10: Balance Visual Weight (Surface Area) with Contrast `[RUI-C02-06]`

- **Trigger:** Placing heavy icons (especially solid icons) next to regular text, or tuning subtle `1px` dividers.
- **Rule (IF → THEN):**
  - **IF** a solid icon beside regular-weight text looks visually too heavy (larger pixel surface area) → **THEN** reduce the icon's contrast using a softer color (e.g., `hsl(212, 20%, 68%)` next to `hsl(212, 20%, 13%)` text).
  - **IF** a `1px` divider looks harsh when darkened (`74%` lightness) yet vanishes when lightened (`95%` lightness) → **THEN** keep the soft color and increase width to `2px` (`border: 2px solid hsl(210, 23%, 95%)`).
- **Anti-pattern:** Solid sidebar icons matching dark text ink and pulling focus off labels, or `1px` borders oscillating between harsh lines and invisible hairlines.
- **Audit check:** Do solid icons next to regular text use reduced contrast, and do faint soft dividers compensate with `2px` thickness where needed? (`Yes`/`No`)

## Actions and Affordances

### HIER-11: Action Pyramid and Two-Step Destructive Flows `[RUI-C02-07, RUI-C02-08]`

- **Trigger:** Any card, toolbar, form footer, or screen offering two or more clickable actions, including destructive actions.
- **Rule (IF → THEN):**
  - **IF** styling multiple actions in one context → **THEN** prioritize **action hierarchy before semantics**:
    - **Primary (most pages have only one true primary action):** obvious—solid, high-contrast background button.
    - **Secondary:** clear but unobtrusive—outline button or low-contrast background button.
    - **Tertiary:** discoverable but quiet—link-styled text action.
  - **IF** an action is destructive (`Delete`, `Unpublish`, `Deactivate`) AND is not the main purpose of the current page → **THEN** style it as **secondary** (e.g., red outline) or **tertiary** (text link) on the main screen, add a confirmation step (e.g., a dialog) where the destructive action actually is the primary action, and apply the big, red, bold styling only there.
- **Anti-pattern:** Placing solid red `Delete Listing`, solid blue `Edit`, and solid green `Publish` buttons side-by-side on a card, or rendering a loud solid red destructive button on an edit/manage page.
- **Contrast (Bad → Good):**
  - *Bad:* 3 solid saturated semantic buttons fighting for attention on one card.
  - *Good:* Tertiary link `Delete Listing`, low-contrast secondary `Edit`, solid primary `Publish`; clicking destructive action opens `Deactivate account` confirmation with tertiary `Cancel` + solid red primary `Deactivate`.
- **Audit check:** Does each page have one clear primary action (secondary and tertiary actions visibly downgraded), with non-primary destructive actions downgraded until confirmation? (`Yes`/`No`)

### HIER-12: Make Clickability and Input Boundaries Unmistakable `[DMMT-C01-04, DMMT-C03-08, DMMT-C10-02]`
- **IF** rendering interactive controls **→ THEN** use the cues users scan for—**shape** (buttons, tabs), **location** (e.g., in a menu bar), and **formatting** (color, underlining)—so nobody spends a millisecond wondering whether something is clickable:
  - Buttons use clear filled or bordered styles, never plain unstyled text next to static labels.
  - Editable inputs keep a visible border so their editable boundary is obvious before focus; the border is the affordance.
  - Text links share **one consistent link color** across the product, and that color is **never** reused on non-clickable headings.
- **Anti-pattern:** Borderless inputs that look like plain text until clicked, or blue non-clickable headings that mimic text links.
- **Contrast:** `Bad: Plain black text "Report" beside static labels → Good: Bordered/filled <Button>Report</Button> with unmistakable interactive boundary.`

### HIER-13: Eliminate Hover-Only Cues and Protect Flat UI Distinctions `[DMMT-C10-02]`
- **IF** designing for touch screens or responsive web **→ THEN** assume **no cursor and no hover**; replace hover-only tooltips, hover-revealed actions, hover-based clickability cues, and hover-triggered dropdown menus with visible tappable controls, inline hints, or explicit tap-triggered menus.
- **IF** using minimalist/flat styling **→ THEN** use every remaining dimension (container shape + position + typography + contrast) to compensate for the distinctions flat design removes, so buttons never visually match static section headers or plain labels.
- **Anti-pattern:** Identical flat gray bars used for both a heading ("I'M A HEADING") and a button ("I'M A BUTTON"), or critical actions hidden until mouseover.

### HIER-14: Differentiate Visited vs. Unvisited Links `[DMMT-C13-01]`
- **IF** rendering text links (content lists, search results, documentation) **→ THEN** keep `:visited` links a noticeably different color from unvisited ones—any colors work as long as the difference is noticeable—so users can see which options they already tried. Browsers track this by URL, so it also reveals when two differently worded links lead to the same page.
- **Anti-pattern:** Resetting `:visited` links to the exact same color as unvisited links.
- **Scope:** The rule is about text links; buttons and persistent navigation items are not text links.

## Quick-Reference: Action Hierarchy Matrix `[RUI-C02-07, RUI-C02-08]`

| Action Tier | Main Screen Style | Non-Primary Destructive | Confirmation Dialog |
| :--- | :--- | :--- | :--- |
| **Primary (usually 1 per page)** | Solid high-contrast fill | Only if deletion is page's primary goal | Big, red, bold fill |
| **Secondary** | Outline or low-contrast fill | Secondary button treatment | — |
| **Tertiary** | Link-styled text action | Tertiary (link-style) treatment | `Cancel` styled as tertiary link |

## Domain Audit Checklist
- [ ] Standard controls follow platform conventions; any novel pattern is self-evident or clearly worth its learning curve.
- [ ] Every heading and container spans strictly the content it governs, and each screen zone can be labeled at a glance.
- [ ] Primary, secondary, and tertiary elements are clearly tiered via 2 weights (`400/500`, `600/700`) and 2–3 text tones, with zero UI text under weight `400`.
- [ ] Competing neighbors (inactive nav links, sidebars) are softened instead of over-decorating active targets.
- [ ] Noise elements lacking active user value were deleted before shipping.
- [ ] Read-only `Label: Value` stacks are omitted or combined without stripping interactive form `<label>` elements.
- [ ] Heading tags (`h1`–`h6`) are styled by UI task priority rather than browser defaults.
- [ ] Solid icons use softer contrast than adjacent text, and each page has one clear primary CTA.
- [ ] Every interactive element (button, link, input) is distinguishable from static text/headings without hover.
- [ ] Text links use one dedicated color never shared by static headings, and `:visited` states are distinct on content lists.

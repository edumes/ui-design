# Navigation, Search & Home Page Architecture

Rules for building persistent wayfinding shells, clean global search, accurate page orientation, high-clarity Home pages, and governance against promotional clutter. Navigation does more than help users find things and know where they are: it reveals what the site contains, tells them how to use it, and builds confidence in the people who built it.

## Persistent Navigation Shell & Wayfinding

### NAV-01: Implement the 7 Web Navigation Conventions `[DMMT-C06-01]`
- **IF** architecting any multi-page web application or site **→ THEN** keep the **persistent navigation** (same place, same look, same behavior on every page) built from the four elements users need at all times—**Site ID, Sections, Utilities, and Search**—plus a way Home.
- **IF** laying out each page **→ THEN** follow the seven navigation conventions consistently (semantic landmarks such as `<header>`, `<nav>`, `<main>`, `<footer>` map onto them):
  1. **Site ID:** Top-left brand identifier framing the page.
  2. **Utilities:** Account/support actions in the top-right.
  3. **Sections:** Top-level primary navigation across the top or left rail.
  4. **"You are here" indicator:** Unmistakable active state on the current section and local item (`aria-current="page"`).
  5. **Page name:** Prominent `<h1>` inside the main content area identifying the current view.
  6. **Local navigation:** Sibling/child items at the current hierarchy level.
  7. **Footer navigation:** Secondary low-frequency links anchored at the bottom.
- **Anti-pattern:** Persistent navigation shifting position, changing taxonomy, or disappearing completely between the Home page, category pages, and internal views.
- **When NOT to apply:** Focused transactional forms (e.g., checkout, registration) should use a minimal persistent header containing only the `Site ID`, a link to `Home`, and utilities directly helpful for completing the form.

### NAV-02: Style Site ID as a Recognizable Anchor and Permanent Home Link `[DMMT-C06-01, DMMT-C06-03]`
- **IF** placing the brand logo / Site ID **→ THEN** position it top-left (in LTR layouts) on every page—because Web travel works like teleportation—with distinctive branding recognizable at any scale, linked directly to `/` (Home).
- **IF** designing primary navigation **→ THEN** keep a visible path back to Home on every page—in addition to a clickable Site ID, include an explicit `Home` link in the main sections whenever space permits so disoriented users always have a visible "Reset" button.
- **Anti-pattern:** Unclickable logos or deep internal pages lacking any visible way to return to Home.

### NAV-03: Cap Top Utilities at 4–5 High-Frequency Links `[DMMT-C06-02]`
- **IF** populating header utility links (e.g., Sign in, Account, Cart, Help, Contact) **→ THEN** restrict the top persistent bar to a maximum of **4 to 5** highest-frequency utilities styled with slightly **lower visual prominence** than primary Sections (smaller type, lighter weight, lower contrast).
- **IF** more utility links exist (Privacy Policy, Press, Investor Relations, Site Map, Legal) **→ THEN** move all overflow links to the footer as small text links.
- **Anti-pattern:** Crowding 8+ utility links into the top header at equal visual weight to primary navigation, causing all header links to get lost in visual noise.

### NAV-04: Style Active Tabs and "You Are Here" Indicators With Connection and Contrast `[DMMT-C06-01]`
- **IF** marking the current location in navigation bars, lists, or menus **→ THEN** make the "You are here" indicator stand out by applying **more than one visual distinction** (e.g., a different color **and** bold text). Too-subtle indicators are the most common failure; if you think a cue sticks out like a sore thumb, it probably needs to be twice as prominent.
- **IF** using tabbed navigation **→ THEN** give the active tab **both** (a) physical visual connection to the space below (removing the separating bottom border) **and** (b) a different color or contrasting shade from inactive tabs, creating the illusion that it sits in front of the others.
- **Anti-pattern:** Highlighting the active tab with a subtle color change while keeping a hard border separating it from the panel below ("no connection, no pop"), connecting it without color contrast, or a "You are here" cue so subtle it only adds noise.
- **Contrast:** `Bad: Active tab tinted slightly darker with a solid line separating it from content → Good: Active tab shares the contrasting surface color of the sub-bar/panel below with zero dividing seam.`

### NAV-05: Give Every Page a Prominent Name That Matches the Clicked Link `[DMMT-C06-05]`
- **IF** building any page **→ THEN** give it a visible page name (highlighting the item in the navigation is not enough), placed so it frames the content unique to this page, and prominent enough (position, size, color, typeface) to read as the heading for the whole page—in most cases the largest text on it.
- **IF** a user clicks a navigation item, button, or link **→ THEN** make the destination page's visible `<h1>` Page Name match the exact words clicked.
- **IF** tight UI space forces shorter link copy **→ THEN** ensure the destination heading matches as closely as possible and the reason for any difference is obvious.
- **Anti-pattern:** A link whose wording differs from the destination page name for no obvious reason; every mismatch forces users to think and, repeated, erodes trust in the site.
- **Contrast:** `Bad: Link "Hot mashed potatoes" → Page H1 with different wording → Good: exact match "Hot mashed potatoes", or "Gifts for Him" → "Gifts for Men" when space forces a near-equivalent.`

### NAV-06: Format Breadcrumbs as a Discreet Top-Edge Path `[DMMT-C06-06]`
- **IF** building a large site or app with a deep hierarchy **→ THEN** add breadcrumbs following three formatting rules:
  1. **Position at the very top** of the content area to marginalize them as a discreet orientation accessory.
  2. **Use `>` between levels** to communicate forward movement down the hierarchy.
  3. **Bold the last item and make it non-clickable** so it clearly marks the current page name.
- **Anti-pattern:** Using breadcrumbs as a lazy substitute for well-designed primary/local navigation, linking the current page to itself, or omitting bold emphasis on the trailing current page.
- **When NOT to apply:** Breadcrumbs earn their place in large sites with deep hierarchies; small, shallow sites where global and local navigation already orient users gain little from them.

### NAV-07: Run the Trunk Test on Deep Pages `[DMMT-C06-07]`
- **IF** auditing internal pages (where users frequently land directly from search, email, or chat links without ever seeing the Home page) **→ THEN** perform the 3-step Trunk Test:
  1. Pick any deep page at random (printing it helps).
  2. View it at arm's length or squint/blur so details cannot be read closely.
  3. Verify all **six** items pop off the page instantly: `Site ID`, `Page name`, `Sections`, `Local navigation`, `"You are here"` indicator(s), and `Search`.
- **Anti-pattern:** Designing internal pages under the assumption that users arrive via the Home page, leaving deep pages unanchored unless read line by line.

### NAV-12: Design Lower-Level Navigation Before Polishing the Top `[DMMT-C06-09]`
- **IF** planning a site or app with several levels **→ THEN** produce sample pages showing the navigation for **all** potential levels (third level and below, not just Home and the top two) before arguing about the color scheme. Users spend as much time on lower-level pages as at the top, and top-to-bottom navigation is very hard to graft on later.
- **Anti-pattern:** A flowchart four levels deep with mockups only for Home and the first two levels, leaving deeper navigation to break down into ad hoc patterns.

## Global Search

### NAV-08: Stick to the Simple Search Formula and Defer Filtering to Results `[DMMT-C06-04, DMMT-C06-08]`
- **IF** a site is not very small and very well organized **→ THEN** give every page a search box (or at least a link to a search page when there is little reason to search) using the universal formula: **an input box + a button + either the exact word `Search` or a magnifying glass icon** (if `Search` labels the box, label the button `Go`).
- **IF** styling the persistent search box **→ THEN** eliminate three friction sources:
  1. **No fancy wording:** Use `Search`—never `Find`, `Quick Find`, `Quick Search`, or `Keyword Search`.
  2. **No redundant instructions:** Never add `"Type a keyword"` inside or beside the box.
  3. **No pre-search options by default:** Think very carefully before adding scope dropdowns or attribute options (`Author / Title / SKU`); the payoff is seldom worth making users figure them out.
- **IF** there is any ambiguity about *what* is being searched (this site vs. a subsection vs. the Web) **→ THEN** state the scope explicitly in the static label (e.g., `Search THIS SITE` or `Search Books`).
- **IF** users need to narrow large result sets **→ THEN** place scope and attribute filters on the **search results page**, once users see too many matches.
- **Anti-pattern:** Cramming category dropdowns, `"Type a keyword"` prompts, and `"Quick Find"` buttons into the global header.

## Home Page Architecture and Governance

### NAV-09: Protect the Big Picture With Tagline, Welcome Blurb, and Short Explainer `[DMMT-C07-01, DMMT-C07-04]`
- **IF** designing or auditing a Home page (or primary landing page) **→ THEN** assign explicit ownership for communicating the **big picture** above promotional noise so first-time visitors—and deep-link visitors "bobbing up to the surface" for bearings—immediately answer four questions in a few seconds:
  1. *What is this?*
  2. *What do they have here?*
  3. *What can I do here?*
  4. *Why should I be here—and not somewhere else?*
- **IF** the product or business model is unfamiliar **→ THEN** convey the big picture using three high-visibility anchors:
  - **Tagline:** A brief phrase directly beside/below the Site ID summarizing the whole site's value.
  - **Welcome blurb:** A terse description placed prominently at top-left or center of the content area.
  - **"Learn more" short video:** A concise explanatory video when innovative models require more context than users will read.
- **IF** writing the big-picture message **→ THEN** use as much space as necessary but no more (a few key features, not all of them), never use a corporate mission statement as the Welcome blurb, and test it with people outside the organization, since insiders never notice the main point is missing.
- **IF** writing a tagline **→ THEN** make it clear and informative about exactly what you do, about **6–8 words**, differentiating with a clear benefit (ideally one no one else could use), personable and lively—clever only when the cleverness conveys the benefit. Don't confuse it with a motto ("You're in good hands"), which expresses an ideal rather than a value proposition.
- **Anti-pattern:** Letting banners, deals, and visual flourish obscure the core value proposition, causing users to form a wrong initial premise ("This is a site for ___") and get progressively more lost on subsequent pages; generic taglines.

### NAV-10: Allocate Core Home Blocks Without Hiding Entry Points `[DMMT-C07-01, DMMT-C07-02]`
- **IF** laying out the Home page **→ THEN** explicitly allocate space for applicable core blocks: `Identity & Mission`, `Hierarchy`, `Search`, `Content/Feature promos`, `Timely content` (proving the site is alive), `Shortcuts` (direct links to top-requested items), and `Registration` (sign-up, sign-in, and explicit signed-in state like `"Welcome back, [Name]"`).
- **IF** promos compete with starting actions **→ THEN** answer the **fifth question** (*"Where do I start?"*) by making every entry point look conventional and labeling it explicitly (`Search`, `Browse by Category`, `Sign in`, `Start here` for step-by-step workflows).
- **Anti-pattern:** Camouflaging search, primary categories, sign-in, or workflow entry points beneath competing "Click me first!" promotional banners.

### NAV-11: Prevent Home Page Overgrazing (Tragedy of the Commons) `[DMMT-C07-03]`
- **IF** internal stakeholders repeatedly request adding "just one more banner/widget/link" to the Home page **→ THEN** educate them about the danger of overgrazing (each promo gains traffic for its owner while the cost in clarity is shared by everyone) and offer two concrete alternatives:
  1. **Cross-promotion:** Place their callout on relevant, high-traffic internal pages instead of the Home page.
  2. **Taking turns (rotation):** Rotate their promotion through an existing fixed promo slot on a schedule.
- **Anti-pattern:** Accommodating every stakeholder incrementally until the Home page degrades into an unusable billboard wall.

## HTML Wayfinding Patterns

| Usability Rule | HTML Pattern |
| :--- | :--- |
| Active section indicator (`NAV-01`, `NAV-04`) | `aria-current="page"` on the current item, styled with at least two distinctions (color + bold) |
| Subordinate header utilities (`NAV-03`) | 4–5 links styled less prominently than Sections; the rest in `<footer>` |
| Discreet top breadcrumbs (`NAV-06`) | `<nav aria-label="Breadcrumb">` at the top of `<main>`, `>` separators, current page bold and not a link |
| Plain persistent search (`NAV-08`) | `<form role="search">` with a text input and a button labeled `Search` (or `Go` if the box is labeled `Search`) |

## Domain Audit Checklist
- [ ] Persistent navigation (Site ID, Sections, Utilities, Search, way Home) appears in the same place on every page.
- [ ] Deep pages pass the squinted Trunk Test for all 6 elements (`Site ID`, `Page name`, `Sections`, `Local nav`, `"You are here"`, `Search`).
- [ ] Navigation for every level (not just the top two) was designed before visual polish.
- [ ] Top Utilities stay at 4–5 high-frequency items visually subordinate to primary Sections; overflow links live in the footer.
- [ ] "You are here" indicators use more than one visual distinction.
- [ ] Global search uses the plain `Search` / magnifying-glass formula with no pre-search options by default and explicit scope if ambiguous.
- [ ] Every page has a prominent name that matches the clicked link; breadcrumbs sit at top with `>` and bold non-linked current item.
- [ ] Home page answers the 4 big-picture questions plus "Where do I start?" with explicit entry-point labels, a 6–8 word informative tagline, and signed-in state.

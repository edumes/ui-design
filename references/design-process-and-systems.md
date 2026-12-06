# Design Process and Systems

Read this reference when starting a new feature or screen from scratch, scoping initial iterations, defining product visual personality, or setting up reusable design tokens.

## Feature-First Process

### PROC-01: Start with a Core Feature, Not the App Shell `[RUI-C01-01]`

- **Trigger:** Initiating design or prototyping for a new application, module, or user flow.
- **Rule (IF → THEN):**
  - **IF** starting a new application or module → **THEN** pick one concrete core feature (e.g., "searching for a flight"), list only the controls strictly required to perform that task (origin, destination, depart date, return date, search button), and build that isolated view first without a top navbar or sidebar.
  - **IF** several core features are already built → **THEN** derive the navigation shell from their real structure rather than guessing upfront.
- **Anti-pattern:** Debating top nav vs. sidebar, left vs. right nav links, logo placement, or boxed vs. full-width containers before a single feature screen exists.
- **When NOT to apply / Trade-off:** Single-task applications may never need a traditional navigation shell even in production.
- **Contrast (Bad → Good):**
  - *Bad:* 3 empty shell wireframes guessing where filters, sidebars, and nav links should live.
  - *Good:* Standalone flight-search card (`Leaving from`, `Going to`, `Depart`, `Return`, `Search Flights`) evolved incrementally with trip type, passenger count, and reviews—still without premature navbar chrome.
- **Audit check:** Does the first designed screen deliver a concrete executable feature without depending on upfront app-shell decisions? (`Yes`/`No`)

### PROC-02: Defer Low-Level Polish, Design in Grayscale, and Discard Wireframes `[RUI-C01-02, RUI-C01-08]`

- **Trigger:** Drafting early concepts, low-fidelity wireframes, or initial higher-fidelity layouts for a new feature.
- **Rule (IF → THEN):**
  - **IF** in the earliest exploration stage → **THEN** postpone low-level decisions (`typefaces`, `shadows`, `icons`) until core layout and flow work; if a high-fidelity tool keeps pulling you into details, sketch on paper with a thick marker, where obsessing over details is impossible.
  - **IF** refining layout fidelity → **THEN** design entirely in **grayscale** so `spacing`, `contrast`, and `size` carry the full visual hierarchy before adding accent color.
  - **IF** a sketch or wireframe has resolved the layout decision → **THEN** discard it immediately and move into working code; static mockups cannot be used by real users.
- **Anti-pattern:** Iterating on fonts, shadows, or icon packs while flow is undecided; introducing brand color early to mask weak visual hierarchy; polishing static wireframes after decisions are made.
- **Trade-off:** Designing in grayscale feels slightly harder initially, but yields a clearer hierarchy that becomes straightforward to enhance with color afterward.
- **Contrast (Bad → Good):**
  - *Bad:* Painting cards and buttons blue immediately while struggling to establish hierarchy.
  - *Good:* Validating storage-plan cards, billing toggle, selected state, and CTA in neutral greys first, then mapping active accents to indigo without touching spacing.
- **Audit check:** Did the layout prove clear hierarchy in grayscale before adding color, and were static wireframes discarded once decisions were reached? (`Yes`/`No`)

### PROC-03: Work in Short Feature Cycles and Defer Nice-to-Haves `[RUI-C01-03, RUI-C01-06]`

- **Trigger:** Planning design scope before coding or scoping sub-features on a new screen.
- **Rule (IF → THEN):**
  - **IF** building a multi-feature product → **THEN** design a simple version of only the next feature, implement it in real code immediately, expose real edge cases in the working software (e.g., 2,000 list items, inline form validation placement, overlapping calendar events), iterate until solved, and then move to the next feature.
  - **IF** a sub-feature is a `nice-to-have` or not ready to build → **THEN** do not imply it in the UI; defer it and build the minimal working version first so you always have a reliable fallback.
- **Anti-pattern:** Creating a massive upfront design pack predicting every screen and hypothetical edge case before coding, or implying unbuilt features (like an attachments bar) inside v1 of a comment card.
- **Trade-off:** Implementing early surfaces unexpected complexity during coding; treat that discovery as the purpose of short cycles rather than a planning error.
- **Contrast (Bad → Good):**
  - *Bad:* 20 interconnected abstract mockups drawn before writing any code.
  - *Good:* Minimal `Add a new comment` card (`avatar`, `textarea`, `Some HTML is OK.`, `Post Comment`) built in code and iterated live.
- **Audit check:** Is the current cycle scoped to a minimal working version of one feature with unbuilt or non-essential extras explicitly deferred? (`Yes`/`No`)

## Personality and Visual Systems

### PROC-04: Align Visual Personality via Font, Color, Corner Radius, and Language `[RUI-C01-07]`

- **Trigger:** Defining the base aesthetic tone of a product or auditing visual/verbal consistency across screens.
- **Rule (IF → THEN):**
  - **IF** establishing product personality (e.g., secure/professional vs. fun/playful) → **THEN** set it through four concrete factors and keep each consistent:
    - **Font choice:** serif → elegant or classic; rounded sans-serif → playful; neutral sans-serif → plainer, letting other elements carry the personality.
    - **Color:** judge how a color feels rather than relying on color psychology alone (blue feels safe and familiar; gold can say expensive and sophisticated; pink feels more fun and less serious).
    - **Border radius:** no radius → serious or formal; small radius → neutral, little personality on its own; large radius → playful. Never mix square and rounded corners in the same interface.
    - **Language:** a less personal tone reads official or professional; friendlier, casual wording reads friendlier. Words matter as much as color or typeface.
  - **IF** unsure which personality to pick → **THEN** look at other sites used by the people you want to reach and match their register, without borrowing so much from direct competitors that you look like a second-rate copy.
- **Anti-pattern:** Mixing square inputs with fully rounded buttons in the same UI, or pairing formal institutional visuals with casual/slang microcopy.
- **Contrast (Bad → Good):**
  - *Bad:* Mixed square and rounded corners paired with inconsistent copy tone.
  - *Good:* Formal: square corners + `"Thank you Mr. Benson. To confirm your identity, please provide a phone number..."` OR Casual: large-radius corners + `"Sweet, thanks Steve! Just to make sure this is really you..."`.
- **Audit check:** Do font, color, `border-radius`, and interface language consistently express one product personality? (`Yes`/`No`)

### PROC-05: Limit Choices and Systematize Recurring Visual Properties `[RUI-C01-04, RUI-C01-05]`

- **Trigger:** Selecting any color, font size, icon size, spacing, border, shadow, or opacity value during build or review.
- **Rule (IF → THEN):**
  - **IF** picking a visual value → **THEN** choose exclusively from a pre-defined discrete set (e.g., `8`–`10` shades of a color picked ahead of time, a hand-picked type scale `12, 14, 16, 18, 20, 24, 30, 36, 48, 60, 72px`, discrete icon sizes `12, 16, 24, 32px`) instead of unbounded color pickers or `1px` nudges.
  - **IF** unsure which value in the scale fits → **THEN** decide by **process of elimination**: guess the best value, compare it with its neighbors on each side, and if an outer value wins, repeat the comparison with that value as the new middle.
  - **IF** you catch yourself hesitating over any recurring low-level visual choice → **THEN** turn that property into a reusable token scale so you never make the same minor decision twice.
- **Anti-pattern:** Comparing visually indistinguishable hex codes (`#3381B8` vs. `#2F7DB3` vs. `#2D78AD`), adjusting font/icon sizes `1px` at a time, or re-deciding border and spacing values per component.
- **When NOT to apply / Trade-off:** You do not need all 12 systems defined before writing line 1 of code; introduce scales progressively as recurring decisions arise, trading small upfront setup for permanent relief from decision fatigue.
- **Audit check:** Are all visual tokens selected from pre-defined discrete scales rather than unbounded pickers or arbitrary increments? (`Yes`/`No`)

## Quick-Reference: The 12 Properties to Systematize `[RUI-C01-05]`

| Category | Properties to Constrain | Starter Discrete Example |
| :--- | :--- | :--- |
| **Typography** | `font-size`, `font-weight`, `line-height` | `12, 14, 16, 18, 20, 24, 30, 36, 48, 60, 72px`; `400/500`, `600/700` |
| **Color & Surface** | `color`, `opacity`, `box-shadow` | `8`–`10` greys and `5`–`10` shades per color; `~5` elevation levels |
| **Layout & Spacing** | `margin`, `padding`, `width`, `height` | Non-linear steps anchored on `16px`, adjacent values `~25%`+ apart |
| **Shape & Borders** | `border-radius`, `border-width` | One consistent radius personality; a small fixed set of border widths |

## Quick-Reference: Personality Mapping `[RUI-C01-07]`

| Factor | Choice → Feel |
| :--- | :--- |
| **Font** | Serif → elegant/classic · Rounded sans → playful · Neutral sans → plain |
| **Color** | Blue → safe/familiar · Gold → expensive/sophisticated · Pink → fun, less serious |
| **Corner radius** | None → serious/formal · Small → neutral · Large → playful |
| **Language** | Less personal → official/professional · Casual → friendly |

## Quick-Reference: Feature-First Cycle Protocol `[RUI-C01-01, RUI-C01-03, RUI-C01-08]`

1. **Pick 1 core feature** → list only mandatory inputs and primary action.
2. **Draft low-fidelity layout** → defer fonts, icons, shadows, and app shell.
3. **Validate in grayscale** → ensure hierarchy holds using spacing, size, and contrast alone.
4. **Discard static mockup → build in code** → expose real edge cases live.
5. **Iterate until solid** → only then start the next feature or add deferred `nice-to-have` extras.

## Domain Audit Checklist
- [ ] First screen implements a concrete user feature without premature navbar/sidebar lock-in.
- [ ] Early drafts defer fonts, shadows, and icons; layout proves hierarchy in grayscale first.
- [ ] Static wireframes are discarded once layout decisions are made, and work proceeds in short design→code cycles.
- [ ] Unbuilt `nice-to-have` features are excluded from v1 interfaces.
- [ ] Font, color, `border-radius`, and microcopy consistently communicate a single personality.
- [ ] Recurring visual choices across the 12 core properties use pre-defined discrete tokens.

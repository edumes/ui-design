# UI Copy, Forms & Foundational Accessibility

Rules for obvious labeling, ruthless copy pruning, candid information, forgiving form design, inline error recovery, and high-leverage HTML accessibility foundations.

## Labels and Ruthless Copy Editing

### COPY-01: Push Every Label Toward the Obvious Pole `[DMMT-C01-03]`
- **IF** naming navigation items, buttons, tabs, section headers, or feature entries **→ THEN** replace any label falling into four high-friction categories with the plainest, universally recognized term:
  1. **Cute or clever puns** (e.g., `Job-o-Rama`).
  2. **Marketing-induced names**.
  3. **Company-specific internal terms**.
  4. **Unfamiliar technical jargon**.
- **IF** stakeholders push back for brand "dignity" or legacy naming **→ THEN** deliberately shift the trade-off much closer to **Obvious** than initial team instinct suggests.
- **Anti-pattern:** Using bloated formalisms (`Employment Opportunities`) or invented branded terms (`Job-o-Rama`) where a single plain word (`Jobs`) triggers instant clicks.
- **Contrast:** `Bad: "Job-o-Rama" or "Employment Opportunities" → Good: "Jobs".`

### COPY-02: Cut Half the Words, Then Pressure-Test Cutting Half Again `[DMMT-C05-02]`
- **IF** writing or reviewing any page, onboarding screen, modal, or helper text **→ THEN** apply E. B. White's rule ("Omit needless words"):
  1. Delete **50% of the words** on the first pass (almost always achievable with zero loss of value).
  2. Pressure-test cutting **half of what remains** to eliminate lingering verbal clutter.
- **Anti-pattern:** Leaving explanatory paragraphs on screen under the illusion that extra text helps—needless words go unread while making the page look intimidating and heavy.
- **When NOT to apply:** Stop cutting when removing another word drops concrete decision-making information (time estimates, hard constraints, or required disclosures).

### COPY-03: Eliminate Happy Talk and Prune Unavoidable Instructions `[DMMT-C05-01]`
- **IF** a screen contains welcome blurbs, self-congratulatory copy (*happy talk*), or upfront usage instructions **→ THEN** redesign the UI to be self-explanatory so the instructions can be deleted entirely. Test for happy talk: if you can hear a tiny voice saying "blah blah blah" while reading it (often paragraphs starting "Welcome to...", especially on section front pages), cut it.
- **IF** brief instructions remain genuinely unavoidable **→ THEN** apply a 5-point prune:
  1. **Delete happy talk:** Cut generic descriptions of what the page/survey is for, keeping at most a brief polite cue (`Please help us...`).
  2. **Delete UI-control tutorials:** Never explain how to use dropdowns or radio buttons—experienced users do not need it and novices do not know those names.
  3. **Keep decision facts:** Preserve short objective expectations (e.g., `2–3 minutes`).
  4. **Move late rules to the point of action:** Relocate guidance about optional end-of-form fields down to those exact fields.
  5. **Make exception paths actionable:** When warning users not to use a form for a specific case (e.g., inquiries needing a reply), make the alternate channel a direct clickable link right inside the notice.
- **Anti-pattern:** Multi-paragraph form introductions explaining standard HTML controls and referencing "Customer Service" without a link.
- **Contrast:** `Bad: 103-word intro explaining dropdowns, optional footer fields, and mentioning Customer Service with no link → Good: "Please help us improve by taking 2–3 minutes for this survey. NOTE: Need a response? Contact [Customer Service link] instead."`

### COPY-04: Deliver Brief, Timely, Unavoidable Guidance for Hard Choices `[DMMT-C04-01]`
- **IF** a genuinely complex user decision cannot be simplified away **→ THEN** give as much guidance as needed, but no more, satisfying all three criteria:
  - **Brief:** Minimum words required to unblock the choice.
  - **Timely:** Rendered at the exact moment and location of the decision (e.g., a tip adjacent to the form field, a `"What's this?"` link, or a tooltip on devices with hover).
  - **Unavoidable:** Visually positioned and formatted so users notice it immediately when acting.
- **Anti-pattern:** Burying crucial field rules in a separate FAQ page, a long top-of-page banner, or a tiny unnoticeable icon.

### COPY-05: Be Upfront, Save Steps, and Answer Real Questions `[DMMT-C11-04, DMMT-C11-05]`
- **IF** information users want is uncomfortable to show (support phone numbers, shipping rates, prices, parking fees, service outages) **→ THEN** show it plainly instead of hiding it; candor earns back more goodwill than the bad news costs, and a visible support number keeps people trying to self-serve longer.
- **IF** you know the main things users come to do **→ THEN** make those obvious and easy, and save them steps wherever you can (e.g., a tracking link in the receipt email instead of a raw tracking number).
- **IF** writing FAQs **→ THEN** list questions people really ask (not marketing pitches posing as questions), keep them current, and answer candidly—especially the questions you'd rather nobody asked.
- **Anti-pattern:** Hiding prices until users are deep in a flow, faux sincerity ("Your call is important to us"), or feel-good marketing imagery ("sizzle") standing between hurried users and their task.

## Form Ergonomics, Input Tolerance & Error Recovery

### FORM-01: Keep Form Labels Outside Input Fields `[DMMT-C13-01]`
- **IF** building forms on desktop or cramped mobile viewports **→ THEN** place persistent `<label>` elements **outside** (above or beside) the input box, never relying on `placeholder` text as the sole label. Cramped mobile screens make labels inside fields tempting; resist it.
- **Anti-pattern:** Placeholder-only fields that vanish once typing begins, forcing users to erase text to remember what the field asked for—or pre-filled value strings that concatenate with user typing (`"Job TiAssistant Managertle"`).
- **When NOT to apply:** Labels inside fields are acceptable **only** if ALL five conditions hold simultaneously:
  1. The form is exceptionally simple (e.g., single search or login input).
  2. The label vanishes immediately on typing and reappears if emptied.
  3. The label can never be mistaken for an entered value.
  4. The label can never be submitted as part of the input.
  5. The field remains fully accessible to screen readers.

### FORM-02: Assist Input With Readable Autocomplete and Format Tolerance `[DMMT-C01-05, DMMT-C11-04]`
- **IF** an input expects codes, locations, or catalog entities **→ THEN** offer live autocomplete suggestions on partial/common abbreviations (e.g., `bos`, `ny`) and **keep a human-readable value** in the field after selection (e.g., `BOS - Boston Logan Inter`) rather than collapsing it to a cryptic code (`BOS`).
- **IF** an input collects formatted numbers (phone numbers, credit cards, national IDs) **→ THEN** accept any formatting and strip spaces, hyphens, and parentheses in code instead of rejecting valid input; spaces in a credit card number even make it easier to type correctly. Users should never have to think about formatting data.
- **Anti-pattern:** Throwing validation errors like `"Please enter numbers only without dashes"` or `"Enter a valid code"` after failing to suggest matches for common abbreviations.
- **Contrast:** `Bad: User types "ny" → no suggestions → red error on submit "Enter a valid airport code" → Good: Typing "ny" opens "NYC - New York City, NY (Area)" and preserves readable text after selection.`

### FORM-03: Collect Only Strictly Necessary Data `[DMMT-C11-04]`
- **IF** designing signup, checkout, or lead forms **→ THEN** remove every field not strictly required to complete the user's immediate task; never ask for extra personal or marketing data that drains user goodwill. A registration form with tons of fields can empty some users' goodwill on sight.
- **Anti-pattern:** Mandatory phone number, company size, or billing address fields on a free download or basic account creation flow.

### FORM-04: Prevent Errors, Render Inline Recovery, and Apologize Honestly `[DMMT-C11-02, DMMT-C11-03]`
- **IF** building error-prone flows **→ THEN** do enough user testing to catch predictable errors before they happen.
- **IF** the potential for errors is unavoidable **→ THEN** always provide a graceful, obvious way to recover (e.g., keep what the user entered and show the corrective step right beside the error).
- **IF** real legacy or budget constraints prevent removing a known friction (e.g., separate logins across linked databases) **→ THEN** state the constraint transparently and apologize explicitly at the friction point so users know the team recognizes the inconvenience.
- **Anti-pattern:** Generic dead-end error banners that wipe form fields, or imposing clunky multi-login hurdles silently without acknowledging the hassle.

## Foundational Accessibility (High-Leverage Quick Wins)

### A11Y-01: Fix Universal Usability Blockers Before Technical Compliance `[DMMT-C12-01]`
- **IF** improving a site's accessibility **→ THEN** first test and fix general usability problems that confuse sighted users—because screen-reader users "scan with their ears" at high speech rates and suffer doubly from unclear layouts, jargon, or confusing error messages.
- **IF** running automated WCAG validators **→ THEN** treat them like grammar checkers (useful for catching clear omissions like missing `alt` attributes, not as substitutes for usable flows).
- **Anti-pattern:** Running automated compliance validators on a confusing flow while leaving unclear error messages and broken hierarchy untouched.

### A11Y-02: Enforce Explicit Image `alt` Attributes (Descriptive vs. Null) `[DMMT-C12-02]`
- **IF** rendering any `<img>` element **→ THEN** always define an `alt` attribute:
  - **Informative/functional images:** Write concise `alt` text stating the image's informational content or link action.
  - **Decorative/irrelevant images:** Explicitly set a null attribute (`alt=""`) so screen readers skip them silently.
- **Anti-pattern:** Omitting `alt` attributes entirely (causing filenames to be read aloud) or writing noisy descriptions for purely decorative dividers/icons.

### A11Y-03: Go for the Low-Hanging Fruit: Headings, Labels, Skip Links, Keyboard, Contrast, Templates `[DMMT-C12-01]`
- **IF** implementing page shells and interactive components **→ THEN** apply the high-impact baseline (alongside `alt` text, `A11Y-02`):
  1. **Semantic heading order:** Use `<h1>` for the page title or main content heading, `<h2>` for major section headings, and `<h3>` for subheadings—then use CSS to control visual styling rather than picking heading tags by font size.
  2. **Explicit `<label>` binding:** Associate every form input with an HTML `<label for="...">` so screen-reader users know what to enter.
  3. **Skip link:** Put a `"Skip to Main Content"` link at the beginning of every page so keyboard and screen-reader users bypass repetitive global navigation.
  4. **Full keyboard access:** Make all content and controls usable via keyboard; not everyone can use a mouse.
  5. **Significant text contrast:** Never, for instance, light grey text on a dark grey background (see `COLOR-06`).
  6. **Accessible template:** When building on a theme or template, choose one designed to be accessible.
- **Anti-pattern:** Choosing `<h4>` just for a smaller font size, using clickable `<div>` tags without keyboard handlers, omitting skip links on nav-heavy pages, or visually placing text near an input without `<label>` association.

## HTML Form & A11y Patterns

| Usability Rule | Pattern |
| :--- | :--- |
| Skip to Main Content (`A11Y-03`) | `<a href="#main-content">Skip to Main Content</a>` as the first element, targeting `<main id="main-content">` (may be visually hidden until focused) |
| External label + hint (`FORM-01`, `COPY-04`) | `<label for="phone">Phone</label><input id="phone">` with a short hint right below the field |
| Format tolerance (`FORM-02`) | Normalize before validation: `raw.replace(/[\s()\-\.]/g, "")` instead of rejecting formatting characters |
| Decorative vs. informative `<img>` (`A11Y-02`) | Decorative: `<img src="..." alt="">`; informative: `alt` describing the content or link action |

## Domain Audit Checklist
- [ ] Every menu, tab, and button label sits on the obvious pole with zero puns, jargon, or internal code names.
- [ ] Page copy underwent a 50%+ cut; *happy talk* and UI-control instructions were removed.
- [ ] Prices, fees, support contacts, and outages are shown upfront; FAQs are real, current, and candid.
- [ ] Form labels sit outside inputs (using `<label>`), inputs accept dashes/spaces, and autocomplete preserves readable text.
- [ ] Every error state preserves entered data and renders an inline corrective step; unavoidable technical constraints include an honest apology.
- [ ] All images have appropriate `alt` (`alt=""` if decorative), headings follow `<h1>`→`<h2>`→`<h3>` semantically, every page starts with a `"Skip to Main Content"` link, all controls work via keyboard, text contrast is significant, and any template used is accessible.

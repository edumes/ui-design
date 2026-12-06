# Typography and Readability

Read this reference when configuring typography tokens, choosing UI typefaces, aligning mixed inline text sizes, setting line length or `line-height`, aligning paragraphs or table numbers, tuning `letter-spacing`, styling links, or making text-heavy pages scannable (headings, paragraphs, lists, bold) and legible at any browser text size.

## Type Scale and Typefaces

### TYPE-01: Define a Non-Linear Type Scale Strictly in `px` or `rem` `[RUI-C04-01]`

- **Trigger:** Creating typography design tokens or setting `font-size` in stylesheets and UI components.
- **Rule (IF → THEN):**
  - **IF** defining a type scale → **THEN** choose a **non-linear discrete scale** with fine jumps at body/UI sizes and larger jumps at display sizes (e.g., `12, 14, 16, 18, 20, 24, 30, 36, 48, 60, 72px`) rather than arbitrary pixels or rigid mathematical ratios (`4:5`, `2:3`, `1:1.618`) that yield awkward intermediate values.
  - **IF** implementing font-size tokens in CSS → **THEN** use **`px` or `rem` exclusively**—never use `em` for type-scale tokens, because nested `em` multipliers compound and silently produce off-scale computed sizes.
  - **IF** choosing between `px` and `rem` → **THEN** prefer `rem`, because it also respects the user's browser Text Size setting (see `TYPE-03`).
- **Anti-pattern:** Scattering every pixel value from `10px` to `24px` across an app, debating `46px` vs. `48px` on a headline, or nesting `.875em` inside `1.25em` (`20px`) to accidentally compute `17.5px`.
- **Contrast (Bad → Good):**
  - *Bad:* `.parent { font-size: 1.25em; } .child { font-size: 0.875em; }` → computed `17.5px` (off scale).
  - *Good:* `.parent { font-size: 1.25rem; } .child { font-size: 0.875rem; }` → exact `20px` and `14px` on scale.
- **Audit check:** Do all font sizes belong to a constrained non-linear scale expressed strictly in `px` or `rem` (preferably `rem`) with zero `em` scale tokens? (`Yes`/`No`)

### TYPE-02: Filter and Choose High-Craft UI Typefaces `[RUI-C04-07]`

- **Trigger:** Selecting a typeface family for application UI copy from a font directory (e.g., Google Fonts).
- **Rule (IF → THEN):**
  - **IF** you don't trust your own taste → **THEN** play it safe with a fairly neutral sans-serif (think Helvetica) or the system font stack (`-apple-system, Segoe UI, Roboto, Noto Sans, Ubuntu, Cantarell, Helvetica Neue`).
  - **IF** screening typefaces in a directory → **THEN** **ignore typefaces with fewer than 5 weights** (filter by **10+ styles** when italic variations are counted) as a general craft heuristic, not an absolute rule.
  - **IF** picking a typeface for UI and body text → **THEN** **avoid condensed typefaces with low `x-height`** (short lowercase letters); fonts meant for small sizes have taller lowercase letters and wider letter-spacing.
  - **IF** still undecided (especially for a non-neutral face such as a serif with personality) → **THEN** narrow the field by popularity in font directories, or inspect the typefaces used by well-designed sites you admire.
- **Anti-pattern:** Selecting 1–2 weight display fonts or narrow, low-x-height condensed fonts for dense forms, tables, and body text.
- **Audit check:** Does the selected UI typeface offer 5+ weights (10+ styles with italics) and avoid condensed/low-x-height geometry for body copy? (`Yes`/`No`)

### TYPE-03: Ban Small Low-Contrast Type and Fixed Non-Resizable Fonts `[DMMT-C12-01, DMMT-C13-01]`
- **IF** styling body text, captions, helper text, or metadata **→ THEN** never combine small font sizes with low-contrast colors (e.g., light grey micro-copy), and move beyond fixed-size fonts (use `rem`) so pages respond cleanly when users increase browser Text Size—not only full-page Zoom. Increasing Text Size is a three-second accessibility test most sites still fail.
- **Anti-pattern:** Light gray micro-copy on white backgrounds or rigid pixel typography that breaks or ignores browser text-size adjustments.
- **When NOT to apply:** Large low-contrast display text or small high-contrast labels are less severe than small low-contrast text, though still best minimized.

## Line Geometry and Alignment

### TYPE-04: Align Mixed Font Sizes on the Same Line by `baseline` `[RUI-C04-02]`

- **Trigger:** Placing text of different sizes horizontally on the same row (e.g., card title + inline action link, or `$450` + `USD/NIGHT`).
- **Rule (IF → THEN):** **IF** two or more text elements of different font sizes share a horizontal row → **THEN** align them along their typographic **`baseline`** (`align-items: baseline`) rather than vertically centering them.
- **Anti-pattern:** Using `align-items: center` on a large metric beside a smaller unit or link, leaving the smaller text hovering awkwardly off the reading floor (most obvious when elements sit close together).
- **Contrast (Bad → Good):**
  - *Bad:* `display: flex; align-items: center;` on `$450` + `USD/NIGHT`.
  - *Good:* `display: flex; align-items: baseline;` anchoring both texts cleanly to one baseline.
- **Audit check:** Are all mixed-size inline text pairs aligned on their `baseline` instead of centered vertically? (`Yes`/`No`)

### TYPE-05: Scale `line-height` Proportionally to Width and Inversely to Size `[RUI-C04-03]`

- **Trigger:** Setting `line-height` on narrow vs. wide paragraphs, small UI captions, and multi-line display headings.
- **Rule (IF → THEN):**
  - **Proportional to line width:** **IF** lines are narrow → **THEN** use tighter `line-height` (`~1.5`); **IF** lines are wide → **THEN** increase `line-height` (up to `2`) so eyes reliably locate the start of the next line on long return sweeps.
  - **Inversely proportional to font size:** **IF** text is small → **THEN** use taller `line-height` for easy line tracking; **IF** text is a large multi-line headline → **THEN** tighten `line-height` down toward `1` so stacked headline lines stay visually unified.
- **Anti-pattern:** Applying one global `line-height: 1.5` across wide body paragraphs, small helper text, and `48px` multi-line headlines.
- **Audit check:** Does `line-height` increase (`1.5`→`2`) for wider/smaller text blocks and tighten (toward `1`) for large headlines? (`Yes`/`No`)

### TYPE-11: Keep Line Length Between 45 and 75 Characters `[RUI-C04-09]`

- **Trigger:** Setting the width of paragraphs, article bodies, help text, or any multi-line prose.
- **Rule (IF → THEN):**
  - **IF** styling paragraphs → **THEN** size them for the reading experience, not the layout: aim for **45–75 characters per line**. On the web, a width of **`20`–`35em`** gets you in the right ballpark (here `em` is the right unit, because it tracks the current font size).
  - **IF** the content area must be wider to fit images or large components → **THEN** still cap the paragraph width; different widths in the same content area look more polished.
- **Anti-pattern:** Letting body text stretch to the full width of a wide container.
- **Trade-off:** Going a bit past 75 characters can work, but it is risky territory; stay within 45–75 to play it safe.
- **Audit check:** Do all prose blocks stay within roughly 45–75 characters per line, even inside wide content areas? (`Yes`/`No`)

### TYPE-06: Align Text, Table Numbers, and Justified Copy for Readability `[RUI-C04-05]`

- **Trigger:** Setting `text-align` on headings, marketing/UI copy blocks, numeric data table columns, or formal editorial layouts.
- **Rule (IF → THEN):**
  - **Default:** align UI and body copy with the reading direction (left-aligned for LTR languages).
  - **Centered text:** restrict centering to headlines or short standalone blocks of **2–3 lines max**; if copy exceeds 3 lines, left-align it—or shorten the copy if paired centered blocks must remain centered together.
  - **Numeric table columns:** **right-align** all numbers so decimal points stack vertically for rapid scanning and comparison.
  - **Justified text:** **IF** justifying editorial text for a formal print aesthetic → **THEN** enable **hyphenation** (`hyphens: auto`) to prevent awkward whitespace rivers between words.
- **Anti-pattern:** Centering 4+ line descriptions, left-aligning currency/percentage columns in tables, or justifying paragraphs without hyphenation.
- **When NOT to apply / Trade-off:** Left-aligned text remains equally effective even in formal editorial layouts where hyphenated justification is acceptable.
- **Audit check:** Are centered blocks capped at 2–3 lines, numeric table columns right-aligned, and any justified paragraphs hyphenated? (`Yes`/`No`)

### TYPE-07: Preserve Default `letter-spacing`, Widen All-Caps, and Tighten Headlines `[RUI-C04-06, RUI-C04-08]`

- **Trigger:** Styling normal body copy, `ALL CAPS` badges/labels, or using a body typeface at headline scale.
- **Rule (IF → THEN):**
  - **IF** styling normal-case UI/body copy → **THEN** trust the font designer and preserve default `letter-spacing`.
  - **IF** styling text in **`ALL CAPS`** (`text-transform: uppercase`) → **THEN** **increase `letter-spacing`** to compensate for the absence of ascenders/descenders and improve legibility.
  - **IF** using a body typeface at large **headline** scale → **THEN** slightly **decrease (tighten) `letter-spacing`**; never force a headline typeface into small body copy even by increasing `letter-spacing`.
- **Anti-pattern:** Tightly packed uppercase labels/badges, arbitrary tracking changes on body prose, or display/headline fonts forced down to `12px`–`14px`.
- **Audit check:** Does body text keep default tracking, all-caps text widen tracking, and body fonts at headline sizes tighten tracking without using display fonts for small UI copy? (`Yes`/`No`)

## Scannable Text and Links

### TYPE-08: Anchor Headings and Differentiate Hierarchy Levels `[DMMT-C03-04]`
- **IF** presenting text-heavy pages, settings, or documentation **→ THEN** insert descriptive headings more frequently than feels necessary so they act as an inline outline.
- **IF** using multiple heading levels (`<h1>`, `<h2>`, `<h3>`) **→ THEN** make level differences obvious and impossible to miss, by making each higher level larger or by leaving more space above it.
- **IF** setting vertical margins on headings **→ THEN** always place a heading noticeably closer to the content it introduces than to the preceding block (larger top margin than bottom margin, never equal).
- **Anti-pattern:** Floating headings equidistant between paragraphs, or styling `<h2>` and `<h3>` nearly identically so hierarchy blurs.

### TYPE-09: Break Prose Into Short Paragraphs, Spaced Lists, and Moderated Bold `[DMMT-C03-05]`
- **IF** a paragraph is long **→ THEN** split it into shorter paragraphs (even single-sentence paragraphs are fine online); there is almost always a reasonable place to break it in two.
- **IF** a paragraph contains a series of items separated by commas or semicolons **→ THEN** convert it into a bulleted list with a small amount of extra vertical space between items.
- **IF** highlighting scannable concepts inside prose **→ THEN** bold key terms where they first appear, sparingly, so scanning eyes catch them immediately.
- **Anti-pattern:** Long "walls of words", tightly packed bullet lists with zero extra gap between items, or over-bolding entire sentences until emphasis disappears.
- **When NOT to apply:** Do not bold key terms that are already styled as text links.

### TYPE-10: Calibrate Link Emphasis to Interface Density and Flow Priority `[RUI-C04-04]`

- **Trigger:** Styling links inside editorial paragraphs, dense link-heavy views (tables, dashboards, feeds), or ancillary metadata.
- **Rule (IF → THEN):**
  - **IF** a link sits inside mostly non-clickable prose → **THEN** give it unmistakable interactive emphasis.
  - **IF** the interface is dense with clickable items → **THEN** avoid loud colored underlines on every item and use subtle emphasis such as heavier `font-weight` or darker text color.
  - **IF** a link is ancillary and outside the primary user path → **THEN** leave it unemphasized by default and reveal an underline or color shift **only on `:hover`**.
- **Anti-pattern:** Coloring and underlining every author name, category, and timestamp bright blue in a dashboard, competing with primary actions.
- **When NOT to apply:** Touch screens have no hover, so a hover-only reveal leaves the link undiscoverable there; on touch and responsive layouts, give ancillary links a subtle static cue (weight or color) instead.
- **Audit check:** Are loud link styles confined to inline prose, while dense UI views use subtle weight/color and ancillary links highlight only on `:hover` (with a static cue on touch)? (`Yes`/`No`)

## Quick-Reference: CSS Typography Patterns

```css
/* Baseline alignment for mixed inline text sizes */
.price-row { display: flex; align-items: baseline; }

/* Line-height: tight large headline, 1.5 narrow body, up to 2 for wide body */
.headline-lg { font-size: 3rem; line-height: 1; }
.body-narrow { line-height: 1.5; }
.body-wide   { line-height: 2; }

/* Line length: 20–35em ≈ 45–75 characters */
.prose { max-width: 30em; }

.table-num { text-align: right; }
```

## Quick-Reference: Typography Geometry Matrix

| Context | Unit / Alignment | `line-height` | `letter-spacing` |
| :--- | :--- | :--- | :--- |
| **Narrow body text** | `px`/`rem`, left-aligned | `~1.5` | Default |
| **Wide / small body text** | `px`/`rem`, left-aligned | Up to `~2` | Default |
| **Large multi-line headline** | `px`/`rem`, left or centered (`<= 3` lines) | Down toward `1` | Slightly tighter (if body font) |
| **All-caps label / badge** | `px`/`rem`, `baseline` if inline | — | Increased (wider) |
| **Numeric table column** | `px`/`rem`, **right-aligned** | — | Default |
| **Paragraph width** | `20`–`35em` (≈ 45–75 characters) | Proportional to width | Default |

## Domain Audit Checklist
- [ ] All font sizes belong to a non-linear `px`/`rem` scale (preferably `rem`) with zero `em` scale tokens.
- [ ] UI typefaces offer 5+ weights (10+ styles) and avoid condensed, low-x-height body styles.
- [ ] Zero small low-contrast text; typography scales cleanly with browser Text Size.
- [ ] Mixed-size inline texts align on `baseline`.
- [ ] `line-height` scales up for wide/small text and tightens toward `1` for large headlines.
- [ ] Paragraphs stay within roughly 45–75 characters per line, even in wide content areas.
- [ ] Centered copy is capped at 2–3 lines, numeric table columns are right-aligned, justified text is hyphenated, and all-caps text widens `letter-spacing`.
- [ ] Headings sit closer to the content they introduce than to the preceding block, and heading levels are clearly distinct.
- [ ] Prose is broken into short paragraphs and spaced lists, with bold reserved for key terms.
- [ ] Link styling matches screen density (prose loud, dense subtle, ancillary `:hover` only, with a static cue on touch).

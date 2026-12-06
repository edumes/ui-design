# Color and Contrast

Read this reference when defining design-system color tokens, building multi-shade palettes, tuning grey temperature, HSL saturation, or hue, checking WCAG contrast, styling text on colored surfaces, toning down over-dominant badges and alerts, or encoding meaning with color.

## Palette Construction

### COLOR-01: Ditch Hex and RGB for HSL `[RUI-C05-01]`

- **Trigger:** Choosing, adjusting, or systematizing UI colors in CSS or design tokens.
- **Rule (IF → THEN):** **IF** authoring or tuning UI color shades → **THEN** work in **HSL** (`hue`, `saturation`, `lightness`) instead of Hex or RGB so visually related shades stay intuitive and traceable in code:
  - **Hue (`0°`–`360°`):** position on the color wheel (`0°` = red, `120°` = green, `240°` = blue); defines color family.
  - **Saturation (`0%`–`100%`):** vividness (`0%` = pure grey where hue has no effect; `100%` = maximum intensity).
  - **Lightness (`0%`–`100%`):** proximity to black or white (`0%` = pure black, `50%` = pure hue, `100%` = pure white).
- **Anti-pattern:** Guessing lighter/darker tints by editing opaque Hex strings (`#173F5F` → `#20639B`) or raw RGB channels where related shades share no obvious numerical link.
- **Note:** Don't confuse HSL with HSB (common in design software): HSB brightness is not HSL lightness, and browsers only understand HSL.
- **Audit check:** Are palette tokens and shade adjustments authored and reasoned about in HSL rather than Hex/RGB guesswork? (`Yes`/`No`)

### COLOR-02: Build a Complete Multi-Shade Palette, Not 5 Hex Codes `[RUI-C05-04, RUI-C05-06]`

- **Trigger:** Setting up the color palette for a real web application or complex dashboard.
- **Rule (IF → THEN):** **IF** creating an application color palette → **THEN** organize it into three categories with real tonal depth instead of 5 isolated swatches:
  1. **Greys (`8`–`10` shades):** text, backgrounds, panels, borders, and form controls are predominantly grey; avoid pure black (`#000`) and anchor the darkest step on a very dark grey.
  2. **Primary / brand color(s):** `5`–`10` curated shades for primary actions, active states, and key accents.
  3. **Accent / semantic colors:** multiple shades per semantic state (warning yellow, positive green, destructive red) plus up to `10` distinct hues (`5`–`10` shades each) in complex UIs requiring multi-item categorization (charts, calendars, project tags).
- **Anti-pattern:** Starting a real system with 5 single hex codes or only 3–4 greys, forcing constant ad-hoc picks between shade #2 and shade #3.
- **Audit check:** Does the palette organize 8–10 greys (no pure black) plus 5–10 curated shades per primary and semantic/accent hue? (`Yes`/`No`)

### COLOR-03: Define Shades Up Front Using the 9-Step (`100`–`900`) Anchor Workflow `[RUI-C05-06]`

- **Trigger:** Generating lighter and darker shades for any color family in the design system.
- **Rule (IF → THEN):**
  - **IF** you need lighter or darker variations of a color → **THEN** define a fixed shade ramp up front and **NEVER** call dynamic preprocessor functions (`lighten()` / `darken()`) on the fly.
  - **IF** constructing a 9-shade ramp (`100` lightest → `900` darkest; at least 5 shades, closer to 10 to avoid feeling constrained) → **THEN** pick shades visually in four steps:
    1. Pick the **base (`500`)** shade in a real primary context (such as a solid button background). There is no rule like "start at 50% lightness"; rely on your eyes.
    2. Pick the **darkest (`900`)** shade (validated as dark text) and **lightest (`100`)** shade (validated as a subtle tinted alert background), matching the base hue and adjusting saturation and lightness.
    3. Pick midpoints **`700`** and **`300`** as balanced visual compromises between their neighbors.
    4. Fill the remaining four gaps (**`800`, `600`, `400`, `200`**) using the same midpoint compromise method.
  - **IF** building the grey ramp → **THEN** use the same process from the edges: darkest grey = the darkest text color in the project; lightest grey = a subtle off-white background.
  - **IF** a shade looks off once used in real designs → **THEN** tweak it (trust your eyes, not the numbers), but avoid adding new shades often; an unlimited palette is no system at all.
- **Anti-pattern:** Calling `lighten()`/`darken()` across stylesheets and accumulating 35 nearly indistinguishable variations of blue.
- **Audit check:** Are all tints and shades selected from pre-defined curated ramps (`100`–`900`) with zero runtime `lighten()`/`darken()` calls? (`Yes`/`No`)

### COLOR-04: Compensate Extreme Lightness and Shape Grey Temperature with Saturation `[RUI-C05-02, RUI-C05-05, RUI-C05-07]`

- **Trigger:** Tuning the light (`100`–`200`) and dark (`800`–`900`) ends of any HSL ramp, or calibrating neutral greys to brand tone.
- **Rule (IF → THEN):**
  - **IF** deriving very light shades (near `100%` lightness) or very dark shades (near `0%` lightness) in HSL → **THEN** **increase `saturation`** as `lightness` moves away from `50%`, because extreme lightness weakens perceived vibrancy and makes constant-saturation tints look washed out.
  - **IF** you need a lighter or darker shade without losing intensity (or saturation is already at `100%`) → **THEN** use perceived brightness and **rotate the hue**: toward the nearest bright hue (`60°`, `180°`, `300°`) to lighten, toward the nearest dark hue (`0°`, `120°`, `240°`) to darken. Rotate no more than **`20`–`30°`**, or it reads as a different color. Example: shift a yellow ramp toward orange as it darkens so dark shades feel warm instead of brown. Hue rotation and lightness changes can be combined.
  - **IF** calibrating neutral greys to match product temperature → **THEN** intentionally saturate your greys:
    - Add **blue** hue for **cool** greys; add **yellow or orange** hue for **warm** greys.
    - Apply subtle saturation for a gentle temperature tilt, or higher saturation for a pronounced temperature lean.
    - Raise grey saturation slightly at the lightest and darkest ends too so extremes stay cohesive.
- **Anti-pattern:** Holding a flat saturation percentage across an entire lightness scale (producing dull pale surfaces and muddy dark headers) or leaving greys uncalibrated against product temperature.
- **Audit check:** Does HSL saturation increase away from `50%` lightness at extreme shades, and is grey saturation calibrated for cool/warm temperature? (`Yes`/`No`)

## Text on Color and Contrast

### COLOR-05: Never Use Neutral Grey Text on Colored Backgrounds `[RUI-C02-09]`

- **Trigger:** De-emphasizing secondary or supporting copy placed on a colored panel, card, banner, or header.
- **Rule (IF → THEN):** **IF** softening secondary text on a colored background → **THEN** do **NOT** use neutral grey (`S = 0%`, e.g., `hsl(0, 0%, 78%)`); instead reduce contrast by hand-picking a color with the **same hue as the background**, adjusting saturation and lightness until it looks right.
- **IF** tempted to use white text with reduced opacity → **THEN** don't: it looks dull, washed out, or disabled, and over images or patterns the background shows through the text.
- **Anti-pattern:** Placing flat desaturated grey subtitles directly over teal, blue, or indigo panels below white titles, creating muddy visual clash.
- **Contrast (Bad → Good):**
  - *Bad:* White heading + neutral grey `hsl(0, 0%, 78%)` subtitle on teal card.
  - *Good:* White heading + lighter hue-matched teal subtitle receding smoothly into the surface.
- **Audit check:** Does all secondary text on colored backgrounds tint toward the surface hue rather than using neutral grey (`S = 0%`)? (`Yes`/`No`)

### COLOR-06: Enforce WCAG Contrast and Flip Contrast to Protect Hierarchy `[RUI-C05-03]`

- **Trigger:** Validating accessibility on any text/background pair, or styling colored badges, pills, tags, and soft alerts.
- **Rule (IF → THEN):**
  - **IF** pairing text with any background → **THEN** meet WCAG contrast minimums:
    - Normal text (under `~18px`): **`>= 4.5:1`**.
    - Large text: **`>= 3:1`**.
  - **IF** a supporting colored element (badge, status tag, soft alert) using white text requires a dark background to pass `4.5:1`—causing it to dominate the page hierarchy → **THEN** **flip the contrast**: pair **dark colored text (`800`–`900`)** with a **light colored background (`100`)** of the same hue family.
  - **IF** colored secondary text sits on a dark colored panel and adjusting lightness/saturation only passes by approaching pure white → **THEN** rotate the text hue toward a brighter hue (cyan, magenta, or yellow) to gain contrast while staying colorful.
- **Anti-pattern:** Failing `4.5:1` / `3:1` contrast ratios, OR plastering dark saturated pills with white text across tables/cards so secondary statuses shout louder than primary CTAs.
- **Contrast (Bad → Good):**
  - *Bad:* White text on dark solid green/amber/red status pills overpowering primary buttons.
  - *Good:* Dark green/amber/red text (`800`–`900`) on light green/amber/red fill (`100`) passing `4.5:1` while staying calm.
- **Audit check:** Do all text pairs pass `4.5:1` (`< ~18px`) or `3:1` (large), and do non-protagonist colored elements flip to dark text on light fills when dark fills disrupt hierarchy? (`Yes`/`No`)

### COLOR-07: Never Rely on Color Alone `[RUI-C05-08]`

- **Trigger:** Using color to encode meaning: positive/negative trends, statuses, errors, chart series, calendar categories.
- **Rule (IF → THEN):**
  - **IF** color carries information (e.g., green up / red down on metric cards) → **THEN** also communicate it another way, such as an icon indicating a positive or negative change, so red-green colorblind users can read it.
  - **IF** many series must be told apart (e.g., graph lines) → **THEN** rely on contrast (light vs. dark) rather than only on distinct hues; telling light from dark is much easier for colorblind users than telling two hues apart.
- **Anti-pattern:** Metric cards whose only signal of improvement or decline is green vs. red text.
- **Audit check:** Does every piece of color-coded information have a second, non-color cue (icon, label, or contrast difference)? (`Yes`/`No`)

## Quick-Reference: CSS Color Token Pattern

```css
:root {
  /* Cool grey tokens (blue hue, no pure black, slightly higher S at extremes) */
  --grey-900: hsl(212, 24%, 14%);
  --grey-600: hsl(212, 14%, 42%);
  --grey-100: hsl(212, 24%, 96%);

  /* Flipped-contrast status badge (calm hierarchy, >= 4.5:1 contrast) */
  --success-bg:   hsl(152, 68%, 92%);
  --success-text: hsl(152, 65%, 22%);
}
```

## Quick-Reference: 9-Shade Anchor Map `[RUI-C05-03, RUI-C05-06]`

| Token | Construction Order | Typical UI Role |
| :--- | :--- | :--- |
| `500` | Step 1 (Base) | Solid primary button fill, primary accent |
| `900` | Step 2 (Dark anchor) | High-contrast dark text (`>= 4.5:1` on `100`/white) |
| `100` | Step 2 (Light anchor) | Soft tinted alert / flipped-contrast badge background |
| `700` / `300` | Step 3 (Midpoints) | Balanced compromises between their neighbors |
| `800, 600, 400, 200` | Step 4 (Gap fills) | Fine tonal hierarchy without off-scale picks |

## Domain Audit Checklist
- [ ] Colors are authored in HSL across 8–10 greys (no pure black) and curated `100`–`900` color ramps.
- [ ] Zero dynamic `lighten()` / `darken()` shade generators are used.
- [ ] Saturation rises away from `50%` lightness, and greys carry deliberate cool (blue) or warm (yellow/orange) saturation.
- [ ] Secondary text over colored fills avoids neutral grey (`S = 0%`).
- [ ] All text meets `4.5:1` / `3:1` WCAG contrast, using flipped contrast for calm badges and alerts.
- [ ] No information is conveyed by color alone.

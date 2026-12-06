# Depth, Media, and Polish

Read this reference during visual polish when simulating light and elevation shadows, adding flat depth or overlapping layers, handling photos, text over images, screenshots/icons/favicons, or user-uploaded images, designing empty states, reducing border clutter, adding accent borders, decorating backgrounds, or upgrading default UI controls.

## Light and Elevation

### DEPTH-01: Simulate Light from Above (Raised & Inset) Without Photorealism `[RUI-C06-01, RUI-C06-04]`

- **Trigger:** Styling elements meant to feel raised off the surface (buttons, raised panels) or recessed into the surface (`well`, text `input`, `checkbox`).
- **Rule (IF → THEN):** Assume light comes from above and the viewer looks slightly downward:
  - **IF** styling a **raised** flat-edged element → **THEN** reveal a little of the illuminated top edge and hide the bottom edge:
    1. Make the top edge slightly lighter than the face (a top border or an `inset box-shadow` with a slight vertical offset), hand-picking the lighter color instead of overlaying semi-transparent white, which sucks out saturation.
    2. Add a small dark `box-shadow` with a slight vertical offset so it shows only below the element, keeping it sharp with a tight `blur-radius` (a couple of pixels).
  - **IF** styling an **inset / recessed** element (`well`, `input`, `checkbox`) → **THEN**:
    1. Lighten the visible sky-facing bottom lip via a subtle light `border-bottom` or negative vertical offset `inset box-shadow`.
    2. Add a small dark `inset box-shadow` with a slight positive vertical offset at the top so overhead surface blocks light without poking through at the bottom.
- **Anti-pattern:** Wide blurry shadows on short contact edges, inverted light/shadow direction on inputs, or over-engineered photorealistic effects that clutter UI clarity.
- **When NOT to apply:** Stop once subtle physical cues establish depth—never chase photorealism at the expense of clean scannability.
- **Audit check:** Do raised and inset components consistently emulate light from above with tight contact blur and zero photorealistic clutter? (`Yes`/`No`)

### DEPTH-02: Map Shadows to a ~5-Level Z-Axis Elevation Scale and Interaction States `[RUI-C06-02, RUI-C06-03]`

- **Trigger:** Defining `box-shadow` tokens, assigning elevation to components, or styling drag-and-drop and active button states.
- **Rule (IF → THEN):**
  - **IF** building a shadow system → **THEN** define a fixed scale of **~5 elevation levels** (design the smallest and largest shadows first, then fill intermediate steps roughly linearly).
  - **IF** assigning a shadow to a component → **THEN** match its virtual **z-axis closeness** (closer = larger shadow + wider blur = more attention):
    - **Small (tight blur):** slightly raised elements noticed without dominating (e.g., buttons).
    - **Medium:** floating elements sitting above the base UI (e.g., dropdowns).
    - **Large (wide blur):** foreground elements commanding full attention (e.g., modal dialogs).
  - **IF** styling interactive states → **THEN** increase shadow elevation when an item is grabbed in `drag-and-drop`, and reduce or remove shadow when a raised button is pressed (`:active`).
  - **IF** a single shadow can't be both soft and well defined → **THEN** combine **two shadows**: a larger, softer one (considerable vertical offset, large blur) simulating the cast shadow of a direct light, plus a tighter, darker one (small offset, small blur) simulating the area underneath where even ambient light can't reach. Make the tight shadow quite distinct at the lowest elevation and fade it to almost (or completely) invisible at the highest.
- **Anti-pattern:** Authoring ad-hoc one-off shadows per component, putting modal-sized shadows on low-priority cards, or keeping static shadows during drag/press actions.
- **Audit check:** Are all shadows selected from a fixed ~5-step z-axis scale with interactive elevation shifts on drag and press, and do two-part shadows lose their tight component as elevation rises? (`Yes`/`No`)

### DEPTH-03: Create Depth in Flat Designs and Overlap Layers Deliberately `[RUI-C06-05]`

- **Trigger:** Building depth without blurred drop shadows (flat design) or adding layered separation across page sections and media widgets.
- **Rule (IF → THEN):**
  - **IF** designing flat surfaces without blurred shadows → **THEN** make closer elements lighter and recessed elements darker, OR use short vertically offset solid shadows with **zero `blur-radius`**.
  - **IF** adding multi-layer depth across page sections or components → **THEN** **overlap elements** across boundaries: offset a card across the transition between two background colors, let an element extend taller than its parent on both sides, or overlap controls onto media containers (e.g., carousel controls).
  - **IF** overlapping images → **THEN** give each image an "invisible border" matching the background color so there is always a small gap and the images never clash.
- **Anti-pattern:** Trapping every card rigidly inside flat non-overlapping boxes when a clean cross-boundary overlap or flat lightness shift would add clear layering.
- **Audit check:** Where blurred shadows are omitted or multi-layer depth is needed, are flat lightness shifts, zero-blur shadows, or clean cross-boundary overlaps applied? (`Yes`/`No`)

## Media Assets

### DEPTH-04: Respect Intended Asset Scale and Frame User-Uploaded Images `[RUI-C07-01, RUI-C07-02, RUI-C07-03, RUI-C07-04]`

- **Trigger:** Embedding product screenshots, icons/favicons, photography with overlaid text, or user-uploaded avatars/product photos.
- **Rule (IF → THEN):**
  - **IF** showcasing an app screenshot in limited space → **THEN** **NEVER** shrink a full desktop screenshot by ~70% (turning `16px` text into illegible `4px` text). Choose one:
    1. Capture at a **smaller viewport** (e.g., tablet layout) and give it generous space.
    2. Use a **partial crop** of the relevant feature area at readable scale.
    3. Draw a **simplified UI illustration** stripping micro-details and replacing tiny text with simple lines.
  - **IF** a large space needs an icon but you only have small icons (drawn at `16`–`24px`) → **THEN** do **NOT** blow them up to 3–4× (they look chunky and lack detail); keep the icon near its intended size and enclose it in a shape with a background color to fill the space.
  - **IF** an icon or logo must be shown much smaller than it was drawn (e.g., a `128px` logo as a `16px` favicon) → **THEN** redraw a **super-simplified version** at the target size instead of letting the browser shrink it to mush.
  - **IF** the design needs photography → **THEN** hire a professional photographer for specific needs or use high-quality stock for generic ones; never design around placeholder images expecting to swap in smartphone photos later.
  - **IF** placing text over a dynamic background photo → **THEN** reduce the image's dynamics so contrast is consistent, using one or more of:
    1. A semi-transparent **overlay** (black for light text, white for dark text).
    2. **Lower the image contrast**, adjusting brightness to compensate.
    3. **Colorize** the image: lower contrast, desaturate, then add a solid fill with the `multiply` blend mode.
    4. A subtle **text shadow** with a large blur and no offset (a glow, not a shadow), combined with a smaller overall contrast reduction.
  - **IF** displaying **user-uploaded images** → **THEN**:
    1. Control shape and size: center them inside fixed containers and crop what doesn't fit (e.g., background image with `background-size: cover`) instead of rendering intrinsic aspect ratios.
    2. Prevent background bleed (image background similar to the UI) with a subtle **`inset box-shadow`**—or a **semi-transparent inner border** if an inset look is unwanted—instead of a solid border, which often clashes with the image colors.
- **Anti-pattern:** Scaled-down unreadable desktop screenshots, mushy `16px` favicons from detailed logos, chunky blown-up `16px` icons, headlines lost in the light or dark areas of a hero photo, or harsh solid borders clashing with user photos.
- **Audit check:** Are screenshots legible without shrinking full desktop views, icons/favicons sized for their intended scale, text over photos consistently readable, and user uploads cropped into fixed containers and framed with `inset box-shadow` or translucent inner borders? (`Yes`/`No`)

## Finishing Touches

### DEPTH-05: Reduce Border Clutter and Apply Targeted Accent Borders `[RUI-C08-01, RUI-C08-03]`

- **Trigger:** Auditing busy line-heavy layouts or polishing plain functional screens that lack photography/illustrations.
- **Rule (IF → THEN):**
  - **IF** separating adjacent areas or groups → **THEN** before reaching for a border, try a **`box-shadow`** (works best when the element's color differs from the background), **two slightly different background colors**, or **extra spacing**.
  - **IF** two adjacent blocks already have distinct background colors **AND** a border between them → **THEN** **remove the border**.
  - **IF** a clean functional UI lacks photos/illustrations and feels visually bland → **THEN** add **colored accent borders** across the top of a card, on active nav items, along the side of an alert, as a short accent under a headline, or across the top of the layout.
- **Trade-off (Borders):** Remove borders whenever a shadow, background contrast, or spacing suffices. If a soft border must stay but looks too faint, increase its width (e.g., `1px` → `2px`) instead of darkening it `[RUI-C02-06]`.
- **Anti-pattern:** Keeping divider lines between two already-contrasted fills or boxing every sub-section when extra whitespace cleanly separates groups.
- **Audit check:** Were redundant borders between distinct fills removed, and are any colored borders placed intentionally as focused accents? (`Yes`/`No`)

### DEPTH-06: Prioritize Empty States `[RUI-C08-02]`

- **Trigger:** Designing any list, table, feed, dashboard, or module that starts empty before user-generated data exists.
- **Rule (IF → THEN):** **IF** a screen depends on user-generated content → **THEN** design the empty state as a primary experience:
  1. Include an engaging **image or illustration** to capture attention.
  2. **Emphasize the primary CTA** guiding the user to create their first record.
  3. **Hide inactive supporting UI** (tabs, filters, bulk toolbars) that does nothing until content is created.
- **Anti-pattern:** Rendering empty table columns, filters, and tabs above a dry `"No items found"` line as a new user's first encounter with a feature.
- **Audit check:** Does the empty state show an engaging visual, highlight the creation CTA, and hide inactive controls until content exists? (`Yes`/`No`)

### DEPTH-07: Supercharge Defaults and Rethink Standard Controls `[RUI-C08-04]`

- **Trigger:** Polishing lists, testimonials, links, form checkboxes/radios, dropdown menus, data tables, or prominent radio selections.
- **Rule (IF → THEN):**
  - **IF** plain default elements feel bland → **THEN** upgrade existing elements without adding clutter: replace plain bullets with contextual **icons** (checkmarks, arrows, or topic icons like a padlock for security); promote testimonial quotation marks by enlarging and tinting them; style key links deliberately (weight/color or thick partial-overlap underline); and style **custom checkboxes/radio buttons** using brand colors for selected states.
  - **IF** designing **dropdowns, tables, or major radio groups** → **THEN** question rigid defaults:
    - **Dropdowns:** treat as floating boxes—organize into sections, multiple columns, supporting text, and colored icons.
    - **Tables:** **IF** a column does not need to be independently sortable → **THEN** combine it with a related column for stronger cell hierarchy, and enrich cells with images or color where meaningful.
    - **Radio buttons:** **IF** the choice is an important part of the UI → **THEN** replace plain radio stacks with **selectable cards**.
- **Anti-pattern:** Leaving browser-default checkboxes/radios on branded forms, flat link-only dropdowns, split non-sortable table columns, or tiny radio circles for key plan/option choices.
- **When NOT to apply:** Never merge table columns when the secondary column must remain independently sortable.
- **Audit check:** Were plain defaults upgraded where appropriate, and were dropdowns, non-sortable table columns, and prominent radio groups evaluated for richer structures? (`Yes`/`No`)

### DEPTH-08: Decorate Plain Backgrounds Without Hurting Readability `[RUI-C08-05]`

- **Trigger:** A design with good hierarchy, spacing, and typography still feels plain or monotonous.
- **Rule (IF → THEN):** **IF** a page or panel feels flat → **THEN** add interest to a few backgrounds without altering the design:
  1. **Change the background color** to emphasize an individual panel or distinguish entire page sections; for more energy, use a slight gradient between two hues no more than about **`30°`** apart.
  2. **Add a subtle repeating pattern**, across the whole background or along a single edge.
  3. **Add a simple shape or illustration** in a specific position (geometric shapes, a chunk of a pattern, a simplified map).
  - In every case, keep the contrast between background and decoration **low** so nothing interferes with the content.
- **Anti-pattern:** High-contrast patterns or illustrations competing with text, or gradients spanning clashing hues.
- **Audit check:** Is any background decoration low-contrast, sparing, and limited to gradients of hues within `~30°`? (`Yes`/`No`)

## Quick-Reference: CSS Depth & Media Snippets

```css
/* Inset input / well (light from above: dark top inset + light bottom lip) */
.input-inset {
  box-shadow: inset 0 2px 3px hsla(0, 0%, 0%, 0.1), 0 1px 0 hsla(0, 0%, 100%, 0.8);
}

/* Prevent background bleed on user-uploaded photos */
.user-avatar-frame {
  box-shadow: inset 0 0 0 1px hsla(0, 0%, 0%, 0.1);
}
```

## Quick-Reference: Elevation & Asset Rules

| Element | Recommended Treatment | Avoid |
| :--- | :--- | :--- |
| **Buttons / Dropdowns / Modals** | Small / Medium / Large from ~5-step z-axis scale | Ad-hoc shadows or modal shadow on cards |
| **Dragged item / Pressed button** | Raise shadow on drag / shrink or remove on `:active` | Static shadows during interaction |
| **Screenshots in feature pages** | Tablet viewport, partial crop, or simplified UI art | 70% scaled-down desktop screenshot (`4px` text) |
| **Text over photos** | Overlay, lower image contrast, colorize, or soft text glow | Raw high-dynamic hero image under text |
| **Small icon in large space** | Keep icon near intended size inside a colored shape | Scaling a `16`–`24px` icon to 3–4× |
| **User-uploaded photos** | Fixed cropped container + subtle `inset box-shadow` or translucent inner border | Intrinsic aspect ratios, solid border, or unframed background bleed |

## Domain Audit Checklist
- [ ] Raised and inset lighting cues follow light-from-above with tight contact blur and zero photorealistic clutter.
- [ ] Shadows come from a fixed ~5-step z-axis scale with interactive drag/press shifts.
- [ ] Screenshots, icons, and favicons match intended display scale; text over photos has consistent contrast; user uploads sit in fixed cropped containers with `inset box-shadow` or translucent inner borders.
- [ ] Redundant borders between distinct background fills are removed; accent borders are targeted.
- [ ] Empty states display a visual, highlight the creation CTA, and hide inactive tabs/filters.
- [ ] Background decoration (color, gradient, pattern, shapes) stays low-contrast.

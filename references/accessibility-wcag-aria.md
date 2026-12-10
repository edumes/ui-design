# Accessibility: WCAG 2.2 AA and ARIA Patterns

Read this reference when building or reviewing any interactive component (dialogs, menus, tabs, comboboxes, tables, toasts, forms), when verifying a screen before delivery, or when an audit must say whether a screen is accessible. It lists the WCAG 2.2 Level A/AA success criteria that most often fail in application UI, with the check to run, and the WAI-ARIA Authoring Practices (APG) keyboard contracts for common widgets.

This is the working floor for product UI, not a legal conformance audit. Any failure that blocks a task is a **Blocker** finding.

## Principles Before Criteria

1. **Native HTML first.** A `<button>`, `<a href>`, `<label>`, `<input type="checkbox">`, `<table>`, `<dialog>`, or `<select>` brings role, name, state, and keyboard behavior for free. Add ARIA only for what HTML cannot express. No ARIA is better than wrong ARIA.
2. **Do not break the component library.** Headless libraries (Radix, React Aria, Headless UI, Ark) already implement APG patterns. Wrapping their triggers in a `<div onClick>`, removing their focus rings, or replacing their `asChild` element with a non-focusable one breaks them.
3. **Every interactive thing has a name, a role, and a visible focus.** Icon-only buttons get an accessible name (`aria-label` or visually hidden text) that matches any tooltip.

## WCAG 2.2 Checklist for Application UI

| Criterion | Level | Check |
| :--- | :--- | :--- |
| 1.1.1 Non-text Content | A | Informative images and icon-only controls have text alternatives; decorative ones have `alt=""` or `aria-hidden="true"`. |
| 1.3.1 Info and Relationships | A | Headings are real headings in order; lists are lists; tables use `<th>` with `scope`; every input has a programmatic label; groups of radios/checkboxes use `<fieldset>` + `<legend>`; required state is programmatic (`required` / `aria-required`). |
| 1.3.5 Identify Input Purpose | AA | Personal-data fields carry the right `autocomplete` token (`name`, `email`, `tel`, `street-address`, `postal-code`, `cc-number`…). |
| 1.4.1 Use of Color | A | Status, errors, required fields, selected items, and chart series are not signaled by color alone: add text, icon, pattern, or weight. Links in body text differ by more than color (underline). |
| 1.4.3 Contrast (Minimum) | AA | Text ≥ `4.5:1`; large text (≥ `24px`, or ≥ `18.66px` bold) ≥ `3:1`. Includes placeholder text, disabled-looking-but-enabled text, text on badges, and text in both light and dark themes. |
| 1.4.4 Resize Text | AA | At 200% browser zoom nothing is clipped or overlapping; text sizes in `rem`. |
| 1.4.10 Reflow | AA | At 320 CSS px width (1280 px at 400% zoom) content reads without horizontal scrolling, except data tables, maps, and diagrams, which may scroll inside their own container. |
| 1.4.11 Non-text Contrast | AA | Input borders, checkbox/radio/switch outlines, focus indicators, icons that carry meaning, and chart lines reach `3:1` against adjacent colors. A borderless input on a white card usually fails. |
| 1.4.12 Text Spacing | AA | Layout survives users increasing line-height to 1.5, paragraph spacing to 2×, letter-spacing to 0.12em, word-spacing to 0.16em: no fixed heights on text containers. |
| 1.4.13 Content on Hover or Focus | AA | Tooltips and popovers that appear on hover/focus can be dismissed with Esc, can be hovered without vanishing, and stay until dismissed or no longer relevant. |
| 2.1.1 Keyboard / 2.1.2 No Keyboard Trap | A | Every action works with the keyboard alone; focus can always leave a component (except a modal, which releases focus on close). Drag-and-drop, row hover actions, and context menus have a keyboard path. |
| 2.2.1 Timing Adjustable | A | Toasts that carry information or actions do not disappear before the user can read and act on them (pause on hover/focus, or keep errors until dismissed). Session timeouts warn and allow extension. |
| 2.3.3 Animation from Interactions | AAA (recommended) | Respect `prefers-reduced-motion`: remove non-essential motion and parallax. |
| 2.4.1 Bypass Blocks | A | A skip link to `<main>`, plus landmarks (`header`, `nav`, `main`, `aside`). |
| 2.4.2 Page Titled | A | `document.title` names the page and the product, and changes on route change. |
| 2.4.3 Focus Order | A | Tab order follows the visual and logical order; dialogs move focus in and return it to the trigger on close. |
| 2.4.4 Link Purpose | A | Link text makes sense in context; no bare "click here"; repeated "Edit" links in rows get an accessible name with the row (`Edit invoice 1042`). |
| 2.4.6 Headings and Labels | AA | Headings and labels describe their topic or purpose. |
| 2.4.7 Focus Visible | AA | Every focusable element shows a visible focus indicator. Never `outline: none` without a replacement. |
| 2.4.11 Focus Not Obscured (Minimum) | AA | The focused element is not hidden by sticky headers, footers, cookie bars, or toasts (use `scroll-padding`). |
| 2.4.13 Focus Appearance | AAA (recommended) | Focus indicator at least a 2 CSS px perimeter with `3:1` change of contrast. |
| 2.5.3 Label in Name | A | The accessible name contains the visible label text, so voice-control users can say what they see. |
| 2.5.7 Dragging Movements | AA | Anything done by dragging (kanban cards, sliders, reordering, resizing) also works with single clicks or taps (move buttons, menus, inputs). |
| 2.5.8 Target Size (Minimum) | AA | Pointer targets at least `24×24` CSS px, or spaced so a 24 px circle around each does not overlap another. Prefer `44×44` on touch. Applies to icon buttons, table row actions, pagination, and chips' remove buttons. |
| 3.2.2 On Input | A | Changing a select, checkbox, or field does not navigate, submit, or move focus unexpectedly (filters that apply instantly are fine; page navigation on select change is not). |
| 3.2.6 Consistent Help | A | Help links, contact, or chat appear in the same relative place on every page that has them. |
| 3.3.1 Error Identification / 3.3.3 Error Suggestion | A / AA | Errors identify the field in text and suggest a correction when one is known. |
| 3.3.2 Labels or Instructions | A | Every input has a visible label; required fields and formats are stated before the user types. |
| 3.3.4 Error Prevention (Legal, Financial, Data) | AA | Submissions with legal or financial effect, or that delete user data, are reversible, checked, or confirmed with a review step. |
| 3.3.7 Redundant Entry | A | Do not ask again for information already given in the same process (prefill or offer "same as billing address"). |
| 3.3.8 Accessible Authentication (Minimum) | AA | Login does not depend on a cognitive test: allow paste and password managers in password and code fields; no puzzle CAPTCHAs without an alternative. |
| 4.1.2 Name, Role, Value | A | Custom controls expose role, name, and state (`aria-expanded`, `aria-selected`, `aria-checked`, `aria-pressed`, `aria-current`). |
| 4.1.3 Status Messages | AA | Status updates that do not take focus ("Saved", "3 results", "Upload failed") are announced via `role="status"` / `aria-live="polite"` or `role="alert"` for errors. |

## APG Keyboard Contracts for Common Widgets

| Widget | Must do |
| :--- | :--- |
| **Modal dialog** | `role="dialog"` + `aria-modal="true"` + `aria-labelledby` to its title; focus moves inside on open (first field, or the least destructive action for confirmations); Tab cycles inside; Esc closes; focus returns to the trigger. |
| **Alert dialog (destructive confirm)** | `role="alertdialog"`; initial focus on Cancel, not on the destructive action; title names the object ("Delete invoice 1042?"). |
| **Disclosure (show/hide, accordion)** | A `<button aria-expanded>` controls the region; Enter/Space toggle. |
| **Menu button (actions menu)** | Trigger has `aria-haspopup="menu"` + `aria-expanded`; arrow keys move between items; Esc closes and returns focus; typing a letter jumps. Do not use `role="menu"` for site navigation; use a list of links in `<nav>`. |
| **Tabs** | `role="tablist"`/`tab`/`tabpanel`; one tab in the Tab sequence (roving tabindex); Left/Right arrows move between tabs; Home/End jump. Tabs switch views in place; if they change the URL, they are navigation links styled as tabs. |
| **Combobox / autocomplete** | Input keeps focus while arrows move the active option (`aria-activedescendant`); Enter selects; Esc closes then clears; the number of results is announced. |
| **Listbox / select** | Arrow keys move, type-ahead jumps, Space/Enter selects; multi-select states selection programmatically. |
| **Switch** | `role="switch"` + `aria-checked`; the label says what is on, not "Enable"/"Disable" toggling text. Use for settings that apply immediately; use a checkbox inside forms that need Save. |
| **Data table** | A native `<table>` with `<caption>` or `aria-label`, `<th scope="col">`, sortable headers as buttons inside `<th>` with `aria-sort`. Use `role="grid"` only when cells are individually navigable/editable with arrow keys (spreadsheet-like). |
| **Tooltip** | Appears on hover and focus, dismisses on Esc, holds only plain text (no links or buttons; use a popover for interactive content), never carries information that is unavailable otherwise on touch. |
| **Toast / notification** | Polite live region; errors that need action do not auto-dismiss; never the only place an error appears; focus is not stolen. |
| **Breadcrumb** | `<nav aria-label="Breadcrumb">` with an ordered list; current page has `aria-current="page"` and is not a link. |
| **Pagination** | `<nav aria-label="Pagination">`; current page `aria-current="page"`; prev/next have names. |

## Verification Routine

Run before delivering any screen:
1. **Keyboard only:** unplug the mouse mentally. Tab through the whole screen; every action reachable, order logical, focus always visible and never hidden under sticky bars; dialogs trap and return focus; Esc closes overlays.
2. **Zoom and reflow:** 200% zoom on desktop; 320 px wide viewport. No clipped text, no lost actions.
3. **Contrast:** measure text and non-text pairs in light and dark themes, including hover, disabled-looking, placeholder, and badge colors.
4. **Names:** inspect the accessibility tree (browser devtools or a `read_page`/accessibility snapshot): every control has a sensible role and name; row actions are distinguishable ("Edit invoice 1042", not five "Edit").
5. **Motion:** with `prefers-reduced-motion: reduce`, nothing essential depends on animation.
6. **Automated scan:** run axe (or the project's a11y test) when available; it finds about a third of issues, so it complements, never replaces, steps 1–5.

## Sources
- W3C, *Web Content Accessibility Guidelines (WCAG) 2.2* and *Understanding WCAG 2.2* (w3.org/TR/WCAG22).
- W3C WAI, *ARIA Authoring Practices Guide* (w3.org/WAI/ARIA/apg).
- W3C, *Using ARIA* — the first rule of ARIA use.

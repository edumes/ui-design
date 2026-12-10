# Sign-up page audit (`index.html`)

**Screen type:** auth / sign-up form, used once by first-time visitors (comfortable density, lots of guidance).
**Primary task:** create an account. **Secondary:** choose a plan, sign in instead, confirm the email.
**Method:** code review plus screenshots at 1440×900 (light), 390×844 (mobile) and 1024×800 (dark), Nielsen heuristics, WCAG 2.2 AA checklist, and a check for template/generic design.

## Summary

The page is solid. It uses semantic markup, real `<label>`s, `autocomplete` tokens and a `<fieldset>`/`<legend>` for plans. Validation waits until you leave a field, input is kept on error, the button blocks double submits, and the newsletter box is unchecked by default. The problems are concentrated in four places:

1. **Low-contrast borders and focus rings.** These fail WCAG AA.
2. **The trial terms are unclear.** The paid Pro plan is pre-selected and its price is shown, but "14-day free trial, no credit card" appears only in the side panel, which is hidden on mobile.
3. **Missing states.** There is no failed-submit state and no "resend email" option.
4. **A password meter that contradicts the rules.**

## Findings

Format: **Severity — Symptom (where) → Principle → Fix**

### Blocker

1. **Blocker — Input, select, plan-card and checkbox borders are about 1.9:1 against the surface** (`--border-strong: #b9bfd0` on white; `#3d4368` on `#161a2e` in dark mode is about 1.8:1). Low-vision users cannot see where the fields are.
   → WCAG 1.4.11 Non-text Contrast (3:1).
   → Add a `--border-input` token at 3:1 or better (`#858ba0` light, about 3.4:1; `#666d97` dark, about 3.3:1) and use it on every form control.

2. **Blocker — The focus indicator is a 35%-alpha glow, about 1.8:1** (`--focus`, used on inputs, the Show button, plan cards, checkboxes and the submit button). The submit button and the Show button get no other focus cue. On the selected Pro card, the focus box-shadow replaces the selected-state inset ring, so the selected state disappears while the card has focus.
   → WCAG 2.4.7 Focus Visible and 1.4.11.
   → Use a solid `outline: 2px solid var(--accent); outline-offset: 2px` (about 6:1 in both themes) on all controls. Use `outline` rather than `box-shadow` so it never collides with the selected state.

### Major

3. **Major — The paid plan is pre-selected and shows "$12 / user / mo", but the trial terms are only in the side panel** (`.perks`, hidden at ≤960 px). On mobile, nothing on screen says that Pro is free for 14 days or that no card is needed. The lede "Start free, upgrade any time." also contradicts the paid default.
   → Heuristic 6, recognition over recall (bring decision information to the decision). Honesty rule: no hidden costs.
   → Put "Pro and Business start with a 14-day free trial. No credit card required." as a hint under the "Choose a plan" legend, visible at every width. Replace the contradictory lede.

4. **Major — No failed-submit state.** The simulated request always succeeds, and the code has no path for "email already registered" or a network or server error. The button would stay busy, or the user would get no explanation.
   → Heuristic 9 (help users recognize, diagnose and recover from errors). State inventory: error.
   → Handle rejection. Show "An account with this email already exists" on the email field with a **Sign in instead** link. Show a form-level alert for network or server failures. Keep all input and re-enable the button.

5. **Major — The strength meter can contradict the rules.** `Abcdefgh!` scores "Good" (3/4) but is rejected for having no number. A password that does not meet the requirements should never look acceptable.
   → Heuristic 5 (error prevention) and consistency.
   → Turn the hint into a live requirement checklist (icon plus text, not color alone). Show "Too weak" until both requirements are met, and compute strength only after that.

6. **Major — The error summary does not say which fields are wrong.** "Please fix the 3 highlighted fields below." gives a number but no names and no links. Screen-reader users hear the count, then must find the fields.
   → Heuristic 9. WCAG 3.3.1 Error Identification.
   → List each invalid field as a link that moves focus to that field (GOV.UK error-summary pattern). Keep focus moving to the first invalid field.

7. **Major — The success state is a dead end.** There is no **Resend email** action. "Use a different email" is a link with `href="#"` that performs an action. The tab title does not change.
   → Shneiderman, "design dialogs to yield closure". State inventory: success plus the next action. WCAG 2.4.2 Page Titled.
   → Add a **Resend email** button with a status message, make "Use a different email" a `<button>`, and set `document.title` to "Check your inbox · Acme Projects".

8. **Major (product decision, not applied) — Eight inputs to create an account.** Company, team size and phone are not needed to create an account and add friction on mobile.
   → "Collect only strictly necessary data".
   → Consider moving company, team size and phone into onboarding after email confirmation. **Kept in `after.html`** because removing fields changes the business flow and needs a product decision.

### Minor

9. **Minor — Heading order is h2 then h1.** The side-panel tagline is an `<h2>` that comes before the page's `<h1>`. The success view's heading is an `<h2>`, so that state has no h1.
   → WCAG 1.3.1 Info and Relationships.
   → Make the tagline a styled paragraph, and make the success heading the `<h1>` of that view.

10. **Minor — "Sign in" is only at the very bottom.** Returning users who reach the sign-up page have to scroll past the whole form, which is about 1,500 px on mobile.
    → Jakob's law (sign-up pages put "Already have an account?" at the top). Fitts's law.
    → Move it to the lede under the h1, replacing the contradictory "Start free, upgrade any time."

11. **Minor — The Show button sets `aria-pressed` and also changes its label** (Show ↔ Hide, plus an `aria-label` added only after the first click). Screen readers announce "Hide password, pressed", which is a double state. Focus also jumps away from the button to the input.
    → WAI-ARIA APG (a toggle either has a fixed label with `aria-pressed`, or a changing label without it).
    → Remove `aria-pressed`. Use `aria-label="Show password"` / `"Hide password"` from the start. Leave focus on the button.

12. **Minor — Placeholder text is about 3.6:1** (`--muted` at 75% opacity).
    → WCAG 1.4.3.
    → Use full `--muted` (about 6:1).

13. **Minor — Status changes are not announced.** "Creating account…" is not in a live region. The success container combines `aria-live` with `display:none` and focus, so it can be announced twice or not at all.
    → WCAG 4.1.3 Status Messages.
    → Add a polite `role="status"` region for busy and resend messages. On success, move focus to the h1 and drop `aria-live` from the container.

14. **Minor — The busy submit button uses `disabled`.** The focused button loses focus to `<body>`, so keyboard and screen-reader users lose their place.
    → WCAG 2.4.3 Focus Order.
    → Use `aria-disabled="true"` with a JavaScript guard against double submit.

15. **Minor — Mobile shows a marketing block above the form.** The gradient header with the tagline and paragraph takes about 170 px before "Create your account". Meanwhile the one useful perk (the trial) is hidden.
    → Aesthetic and minimalist design. Primary task first.
    → At ≤960 px, show only a compact brand bar. The trial information is now in the form (finding 3).

16. **Minor — Terms and Privacy links open a new tab without saying so** (`target="_blank"`).
    → WCAG 3.2.5 (advisory) and predictability.
    → Add visually hidden "(opens in new tab)" text. Keep the new tab so the form is not lost.

### Polish

17. **Polish — The "Popular" badge is 11.2 px** (`.7rem`). This is below the 12 px floor.
    → Use `.75rem`.

18. **Polish — The testimonial is indented 40 px** (default `<figure>` margin) and does not line up with the rest of the panel.
    → Set `.quote { margin: auto 0 0; }`.

19. **Polish — The empty strength bar is shown before typing,** and its label reserves 64 px of blank space. The bar therefore stops short of the input's edge (visible in the desktop screenshot).
    → Hide the meter until there is input.

20. **Polish — The side panel uses a decorative indigo gradient.**
    → Use a flat brand surface token (`--brand-panel`). Color is used only for meaning.

21. **Polish — The error icon's `::before { content: "!" }` is read aloud by some screen readers** as "exclamation".
    → Use `content: "!" / ""` (empty alt text for generated content).

22. **Polish — The email field autocapitalizes and spell-checks on mobile.**
    → Add `autocapitalize="none" spellcheck="false"`.

## What's already good (kept)

- Labels outside the fields, "(optional)" marked, and correct `autocomplete` and `inputmode`.
- Errors appear after blur and update live after that. Input is never cleared on error.
- The phone field accepts spaces, dashes, brackets and `+`.
- Password paste is allowed (WCAG 3.3.8).
- The newsletter box is unchecked by default. Unsubscribe and frequency are stated.
- The plan radios are native inputs in a fieldset, so arrow keys work.
- Dark theme and `prefers-reduced-motion` are supported. The page reflows to one column on mobile.

## Fix order

1. Contrast tokens for borders and focus (1, 2, 12). Small CSS change, unblocks low-vision and keyboard users.
2. Trial transparency and sign-in at the top (3, 10, 15).
3. Error and success states (4, 6, 7, 13, 14).
4. Password checklist and meter (5, 19), toggle semantics (11).
5. The remaining Minor and Polish items.
6. Product decision on removing fields (8).

## Not verified

- No real screen-reader session (VoiceOver/NVDA) or axe scan was run. The ARIA findings come from reading the code.
- Contrast ratios were calculated by hand with the WCAG luminance formula, so treat them as approximate (±0.1).
- The links (`href="#"`) and the sign-up request are placeholders in the source. Real destinations and API error codes are unknown. `after.html` simulates them: `taken@example.com` triggers the "already registered" error, and going offline triggers the network error.

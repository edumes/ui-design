# Sign-up page audit (`index.html`)

**Mode:** Audit, then refactor. The fixes are in `after.html`, and `index.html` is unchanged.
**Platform:** Responsive web (desktop has a two-column layout; below 960px it stacks).
**Primary task:** Create an account (name, email, password, then submit).
**Rule IDs** come from the `ui-design` skill: `RUI-*` is *Refactoring UI*, `DMMT-*` is *Don't Make Me Think*.

## Summary

The page has a solid base. Labels sit outside the inputs, `autocomplete` attributes are set, validation runs on blur and then live, and a submit puts an error summary on screen and moves focus to the first invalid field. Dark mode, reduced motion and 44px targets are all handled. The problems are mostly about **honesty and clarity around the plan choice**, **asking for more than the task needs**, **controls that are hard to see** (faint input borders, focus rings that disappear), and a few **small logic bugs** that leave users unsure what to do.

**Element ranking**

- Primary: the form fields and the submit button.
- Secondary: the plan choice and the sign-in link.
- Tertiary: the marketing panel, the newsletter opt-in and the testimonial.

**Places where users hesitate before the fix**

- "Is the $12 plan going to charge me?"
- "Can I use my Gmail?"
- "What do I put in *Company* if it's just me?"
- "The meter says *Fair*, so why is my password rejected?"
- "Where do I sign in?"

---

## Findings, by severity

Each finding is written as **Symptom → Violated rule → Fix**.

### High: blocks users or costs their trust

**1. The paid plan is pre-selected, and the trial terms are hidden where the choice is made.**
- **Symptom:**
  - Pro ($12/user/mo) is checked by default.
  - The only mention of "14-day free trial, no credit card" is in the side panel, and that panel's perks list is `display:none` below 960px. Mobile users never see it.
  - The lede says "Start free, upgrade any time", which contradicts the paid default.
  - The button always says "Create account", whichever plan is picked.
- **Rules broken:** Be upfront about prices `COPY-05 [DMMT-C11-04]`. Resist deceptive patterns (Golden Rule 14). Eliminate question marks `[DMMT-C01-01]`.
- **Fix:**
  - Put "✓ Free for 14 days. No card needed." inside the Pro and Business options, so it shows at every width.
  - Remove the contradictory lede.
  - Make the button label follow the selected plan: **Create free account**, **Start free Pro trial** or **Start free Business trial**.
  - Pro stays pre-selected, which is a business choice, but it is now fully disclosed.

**2. Control boundaries fail non-text contrast.**
- **Symptom:** The input, select and plan-card borders use `--border-strong`, which is #b9bfd0 on white. That is **1.84:1** in light mode and **1.80:1** in dark mode (#3d4368 on #161a2e). The edges of the fields barely show.
- **Rules broken:** Input borders are the affordance `HIER-12 [DMMT-C03-08]`. Contrast floor of 3:1 for UI components `COLOR-06` (WCAG 1.4.11).
- **Fix:** Add a separate token, `--border-input`. In light mode it is `hsl(226 12% 54%)`, about 3.8:1 on white. In dark mode it is `hsl(230 16% 48%)`, about 3.4:1 on the surface. The pale `--border` token now only draws the card edge and the empty strength-meter segments.

**3. Focus indicators disappear in some environments.**
- **Symptom:**
  - Every focus style is `outline: none` plus a `box-shadow` ring. Windows High Contrast (forced colors) mode removes box-shadows, so keyboard users see no focus at all.
  - On checkboxes, Safari does not draw a `box-shadow`, so the terms and newsletter boxes show no focus there in any mode.
- **Rule broken:** Full keyboard access `A11Y-03 [DMMT-C12-01]`.
- **Fix:**
  - Add one global `:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px }`.
  - Text inputs keep their ring, but now use `outline: 2px solid transparent` underneath it. A transparent outline becomes visible in forced-colors mode.
  - Checkboxes and radios fall back to the real outline.

**4. The form asks for more than sign-up needs, and one field is unclear.**
- **Symptom:**
  - The form has 8 fields plus a plan choice.
  - *Phone* is optional and nothing in the flow uses it.
  - *Team size* is required.
  - *Company* is required even though "Just me" is a team-size option, so solo users have to invent a company name.
- **Rules broken:** Collect only strictly necessary data `FORM-03 [DMMT-C11-04]`. Use the obvious label `COPY-01`.
- **Fix:**
  - Remove *Phone*.
  - Make *Team size* optional.
  - Relabel *Company* as **Workspace name**, with the hint "Usually your company or team name. You can change it later." This matches how the value is actually used: the success message calls it the workspace. The field still submits as `company`, so the backend contract does not change.

### Medium: causes hesitation or errors

**5. The strength meter contradicts the validator.**
- **Symptom:** "Abcdefgh" has no number, so it is rejected, but the meter shows **Fair** in amber. "abcdefg1" is accepted and also shows Fair. Users get mixed signals.
- **Rule broken:** Eliminate question marks `[DMMT-C01-01]`.
- **Fix:**
  - The meter shows at most **Weak** until the password meets the rules.
  - A valid password starts at Fair. Mixed case adds a level, and a symbol or 14+ characters adds another.
  - Letter checks use `\p{L}` in both the meter and the validator, so non-Latin passwords are treated the same way.

**6. The error summary goes stale.**
- **Symptom:** After a failed submit, "Please fix the 3 highlighted fields below." stays on screen after the user fixes all three, until the next submit.
- **Rule broken:** Inline error recovery `FORM-04 [DMMT-C11-03]`.
- **Fix:** Once the summary has been shown, it updates its count as fields are fixed and hides itself at zero.

**7. "Use a different email" triggers an error the user didn't make.**
- **Symptom:** That link clears the password and then fires an `input` event. The password field is still marked as touched, so "Please create a password." appears in red as soon as the user returns to the form.
- **Rule broken:** Errors should never blame users `FORM-04`.
- **Fix:** Reset the touched state and clear the password error before resetting the strength meter.

**8. The two-column field pairs and three-column plan cards are cramped and slow to scan.**
- **Symptom:**
  - *Full name* and *Work email*, and *Company* and *Team size*, sit side by side even though the pairs aren't related. The eye zig-zags across the form.
  - Between 561px and 960px, the three plan cards are each about 180px wide, so prices and descriptions wrap awkwardly.
  - The card is 620px wide, which makes the inputs much wider than their content.
- **Rules broken:** Grouping and prominence `HIER-02 [DMMT-C03-02]`. Size containers to their content `LAY-04 [RUI-C03-03]`.
- **Fix:**
  - Use a single-column form in a card with `max-width: 480px`.
  - Turn the plans into stacked rows: a native radio, then name and price on one line, then a description and the trial note. This works at every width, so the ≤560px plan override is no longer needed.

**9. The heading structure is wrong.**
- **Symptom:**
  - The marketing slogan is an `<h2>` that comes before the page's `<h1>` in the DOM.
  - After success, the form (and its `<h1>`) is hidden, which leaves the page with only an `<h2>`.
  - The slogan is also visually *bigger* (up to 2.1rem) than the form's heading (1.6rem), so it competes with the task.
- **Rules broken:** Semantic heading order `A11Y-03`. Separate visual and semantic hierarchy `HIER-09`. Emphasize by de-emphasizing competitors `HIER-06 [RUI-C02-03]`.
- **Fix:**
  - The slogan becomes a styled `<p>` at 1.5rem, and the form `<h1>` goes up to 1.75rem.
  - The success heading becomes an `<h1>`. Only one of the two views is visible at a time.
  - Give the `<aside>` an accessible name.

**10. "Work email" makes people with personal addresses hesitate.**
- **Symptom:** The label suggests that Gmail and similar addresses are refused, but the validator accepts any email.
- **Rule broken:** Use the obvious label `COPY-01`.
- **Fix:**
  - Change the label to **Email**. The `you@company.com` placeholder still hints at the preferred kind of address.
  - Add `autocapitalize="none"` and `spellcheck="false"`.

**11. The sign-in link is buried at the bottom.**
- **Symptom:** Returning users who land here have to scroll past the whole form to find "Sign in". On mobile that is several screens down.
- **Rule broken:** Design for scanning and satisficing `[DMMT-C02-01]`.
- **Fix:** Move "Already have an account? Sign in" to sit right under the `<h1>`, in place of the removed lede.

**12. The show/hide password button sends two signals.**
- **Symptom:** The button uses `aria-pressed` *and* swaps its label ("Show"/"Hide"). A screen reader then says things like "Hide password, toggle button, pressed", which is ambiguous.
- **Rule broken:** `A11Y-03`.
- **Fix:**
  - Drop `aria-pressed` and keep the visible label swap: `Show`/`Hide` plus a visually hidden " password".
  - Use `aria-disabled` instead of `disabled` on the submit button while the request is in flight. A disabled button loses keyboard focus. A `busy` guard prevents double submits.

### Low: polish and consistency

**13. There is no real token scale.**
- **Symptom:**
  - There are about 11 font sizes (.7, .8, .825, .85, .875, .9, .925, .95, 1, 1.15, 1.5, 1.6rem…).
  - Spacing values sit closer than 25% apart (10/12/14/16, 20/24/28).
  - Colors are hex values picked by guesswork.
- **Rules broken:** Constrained scales `LAY-02 [RUI-C03-02]` and `TYPE-01`. Use HSL `COLOR-01`.
- **Fix:**
  - Type: 0.75 (uppercase badge only), 0.875, 1, 1.5 and 1.75rem.
  - Spacing: 4, 8, 12, 16, 24, 32 and 48px.
  - All colors become HSL tokens, in light and dark sets.

**14. The side panel uses white text at reduced opacity.**
- **Symptom:** Secondary text in the panel is `rgba(255,255,255,.82)` and `.7`. It looks washed out. At the lightest gradient stop (#4f46e5), the lede comes out at about **4.4:1**, which is just under AA.
- **Rules broken:** No reduced-opacity or neutral text on colored surfaces `COLOR-05 [RUI-C02-09]`. `COLOR-06`.
- **Fix:** Use indigo tints that match the hue: `hsl(240 100% 94%)` for body text, about 4.9:1 at the lightest stop, and `hsl(240 70% 85%)` for the caption.

**15. Name validation is too strict.**
- **Symptom:** The "at least 2 characters" rule rejects real single-character names.
- **Rule broken:** Input tolerance `FORM-02`.
- **Fix:** Drop the length rule and keep only the check that the name contains a letter.

**16. The copy is wordy.**
- **Symptom:** "Please …" starts every error. The newsletter label is long. The success message opens with "Welcome aboard, X!" and packs the plan, the company and the confirmation into one long sentence. There is no help if the email doesn't arrive.
- **Rules broken:** Cut needless words `COPY-02`. Remove happy talk `COPY-03`.
- **Fix:**
  - Errors become shorter and more direct, and the password-length error shows a live count.
  - The success message is now: "We sent a confirmation link to **email**. Open it to start your 14-day Pro trial in *Workspace*."
  - Add the line "Can't find it? Check your spam folder, or use a different email."

**17. External links give no warning.**
- **Symptom:** The Terms and Privacy links open in a new tab without saying so.
- **Rule broken:** `A11Y-03`.
- **Fix:** Add a visually hidden "(opens in a new tab)" to each link. Opening a new tab is still the right behavior, because it keeps the form data intact.

**18. The "Popular" badge is a dark pill on the plan card.**
- **Symptom:** The badge uses a solid accent fill with white text, which competes with the primary button.
- **Rule broken:** Flip contrast on secondary badges `COLOR-06`.
- **Fix:** Use dark indigo text on a light indigo fill, inline next to the plan name, with wider letter-spacing for the uppercase text.

---

## Subtract before adding

Most of the fixes remove or reduce something rather than adding to the page:

- **Removed:** the Phone field, the contradictory lede, `aria-pressed`, the custom radio graphics (replaced by native radios), the two-column rows and the 3-column plan grid.
- **Downgraded:** the slogan's size, and Team size to optional.
- **Added, all at the point of decision:**
  - the trial note in the paid plans
  - the Workspace name hint
  - the sign-in link at the top
  - the spam-folder line on the success screen

  Each one answers a specific question users would otherwise have.

## Left as is, on purpose

- **Pro stays pre-selected.** It is fully disclosed now, and changing the default is a product decision.
- **The terms checkbox stays.** A "By creating an account you agree to…" line under the button would remove one required control and one error state, but legal should approve that change first.
- **The newsletter box stays unchecked by default.** That is already correct.

## Contrast spot checks for `after.html`

I worked these out by hand from the HSL tokens. I could not run a contrast script in this session.

| Pair | Light | Dark |
|---|---|---|
| Muted text / surface | ≈6.4:1 | ≈7.9:1 |
| Input border / surface (needs 3:1) | ≈3.8:1 | ≈3.4:1 |
| Link (accent) / surface | ≈6.3:1 | ≈5.7:1 |
| Button text / accent | ≈6.3:1 | ≈6.2:1 |
| Error text / surface | ≈6.1:1 | ≈6.9:1 |
| Trial note (success) / selected-plan tint | ≈5.1:1 | ≈8:1 |
| Badge text / badge fill | ≈8.4:1 | ≈9:1 |

## Self-audit gate for `after.html`

| # | Check | Result |
|---|---|---|
| 1 | Glance clarity | Yes |
| 2 | Scope discipline | Yes |
| 3 | System adherence: rem/px scales, HSL tokens | Yes |
| 4 | Hierarchy and noise | Yes |
| 5 | Actions and affordances | Yes |
| 6 | Layout and grouping | Yes |
| 7 | Typography craft | Yes |
| 8 | Color and contrast | Yes |
| 9 | Surfaces and polish | Yes |
| 10 | Ruthless copy | Yes |
| 11 | Orientation and scent | Yes |
| 12 | Forgiving interaction and accessibility | Yes |
| 13 | Goodwill and honesty | Yes |
| 14 | Reference coverage | Yes |

**Notes on the gate:**
- **Check 3:** A few component sizes are fixed by the component, not drawn from the spacing scale: the 18px control size, the 72px password padding and the 36px toggle height.
- **Check 9:** There is no user-generated content on this page, so empty states don't apply.
- **Check 11:** There is no navigation on this page. Orientation comes from the brand link, the `<h1>` and the sign-in link.
- **Check 14:** I used three references: copy-forms-and-accessibility, hierarchy-and-affordances, and color-and-contrast.

**Recommended next step:** Run a quick DIY test (`TEST-03`) with 3 people. Ask them to "Sign up for a team of 4 and don't get charged", and watch how they handle the plan choice.

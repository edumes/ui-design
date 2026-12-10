# Heuristics and Cognition

Read this reference when auditing or redesigning any screen, when ranking findings by severity, or when a design decision needs a reason stronger than taste. It condenses Nielsen's 10 usability heuristics, Shneiderman's 8 golden rules, Norman's interaction principles, ISO 9241-110's dialogue principles, and the cognitive laws most often cited in HCI (Fitts, Hick, Miller/cognitive load, Jakob, Gestalt, Doherty).

## The Heuristic Pass

Run every audit and every redesign diagnosis through these ten questions. Each "no" is a finding. They are Nielsen's heuristics, merged with the overlapping rules from Shneiderman and ISO 9241-110.

### 1. Visibility of System Status
- **IF** the system is doing, saving, loading, filtering, or failing **→ THEN** say so where the user is looking, within the time the user expects (see response times below). Show the current state of every toggle, filter, selection, sort, and step.
- **IF** an action changes data **→ THEN** confirm it in place (the row updates, the field shows "Saved") before reaching for a toast.
- **Anti-pattern:** A save button with no pressed, busy, or done state; a filtered table that does not show which filters are on; a long import with a spinner and no progress or count.

### 2. Match Between System and the Real World
- **IF** labeling anything **→ THEN** use the user's words and the domain's real terms (an accountant says "lançamento", "conciliação"), never database names, enum values, or internal codes. Order information the way the real-world task orders it (an invoice reads header → items → totals).
- **Anti-pattern:** Column headers like `created_at`, statuses like `PENDING_APPROVAL_2`, or a form whose field order follows the database table.

### 3. User Control and Freedom
- **IF** an action is reversible **→ THEN** prefer doing it immediately with **Undo** over asking for confirmation first.
- **IF** the user enters a mode, dialog, wizard, or filter state **→ THEN** give one obvious way out (Cancel, Esc, Back, "Clear filters") that does not lose their work without warning.
- **Anti-pattern:** Modals without Esc, wizards without Back, or "Are you sure?" on every routine action (users learn to click through it).

### 4. Consistency and Standards
- **Internal:** the same thing looks, is named, and behaves the same everywhere in the product (same action label, same position for the primary action, same table toolbar).
- **External:** follow platform and web conventions (Jakob's Law: users spend most of their time on other products and expect yours to work like those).
- **IF** a local deviation gives a **significant** clarity gain **→ THEN** deviate, and record it so the next screen does not copy it by accident.

### 5. Error Prevention
- **IF** an error is predictable **→ THEN** remove the chance of making it: constrain inputs (date pickers, selects for closed lists, input masks that accept paste), disable impossible actions with a reason, set safe defaults, and confirm only destructive or expensive actions.
- **Anti-pattern:** Free text for a value that has five valid options; a "Delete" button beside "Save" styled the same.

### 6. Recognition Rather Than Recall
- **IF** the user needs information from elsewhere to act **→ THEN** bring it to the decision point: show the selected customer's name, not just the ID; keep column headers sticky; show recent items and current values in selects.
- **Anti-pattern:** A form step that asks for a code shown two screens ago; icon-only toolbars with no labels or tooltips.

### 7. Flexibility and Efficiency of Use
- **IF** users repeat a task daily **→ THEN** add accelerators that do not burden novices: keyboard shortcuts, saved filters, bulk actions, inline edit, "Save and new", remembered preferences, a command palette.
- **Anti-pattern:** Forcing a three-step wizard on someone who creates 50 records a day.

### 8. Aesthetic and Minimalist Design
- **IF** an element does not help the current task **→ THEN** remove it, move it behind progressive disclosure, or recede it. Every extra unit of information competes with the relevant ones.
- This is about relevance, not about looking sparse: a dense table with only relevant columns is minimalist; an airy page with decorative widgets is not.

### 9. Help Users Recognize, Diagnose, and Recover From Errors
- **IF** showing an error **→ THEN** say in plain language what happened, where (next to the field or item), and how to fix it; keep the user's input; offer the fix as an action when possible ("Use 01/02/2026 instead?").
- **Anti-pattern:** "Error 422", "Invalid input", a red toast that disappears in 3 seconds, or a cleared form after a failed submit.

### 10. Help and Documentation
- **IF** a screen needs help **→ THEN** put brief, contextual help at the point of need (a hint under the field, a "?" popover next to a non-obvious concept, an empty state that explains the first step). Help is a last resort after fixing the design.

## Shneiderman and Norman Additions

- **Design dialogs to yield closure:** every sequence of actions has a clear beginning, middle, and end, with a completion signal ("Order #1042 created" + next logical action).
- **Support internal locus of control:** users initiate actions; the interface does not surprise them with auto-advancing steps, moving layouts, or changes they did not request. Reserve space for content that loads late so nothing jumps.
- **Reduce short-term memory load:** keep displays simple, consolidate multi-page displays when the user must compare, and avoid requiring users to remember values across screens (Miller: working memory holds about 4±1 chunks, not 7).
- **Signifiers over hidden affordances (Norman):** an affordance that the user cannot perceive does not exist for them. Every clickable, draggable, editable, or scrollable thing needs a visible signifier.
- **Natural mapping (Norman):** controls sit next to and in the same arrangement as what they affect (the row action sits on the row; the filter sits above the column it filters).
- **Feedback (Norman):** every action produces an immediate, informative, proportionate response.
- **Conceptual model (Norman):** the screen's structure should make the system's model guessable: list → detail → edit, draft → approved → posted. Name states and transitions consistently.
- **Self-descriptiveness (ISO 9241-110):** at each step it is obvious where the user is, what they can do, and how.
- **Conformity with user expectations (ISO 9241-110):** behavior matches what the user predicts from context, conventions, and the rest of the product.

## Cognitive Laws Applied

| Law | Applied rule |
| :--- | :--- |
| **Fitts's Law** | Time to hit a target grows with distance and shrinks with size. Make frequent and primary targets large and near the user's focus; put the primary action where the eye ends the task (bottom of a form, aligned with the fields); keep destructive targets away from frequent ones. Screen edges and corners are fast targets on desktop. |
| **Hick's Law** | Decision time grows with the number and complexity of choices. Cut options, set a recommended default, group long menus, and use progressive disclosure for rare options. Does not apply to a well-ordered list the user already knows (they search, not compare). |
| **Cognitive load / Miller** | Chunk information (phone numbers, sections, steps); show only what this decision needs; never require recall across screens. |
| **Jakob's Law** | Users expect your product to work like the others they use. Keep conventional placement and behavior; spend novelty only where it pays. |
| **Gestalt: proximity** | Items close together read as a group. Space between groups must be clearly larger than space within them. |
| **Gestalt: similarity** | Items that look alike read as alike. Never style a non-interactive element like a link or button; never style two different actions identically if their consequences differ. |
| **Gestalt: common region** | A shared background or border groups items more strongly than proximity. Use it sparingly; one level of container is usually enough. |
| **Gestalt: continuity and alignment** | Elements aligned on a common edge read as related. Use few alignment lines. |
| **Von Restorff (isolation)** | The one thing that looks different is remembered and noticed. Reserve it for the primary action or the critical status, never for decoration. |
| **Serial position** | First and last items in a list are remembered best. Put the most important navigation items there. |
| **Peak-end rule** | Users judge an experience by its most intense moment and its end. Invest in the moment of success and in error recovery. |
| **Tesler's Law (conservation of complexity)** | Complexity has to live somewhere. Move it into the system (smart defaults, derived values, autofill) instead of onto the user. |
| **Doherty threshold** | Productivity rises when the system answers within ~400 ms. Use optimistic updates, skeletons, and instant local feedback to stay under it. |

## Response Time Limits

| Delay | User perception | Required feedback |
| :--- | :--- | :--- |
| `< 0.1 s` | Instant | None beyond the state change itself |
| `0.1–1 s` | Noticeable, flow intact | Pressed/busy state on the control; no spinner needed |
| `1–10 s` | Attention drifts | Busy indicator or skeleton in place of the content; keep the rest usable |
| `> 10 s` | User leaves the task | Progress with percent or count, estimated time, ability to cancel or continue in the background, and a notification on completion |

## Severity Rating

Rate every audit finding on this scale (adapted from Nielsen's 0–4 severity ratings). Severity combines frequency (how many users hit it), impact (how hard it is to overcome), and persistence (does it hit again every time).

| Severity | Meaning | Examples |
| :--- | :--- | :--- |
| **Blocker** | Users cannot complete the task, lose data, or are excluded (a WCAG A/AA failure that blocks a task) | No keyboard access to the save button; a form that clears on error; text at 2:1 contrast |
| **Major** | Users complete the task with significant delay, errors, or confusion | Primary action indistinguishable from secondary ones; errors only after submit; ambiguous labels |
| **Minor** | Users notice friction but recover quickly | Inconsistent button label between screens; small alignment drift that hurts scanning |
| **Polish** | Cosmetic; worth fixing when touching the code anyway | Off-scale spacing value; slightly heavy border |

## Sources
- Jakob Nielsen, "10 Usability Heuristics for User Interface Design", Nielsen Norman Group (nngroup.com/articles/ten-usability-heuristics).
- Jakob Nielsen, "Severity Ratings for Usability Problems" and "Response Times: The 3 Important Limits", Nielsen Norman Group.
- Ben Shneiderman, *Designing the User Interface*, "Eight Golden Rules of Interface Design".
- Don Norman, *The Design of Everyday Things* (revised edition, 2013).
- ISO 9241-110:2020, *Ergonomics of human-system interaction — Interaction principles*.
- Jon Yablonski, *Laws of UX* (lawsofux.com).
- Nelson Cowan, "The magical number 4 in short-term memory" (2001).

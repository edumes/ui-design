# States and Feedback

Read this reference when designing or reviewing any screen that loads data, accepts input, or changes data; when choosing between a toast, inline message, banner, or dialog; or when a redesign must prove it kept every state of the original. A screen is not designed until every state below is designed.

## The State Inventory

Before writing markup, list which of these states the screen has, and design each one:

| State | What the user must see |
| :--- | :--- |
| **First load** | A skeleton in the shape of the final layout (or a spinner for small regions). Reserve space so the layout does not jump when data arrives. |
| **Empty, first use** | What will appear here, why it is useful in one line, and the action that creates the first item. Hide filters, bulk actions, and column headers that do nothing yet. |
| **Empty, no results** | Which search or filters produced nothing, and a way out ("Clear filters", "Search all stores"). Never the first-use illustration. |
| **Partial / some data** | Layout still looks intentional with 1–2 items (no half-empty grid of giant cards). |
| **Large data** | Long names truncate gracefully, 10,000 rows paginate, a value of `R$ 1.234.567,89` fits its column, 40 tags wrap or collapse. |
| **Error loading** | Plain-language cause when known, a Retry action, and the rest of the page still usable. Not a blank screen, not a raw error string. |
| **No permission** | Say the user does not have access and whom to ask; hide or disable actions the user cannot perform, with a reason on disabled ones when it is not obvious. |
| **Submitting / busy** | The triggering control shows busy state and prevents double submission; the rest of the form stays readable. |
| **Success** | Confirmation in context, and the next logical action ("Order #1042 created. View order / Create another"). |
| **Validation error** | Inline, per field, plus a summary on submit for long forms (see the forms reference). |
| **Offline / stale** | When the app can lose connection or data can be stale, say so and show when the data was last updated. |
| **Disabled / read-only** | Read-only data is shown as text, not as disabled inputs (disabled inputs fail contrast and cannot be copied). |

## Choosing the Feedback Channel

| Channel | Use for | Never use for |
| :--- | :--- | :--- |
| **Inline (in place)** | Field errors, row-level results, "Saved" next to an autosaving control, empty and error states of a region | Global system notices |
| **Toast / snackbar** | Brief confirmation of an action whose result is not visible on screen, optionally with Undo | Errors that need action, the only copy of important information, anything longer than one sentence |
| **Banner (page or section)** | Persistent conditions: trial ending, sync failing, read-only mode, a problem affecting the whole page | Success confirmations; marketing |
| **Dialog** | A decision the user must make before continuing (irreversible confirm, unsaved changes) | Information that does not need a decision ("Saved successfully!" modal) |
| **Badge / status** | The current state of an object (Draft, Paid, Overdue) | Counts that never change; decoration |

Severity colors (info, success, warning, danger) always come with an icon and text, and use the project's semantic tokens, never raw colors.

## Loading Strategy
- Under ~1 s: no indicator beyond the pressed state; above: skeleton for content regions, spinner inside buttons, progress bar for determinate work.
- Prefer **optimistic updates** for fast, reversible actions (toggles, reorder, mark as read) and roll back with an inline error on failure.
- Keep previous data visible while refetching (filter change, pagination) and indicate the refresh subtly; do not flash the whole table to a skeleton.
- Long jobs (import, export, report generation) run in the background with progress, can be left, and notify on completion with a link to the result.

## Writing State Messages
- Say what happened and what to do next, in the user's words: "Couldn't load invoices. Check your connection and try again." not "Network Error".
- Errors do not blame the user and do not use humor.
- Empty states are concise: a short title, one sentence, one action. No paragraphs, no stock illustration unless the product's design system uses illustrations.
- Confirmation dialogs name the object and the consequence; buttons use specific verbs.

## Sources
- Nielsen Norman Group: "Skeleton Screens 101", "Designing Empty States in Complex Applications", "Error-Message Guidelines", "Indicators, Validations, and Notifications".
- IBM Carbon: Loading, Empty states, Notifications patterns.
- Atlassian Design System: Messaging guidelines.
- Shopify Polaris: Empty state and Loading guidance.

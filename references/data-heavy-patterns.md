# Patterns for Data-Heavy and Operational Screens

Read this reference when building or reviewing business-application screens: index/list pages with tables, filters and bulk actions; create/edit forms; record detail pages; settings; and operational dashboards. It condenses guidance from enterprise design systems (IBM Carbon, Atlassian, Shopify Polaris, GOV.UK Design System, Material) and Nielsen Norman Group research on tables, filters, and forms.

## Density by Screen Type

Density follows how often and how fast the user works on the screen, not a global taste.

| Screen type | Who and how often | Density | Row / control height (typical) |
| :--- | :--- | :--- | :--- |
| Operational list / table (orders, invoices, stock) | Daily, expert, scanning and comparing | **Compact** | Rows `32–40px`; toolbar controls `32–36px` |
| Data entry form used all day (order entry, POS) | Daily, expert, keyboard-heavy | **Compact**, multi-column where fields are related | Inputs `32–36px` |
| Record detail page | Frequent, reading + acting | **Medium** | Label/value pairs in two or three columns on desktop |
| Occasional form (create account, company setup) | Occasional, novice | **Comfortable**, one column | Inputs `40–44px` |
| Settings | Rare | **Comfortable**, sectioned | Inputs `40px` |
| Onboarding, empty states, sign-in | First use | **Airy** | Generous white space, one clear action |
| Dashboard / overview | Daily glance | **Medium**, scannable | Cards only where each holds a decision-relevant figure |

Take the actual values from the project's design system when it defines density tokens; the numbers above are only for projects without them. Never go below the 24 px target size (WCAG 2.5.8) or below the `4.5:1` text contrast to gain density.

## Index Page (List / Table)

Canonical structure, top to bottom:
1. **Page header:** page name (`h1`, matching the nav label), one-line context only if needed, primary action on the right ("New order"). Secondary page actions (Import, Export) go in a secondary button or an overflow menu.
2. **Toolbar:** search (scoped to this list, placeholder says what it searches: "Search by number or customer"), the most-used filters visible, the rest under "Filters", saved views if they exist, density/columns controls at the far right.
3. **Applied filter summary:** chips for active filters, each removable, plus "Clear all". Users must always see why the list shows what it shows.
4. **Table**, then **pagination** or infinite loading with a visible total count.

Table rules:
- **Columns:** the identifying column first (number/name, as a link to the record). Then the columns users scan or sort by. Cut the rest or make them optional through a column picker. Each column earns its place.
- **Alignment:** text left, numbers and money right with tabular figures, dates in one consistent format, statuses as a badge with text (never color only). Header alignment matches its column.
- **Truncation:** truncate long text with an ellipsis and full value on hover/focus or in the detail page; never wrap a 10-line description into a row.
- **Row actions:** the whole row (or the identifier) opens the record. Show at most one or two frequent actions inline (icon buttons with names, or a text link); put the rest in an overflow `⋯` menu. Actions are visible without hover on touch and reachable by keyboard.
- **Sorting:** sortable headers look interactive and show the current sort direction; the default sort is the most useful one (usually most recent first).
- **Selection and bulk actions:** checkboxes in the first column; when anything is selected, a bulk action bar replaces or overlays the toolbar, states the count ("3 selected"), offers "Select all 248 matching" when the page is partial, and keeps a clear "Cancel selection".
- **Sticky header** on long tables; horizontal scroll inside the table container (never the whole page) with the identifier column frozen when the table is wide.
- **Zebra striping** only when rows are wide and dense; otherwise use row dividers. Never both strong borders and stripes.
- **Inline edit** only for fields users change often and one at a time; show edit affordance on focus/hover and keep a non-hover path.

## Filters
- Filters that change the result count apply immediately on desktop (with a debounced count); on mobile, collect them in a sheet with "Show N results".
- Show the count of matches whenever possible, and never let a filter combination lead silently to an empty table: the empty state names the active filters and offers "Clear filters".
- Persist filters in the URL so the view can be shared, reloaded, and returned to with Back.
- Faceted filters show their options' counts when available; disable or hide options with zero results instead of letting users click into empty results.

## Create / Edit Forms
- **One column** by default; put two fields side by side only when they are short and conceptually one unit (city + state, start + end date, quantity + unit).
- **Group** fields into sections with headings in the order the task happens; long forms get an in-page section nav or steps, but avoid wizards for experts who fill the form daily.
- **Labels above fields** (fastest to scan, survives long translations and zoom); hint text below the label, before the input, when it changes how the user fills the field.
- **Field width reflects expected input length** (postal code short, address long): width is a signifier.
- **Mark the minority:** if most fields are required, mark the optional ones "(optional)"; if most are optional, mark the required ones. Explain the convention once if it is not obvious.
- **Defaults:** prefill everything the system already knows; choose safe defaults; never pre-check consent.
- **Validation:** validate on blur for format, on submit for completeness; show errors inline below the field with text and an icon; on submit failure show an error summary at the top that links to each field and move focus to it. Keep all entered data.
- **Actions:** primary at the end of the form, aligned with the fields' left edge (or right-aligned in a sticky footer for long forms, consistently across the product); "Cancel" as a secondary or tertiary action; no "Reset" button. Disable the primary action only while submitting, not as a way to signal invalid input (users cannot tell why it is disabled).
- **Unsaved changes:** warn before leaving a dirty form; long forms autosave drafts when the domain allows.
- **Money, quantities, dates:** show the unit or currency next to the input, accept the user's locale format (comma decimals in pt-BR), and format on blur.

## Record Detail Page
- **Header:** record identity (type + number + name), status badge, key facts (customer, total, dates), and the actions valid for the current status. Status-driven actions follow the lifecycle ("Approve", "Post", "Cancel order"); the most likely next step is the primary action.
- **Body:** read-only label/value pairs in a grid, grouped by topic; tabs only when the sections are independent and long (Items, Payments, History). Related records as links, never as plain text IDs.
- **History / audit trail:** a chronological timeline with who, what, and when, in the user's time zone.
- **Edit:** either inline section edit ("Edit" per section) or a dedicated edit page, consistent across the product.

## Destructive and Irreversible Actions
- Place destructive actions away from the primary action (overflow menu or a "Danger zone" section), styled as secondary until the confirmation step.
- Prefer **undo** for reversible deletions ("Order archived. Undo").
- For irreversible actions, confirm in a dialog that names the object and the consequence ("Delete 3 invoices? This cannot be undone."); the confirm button repeats the verb ("Delete 3 invoices"), never "OK"/"Yes". For high-stakes deletions (a company, all data), require typing the object name.

## Settings Pages
- Group settings by the user's mental model (Profile, Company, Billing, Notifications, Integrations, Users and permissions), with a stable left nav or section list.
- Settings that apply immediately use switches and confirm with an inline "Saved"; settings that need Save live in a form with one Save button per section, never one global Save for a long page.
- Every setting has a label that says what happens when it is on, plus a one-line description only when the consequence is not obvious.

## Dashboards
- Start from decisions: each figure answers "what do I need to know or do now?". Pair each figure with its comparison (vs. last period, vs. target) and a link to the list behind it.
- Order by importance, top-left first; put exceptions and items needing action (overdue, low stock, pending approval) before vanity totals.
- Charts follow the data: lines for trends over time, bars for comparing categories, tables when exact values matter. Label axes and units, start bar axes at zero, use direct labels instead of legends when possible.
- Every widget has loading, empty, and error states, and a timestamp or period label.

## Sources
- IBM Carbon Design System: Data table, Forms, Notifications, Empty states patterns (carbondesignsystem.com).
- Atlassian Design System: Forms, Messaging, Tables guidance (atlassian.design).
- Shopify Polaris: Index table, Resource details, Bulk actions, Filters patterns (polaris.shopify.com).
- GOV.UK Design System: Question pages, Error summary, Error message, Check answers patterns (design-system.service.gov.uk).
- Nielsen Norman Group: "Data Tables: Four Major User Tasks", "Filters vs. Facets", "Website Forms Usability: Top 10 Recommendations", "Confirmation Dialogs Can Prevent User Errors — If Not Overused".
- Material Design 3: Density guidance (m3.material.io).

# Redesign inside an existing design system: a sales orders list

**Mode:** Redesign. **References loaded:** `design-system-adapter.md`, `heuristics-and-cognition.md`, `anti-slop.md`, `data-heavy-patterns.md`, among others.

This example tests what matters most in a real product: redesigning an old screen so it matches the system the rest of the app already uses.

Stock Claude Code made the starting point in two separate runs, so the orders page was written without knowing the design system, the way an older screen would have been:

1. [`prompts/1-generate-system.txt`](prompts/1-generate-system.txt) built the design system of an ERP's admin app (`styles/tokens.css` and `styles/components.css`) and its customers list, [`customers.html`](before/customers.html).
2. [`prompts/2-generate-orders.txt`](prompts/2-generate-orders.txt) built the sales orders list, [`orders.html`](before/orders.html), as a self-contained page with its own styles.

Both were put in one folder, and the [redesign prompt](prompts/3-redesign.txt) went to Claude Code twice, once without the skill and once with it:

> orders.html is the sales orders list of our app. Redesign it so it is easier to scan and use. Keep the same data and features, and overwrite orders.html.

The prompt doesn't mention the design system or the skill. The skill triggered on its own.

| The system's customers list | Orders before | Redesigned without the skill | Redesigned with the skill |
| :---: | :---: | :---: | :---: |
| [![Customers list](screenshots/system-customers.png)](screenshots/system-customers.png) | [![Before](screenshots/before.png)](screenshots/before.png) | [![Without the skill](screenshots/without-skill.png)](screenshots/without-skill.png) | [![With the skill](screenshots/with-skill.png)](screenshots/with-skill.png) |
| [`before/customers.html`](before/customers.html) | [`before/orders.html`](before/orders.html) | [`without-skill/orders.html`](without-skill/orders.html) | [`with-skill/orders.html`](with-skill/orders.html) |

## What differs

Both redesigns found `styles/` and moved the page onto the system's tokens and components, with no color literals left and statuses mapped to the system's five tones. That is a fair result for stock Claude Code. The differences are in what each did with the screen, and in whether it checked the result:

| | Before | Without the skill | With the skill |
| :--- | :--- | :--- | :--- |
| Styles | Own green theme, 71 color literals, 11 font sizes, 6 weights | System tokens | System tokens, 2 weights |
| Fits a 1440px screen | Yes | **No: the Total column is cut off at the right edge** | Yes, checked in screenshots |
| Status filter | 9 tabs, scrolling sideways with a hidden scrollbar | The same 9 tabs | A Status select with the count of each status, next to Período and Pagamento |
| Rows | Customer names wrap to 2–3 lines, uneven heights | One line | One line; long names end in "…" and show in full on hover |
| Total | In the middle of the table | Last column | Last column, right-aligned |
| Row actions | 3 icon buttons per row, Cancel next to Duplicate | A `⋯` menu, in the column that is cut off | A `⋯` menu: view, duplicate, then cancel after a divider; orders that can't be cancelled say why |
| Copy | "Acompanhe, filtre e gerencie os pedidos dos seus clientes." | Kept | Removed: it only repeated the title |
| Status colors | 8 colors | The system's 5 tones | The system's 5 tones |
| Empty state | One generic message | Names the search and filters, offers "Limpar filtros" | Names the filters, offers "Limpar filtros", and has a separate first-use message |
| Cancel confirmation | "Cancelar pedido?" | "Cancelar pedido?" | Title and button name the order ("Cancelar pedido #10629"); focus starts on "Voltar" |
| Toasts with actions | Vanish after 4.5 s | Vanish after 4.5 s | Pause while hovered or focused |

## Verification

The skill took screenshots at 1440 and 390 px wide and looked at them before answering. It said it could not click through the menu, dialogs and empty state in a browser, because only screenshots were allowed in this run.

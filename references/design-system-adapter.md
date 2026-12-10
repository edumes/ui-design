# Working Inside a Project's Design System

Read this reference at the start of every task in a project that already has UI code, when running a consistency sweep across screens, or when asked to write a project adapter (a document that tells this skill how the project's design system works). The skill's generic rules say *what* a good screen does; the project's system says *how this product does it*. Slop starts the moment the two are confused.

## Precedence

1. **The user's instructions** for this task.
2. **The project adapter** (see below) and the project's own rules files (`AGENTS.md`, `CLAUDE.md`, `DESIGN.md`, frontend docs).
3. **The project's existing system**: tokens, components, layout shell, and its best existing screens.
4. **This skill's generic rules.**

Exception: usability and accessibility floors (WCAG AA, visible focus, keyboard access, labels, no color-only meaning, no deceptive patterns) are never traded away for consistency. When the system itself violates one, follow the system everywhere else, fix the violation at its source if it is in scope (the token or the component, not a local override), and report it.

## Finding the Adapter

Look, in this order, and stop at the first hit:
1. A skill or doc that names itself the UI/design adapter of the project (for example `.agents/skills/*ui*`, `.claude/skills/*ui*`, `docs/**/design*`, `DESIGN.md`).
2. Frontend rules in `AGENTS.md`/`CLAUDE.md` or a docs page about styles, tokens, or components.
3. Nothing found: build a **system inventory** yourself (next section) before designing, and offer to save it as an adapter.

## Building a System Inventory

Read, don't guess. Collect:
- **Tokens:** where colors, spacing, radius, type, shadows, and motion are defined (CSS variables, Tailwind config/theme, token files); the semantic names (`primary`, `muted`, `destructive`, `border`, `ring`…); dark mode and theme mechanisms; any white-label or brand tokens that must not be overridden.
- **Components:** the UI component directory (for example `components/ui`), each component's variants and sizes, and the project's composite components (data table, page header, form field, empty state, confirm dialog, filters).
- **Layout shell:** the app layout, page header, breadcrumbs, content width and padding, sidebar, how routes declare titles.
- **Patterns:** 2–3 of the best existing screens per type (list, form, detail, settings, dashboard). Pick the most recent and most reused, not the oldest.
- **Copy and i18n:** language(s), casing convention, where translation keys live, the tone of existing labels.
- **Icons and motion:** the icon library and the animation utilities in use.
- **Verification:** how to run the app locally, the dev URL, test accounts or seed data, and any visual or a11y tests.

## Writing a Project Adapter

An adapter is a short document, versioned in the project, that this skill reads first. It contains decisions and pointers, not a copy of the code. Keep it under ~300 lines; link to source files instead of pasting them. Recommended sections:

1. **Precedence and scope:** which folders it covers; which project rules override it.
2. **Tokens:** where they live, the semantic names to use per role, what is forbidden (raw colors, arbitrary values), how to add a token if truly needed.
3. **Components:** which component to use for each need (button variants by hierarchy, inputs, select vs. combobox, dialog vs. sheet, toast, badge by status, table, empty state), and composites that already solve whole patterns.
4. **Canonical screen patterns:** for each screen type, the reference implementation file(s), its structure (header, toolbar, content, actions), density, and the rules specific to the product (for example "status-driven actions in the record header", "filters persist in the URL").
5. **Copy:** language, casing, button verb conventions, i18n procedure, glossary of domain terms.
6. **Verification:** how to start the app, the routes to check, how to log in with test data, which tests to run.
7. **Known gaps and debts:** components that are missing or have known accessibility problems, so the skill flags instead of copying them.

## Consistency Sweep

Use when asked to align screens or to find divergences:
1. Group the screens by type (all list pages, all forms, all detail pages).
2. For each group, choose or confirm the canonical implementation (from the adapter, or the best existing one; state why).
3. Compare every screen against the canonical one along fixed axes: layout shell and header, primary action placement and label, toolbar (search, filters, saved views), table conventions (identifier column, alignment, row actions, bulk bar, pagination), form layout (columns, labels, required marking, validation, action placement), states (loading, empty, error, no permission), copy conventions, tokens/components used.
4. Report a matrix (screens × axes) with each divergence marked, then fix by moving the divergent screen to the canonical pattern. When the shared need appears in three or more screens, propose extracting a shared component instead of fixing each copy.
5. When the canonical pattern itself is wrong by the usability rules, say so first and fix the pattern before propagating it.

## Gaps in the System

When the screen needs something the system does not have:
1. Try composing it from existing components and tokens.
2. If composition would produce a one-off that other screens will also need, **do not** build it inside the screen. Propose a new shared component (name, API, variants, where it lives) as a separate item, and use the closest existing component meanwhile, or ask the user when the gap blocks the task.
3. Never add a token, variant, or global style as a side effect of a screen change without saying so.

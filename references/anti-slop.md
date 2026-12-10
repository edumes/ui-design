# Anti-Slop: Generic AI Output to Detect and Remove

Read this reference on every new screen, redesign, and audit. "Slop" is output that looks plausible but was produced by defaults instead of decisions: it ignores the product's design system, decorates instead of communicating, and fills space with words nobody needs. Each item below is a finding in audits and a thing to remove in redesigns. The test for every element is the same: **can you name the user need or system rule that put it there?** If not, it is slop.

## 1. Ignoring the System

The worst kind, because it compounds: each one-off makes the next screen less consistent.

| Slop | Do instead | How to detect |
| :--- | :--- | :--- |
| Raw colors (`#6366f1`, `bg-blue-500`, `rgb(...)`, `text-gray-400`) where the project has semantic tokens | Use the semantic token for the role (`primary`, `muted-foreground`, `destructive`, `border`) | Search the diff for hex/rgb/hsl literals and palette utility classes |
| Arbitrary values (`p-[13px]`, `mt-[22px]`, `text-[15px]`, `rounded-[10px]`, inline `style={{...}}`) | Use the spacing, type, and radius scales | Search for `-[` in class names and `style=` |
| Hand-rolled buttons, inputs, modals, dropdowns, badges, tables built from `div`s | Use the project's components and their variants | Compare JSX elements against the component library directory |
| A new variant or look for something the system already has a pattern for | Copy the canonical screen of the same type (see the system adapter) | Compare against 2–3 existing screens of the same type |
| New icon set, font, shadow, or animation not used elsewhere | Use the project's icon set and existing tokens | Check imports and CSS |
| Labels and messages hardcoded where the project uses i18n | Add keys in the project's translation files | Search for literal strings in JSX |
| Breaking the project's layout shell (own header, own page padding, own breadcrumbs) | Use the existing page layout components | Compare with sibling routes |

## 2. Template Visuals

| Slop | Why it hurts | Do instead |
| :--- | :--- | :--- |
| Purple/indigo/blue gradients on backgrounds, buttons, headings, or text (`bg-clip-text`) | Decoration with no meaning; signals "generated"; often fails contrast | Flat surfaces from the system palette; color only for meaning (primary action, status, selection) |
| Glassmorphism, blur backdrops, glowing borders, neon shadows | Hurts contrast and legibility; costs performance | Plain surfaces; elevation only from the system's shadow scale for things that float (menus, dialogs) |
| Every block in a card; cards inside cards; card + border + shadow + background at once | No hierarchy left; wastes space; adds noise | One level of container at most; group with spacing and headings; content can sit on the page background |
| Huge radius on everything (`rounded-2xl`/`3xl` on inputs, tables, and buttons alike) | Ignores the product's personality setting | The system's radius tokens, applied consistently by component size |
| Emoji as icons or bullet points (🚀 ✨ 📊 ✅) | Inconsistent rendering, no accessible meaning, unprofessional in a business tool | The project's icon set, only when an icon adds recognition; otherwise no icon |
| An icon on every heading, label, menu item, and button | Icons stop carrying information when everything has one | Icons where they speed recognition (common actions, navigation, status); text alone elsewhere |
| Colored circles behind icons, icon "chips" in every card header | Pure decoration | Remove; or a plain icon in the muted color |
| Centered everything: headings, paragraphs, forms, tables | Breaks scanning; long centered text is hard to read | Left-align content in application UI; center only short, standalone content (empty states, a sign-in card) |
| Hero sections, big marketing headlines, and taglines inside the application | The user is here to work, not to be sold to | Page name + primary action; context only if it helps the task |
| Decorative stat cards with up/down arrows and invented percentages | Fake precision; draws attention away from work | Only figures the user decides with, with a real comparison; otherwise remove |
| Animated gradients, pulsing badges, bouncing elements, hover lifts on static cards | Motion without meaning distracts and fails reduced-motion | Motion only for feedback and spatial continuity, short (≤ 200 ms for UI), respecting `prefers-reduced-motion` |
| Fake avatars, placeholder people, lorem ipsum, "John Doe", round numbers everywhere | The layout is never tested against real data | Realistic data: long names, accents (João, Conceição), large and zero values, missing fields |
| Uniform grid of identical cards for heterogeneous content | Hides real differences in importance | Structure from the content's hierarchy |

## 3. AI Copy

| Slop | Example | Do instead |
| :--- | :--- | :--- |
| Welcome and happy talk | "Welcome back! 👋 Here's what's happening with your business today." | Nothing, or the page name |
| Subtitles that restate the title | "Customers — Manage your customers" | Delete; or one line with information the title lacks ("248 active, 12 overdue") |
| Selling the feature inside the product | "Effortlessly manage your inventory with powerful tools" | Delete |
| Vague buttons | "Submit", "OK", "Confirm", "Continue", "Get started" in operational screens | Specific verbs + object: "Save customer", "Post invoice", "Delete 3 orders" |
| Over-explaining | Paragraph of instructions above a three-field form | Labels and hints that make instructions unnecessary |
| Inflated or emotional microcopy | "Oops! Something went wrong 😢", "Awesome! You did it! 🎉" | Plain, calm: "Couldn't save. Try again." / "Customer saved." |
| Title Case Everywhere, Exclamation marks! | "Create New Purchase Order!" | The product's casing convention (usually sentence case), no exclamation marks |
| Mixed languages or untranslated strings | "Salvar changes" | One language per locale, through the i18n system |
| Jargon from the code | "Entity", "Record ID", "Payload", "null" | The domain's words |

## Slop Scan Procedure

Run on every diff before delivering:
1. **Token scan:** search the changed files for color literals, palette classes, arbitrary values, and inline styles. Each hit is replaced by a token or justified.
2. **Component scan:** every interactive element comes from the component library or is flagged as a gap.
3. **Decoration scan:** for each gradient, shadow, icon, border, container, and animation, name its purpose. Remove the ones without one.
4. **Copy scan:** read every string aloud. Delete what restates, sells, welcomes, or explains the obvious; make every button a specific verb.
5. **Neighbor comparison:** put the screen next to an existing screen of the same type. If someone could tell which one was "made by AI", fix the difference.

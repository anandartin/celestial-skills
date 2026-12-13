# Jupiter Admin Kit — Celestial core foundations

Part of the Jupiter Admin Kit design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for anything structural the sections above do not settle: the shared ladders, grid, breakpoints, motion and token contract. Every value here comes from the same tokens as `tokens.json`.

## Celestial core foundations (included)
This brand sits on Celestial core v2.2. The shared rules are included here so this file works on its own.

Shared by every Celestial design skill. Locked values live here once; a brand SKILL.md documents only its deltas and never restates core.

### Spacing
Base unit 4px. Scale: 0, 4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96, 128, 160px. Components use only scale values.

### Grid and layout
| Breakpoint | Min width | Columns | Gutter | Page margin |
|---|---|---|---|---|
| Mobile | 0px | 4 | 16px | 16–20px |
| Tablet | 640px | 8 | 24px | 32px |
| Desktop | 1024px | 12 | 24px | 32–40px |
| Wide | 1440px | 12 | 32px | auto · max 1120 / 1200 / 1280px |

Changes since v1.0 (no v1.0 value changed; v2.0 removed the v1.0–v1.6 colour token names, each listed with its replacement under *Colour tokens*; v2.1 changed two generated colours, info text and the chart series, so both pass their contrast checks): Component size ladder: SM / MD / LG / XL around the brand control height, plus selection, icon, avatar and overlay sizes; Opacity scale for scrims, tints and disabled states; Tonal step names 50–950 for colour ramps; Paragraph spacing; Borders drawn inside the element; Colour roles: info, link, visited link, scrim, inverse; States: selected, read-only, expanded, visited, dragging and drop target; Component specs for every core component, including date picker, rating, avatar, list, link and header; v1.2: AI interaction components for the HAI framework — AI label, mode indicator, decision card, activity and undo, standing rules, AI states and handover, receipt; v1.3: search, multiselect, tags, inline loading, toast notification, popover, progress indicator, side navigation, tree view, structured list, selectable tile and code snippet; checkbox ticks, indeterminate dashes and radio dots specified; v1.4: patterns for common actions, dialogs, disclosures, empty states, filtering, global header, loading, sign-in, notifications, disabled and read-only states, and the text toolbar; v1.5: semantic foundation roles for every brand, resolved to primitives in tokens.json, Tailwind and SKILL.md — text roles (display to code, with mobile sizes), spacing roles (inset, stack, inline, section, by density), radius, border, elevation and motion roles (with reduced-motion fallbacks), layout roles and breakpoints, tonal ramps 50–950 and state colours; v1.6: dark mode — every design skill carries the same colour roles in a second mode (its own dark palette, or one generated from its light colours), in tokens.json, a dark tokens file, the Tailwind theme and SKILL.md, with one set of rules for dark surfaces, text, brand colours, focus and logos; v1.7: semantic colour tokens — tokens.json colours in three layers in the W3C design-tokens format: palette steps hold the only raw values, semantic roles by job reference them, and component tokens (button, input, checkbox, radio, switch, card, badge, link, nav, alert, toast, focus) reference the roles; the v1.0–v1.6 colour names stay as deprecated references with the same values, and a resolved copy ships beside each token file; v2.0: the v1.0–v1.6 colour token names (surface.*, ink.*, line colours, accent, secondary, action.primary-bg …, status.*, state colours, deck.*, the top-level named.* and the color.action ramp) are removed — each maps to one v2.0 token (a table under Colour tokens); modes.dark and themes.* in tokens.json carry the semantic roles by their v2.0 names; custom components get component tokens (custom.<component>.<part>) that point at semantic roles, and their shipped markup uses them as CSS variables; v2.1: every core component has an id (core:<name>), an atomic level and what it is composed of; Progress and loading is split into Progress bar, Spinner and Skeleton (core:progress-and-loading stays as an alias); active and pressed, and focus-visible and focus, name the same state; info text has its own value that reads 4.5:1 on the info tint; chart series all reach 3:1 on the page and card, and series 2 is the secondary brand colour when it stands apart; a custom component may name the core component it restyles (variantOf); v2.2: ten categories (Actions, Inputs, Navigation, Feedback and status, Data display, Containers, Overlays, Data visualisation, Content, AI); thirteen families, each a component and its types (a stat card is a card); seven data visualisation components (line, bar and donut charts, sparkline, legend, stat card, meter) and seven content components (heading, text, quote, icon, image, divider, logo); the 18 core patterns and 10 page sections have ids (pattern:core-<name>) and the components they are made of; a template is made of components and patterns, and a pattern of components; a custom component may name its family.

### Ladders (brands pick a step, never invent a value)
- Control height: 32 / 36 / 40 / 44px — inputs, buttons and selects share one height per size.
- Control radius: 2 / 4 / 6 / 8 / full. Card radius: 8 / 12 / 14 / 16 / 24px. Rule: card radius ≥ control radius; nested radius = outer radius − padding.
- Type scale ratio: 1.2 / 1.25 / 1.333 from a 16px base (14px in dense apps): caption, body, body-lg, h6 → h1. Line height 1.4–1.5 body, 1.0–1.2 display.
- Density: Compact / Default / Comfortable. Border width: 0.5 / 1 / 1.5px, drawn inside the element so a border never changes its size.

### Component sizes
- Controls (buttons, inputs, selects, tabs, menus): SM = control height − 8px · MD = the control height · LG = + 8px · XL = 56px for touch-first and hero actions. Anything under 44px keeps a 44px hit area on touch screens.
- Checkbox, radio and switch: 16 / 20 / 24px. Icons: 12 / 16 / 20 / 24 / 32 / 48px. Avatars: 24 / 32 / 40 / 48 / 64 / 96px.
- Modal widths: 320 / 480 / 600 / 800 / 1024px or full screen. Drawer widths: 280 / 400 / 600 / 800px or full.

### Opacity, tones and paragraphs
- Opacity: hairline 0.04 · subtle 0.08 · soft 0.12 · muted 0.16 · strong 0.24 · bold 0.32 · scrim 0.48 · heavy 0.64 · dense 0.8. Scrims use 0.48 on light themes and 0.64 on dark; disabled controls use 0.45.
- Tonal steps: every colour ramp is named 50–950 (50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950). Each step has a fixed lightness (CIELAB L* 97 / 94 / 86 / 77 / 66 / 55 / 45 / 36 / 27 / 19 / 12), the same in every family: 600 and darker read as text on white (4.5:1), 500 as a graphic (3:1). A colour keeps its exact value at the 100–900 step nearest its lightness — usually 500, 600 or 700 — and `color.<ramp>.base` names that step.
- Paragraph spacing: tight 4px · compact 8px · default 12px · reading 16px · long-form 24px. Body copy uses default; long reading uses reading.
- Smallest text is 12px; body text is 16px on mobile.

### Semantic roles (v1.5)
Every brand names the same roles, so a design or an agent asks for the job, not the value. Each role resolves to a primitive; both are in the brand's `tokens.json`, its Tailwind theme and its SKILL.md.
- Text: display, heading-xl, heading-lg, heading-md, heading-sm, body-lg, body-md, body-sm, label, caption, code — each with size, mobile size, line height, weight and tracking.
- Spacing: inset (padding inside a component), stack (vertical gaps), inline (horizontal gaps) at xs–xl, and section; values follow the density dial (Compact / Default / Comfortable).
- Radius: control, field, badge, box, surface, overlay, popover, nested, round. An inner corner is never larger than its parent.
- Border: divider and surface (decorative); field, selected, error and focus (functional, 3:1).
- Elevation: surface, card, raised, overlay, modal, toast — a shadow by the depth dial and a z-index each.
- Motion: feedback, transition, enter, exit, loading — with what remains under reduced motion.
- Layout: breakpoints mobile, tablet, desktop, wide; container, reading, columns, gutter, margin.
- Colour: tonal ramps 50–950 behind the colour roles (each colour at the step its lightness belongs to, `color.<ramp>.base`) and states (hover, pressed, selected, focus, disabled).

### Dark mode (v1.6)
Every design skill has two colour modes, light and dark. The roles are the same in both; only colour values change. Type, spacing, radius, borders' widths, motion and layout are shared.
- Source: a skill carries its own dark palette (`modes.dark`, with the same role wording as its light colours) or one is generated from its light palette by the rules below.
- Page and surfaces: the page is a dark grey in the brand's own neutral hue, never pure black. Cards step lighter than the page and bands lighter again — on dark, depth is a lighter surface, not a darker shadow.
- Text: off-white, never pure white, at three levels (headings, body, muted). The minimums are the same as in light: text 4.5:1, UI parts, field borders and focus 3:1, measured on the page, the card and the band.
- Brand, secondary and status colours keep their hue and their role; they are lighter and a little less saturated so they read on dark. A filled button always carries a label at 4.5:1; status is never colour alone.
- Focus is a ring in the focus colour. A highlight fill is a light-page pattern and is not used on dark.
- Logo and images: use the brand's dark-background logo, or its one-colour version where its own colour falls below 3:1. Never invert a photo or a full-colour logo.
- Choosing the mode: follow the person's system setting unless they choose a mode, and remember their choice.
- Where it lives: `modes.dark` in `tokens.json`, the whole file in dark as `assets/tokens.dark.json`, a `.dark` / `[data-theme="dark"]` block in the Tailwind theme, and the *Dark mode* section of the skill's SKILL.md.

### Semantic colour tokens (v1.7, names final in v2.0)
Colour tokens come in layers, in the W3C design-tokens format. Each layer points only at the one below it, so a brand changes its palette, a mode or sub-brand changes which steps the roles point at, and a component changes one token — never all three at once.
- Palette: the only raw colours — tonal ramps (`color.brand`, `color.secondary`, `color.neutral`, `color.success`, `color.warning`, `color.error`, `color.info`, and `color.button` when the button isn't the brand colour), `color.white` / `color.black`, `color.named.*`. Every step has a set lightness in every family, so 600 and darker read as text on white; each colour keeps its exact value at the step its lightness belongs to, named by `color.<ramp>.base`. A role's exact colour is pinned on its ramp: it replaces a step it matches within ΔE 1 (never the base step) or becomes a between step such as `color.brand.650`.
- Semantic roles, by job: `color.background` (canvas, subtle, inverse), `color.surface` (default, raised, selected, hover, pressed), `color.text` (primary, body, secondary, disabled, inverse, link, link-visited, on-selected), `color.icon` (primary, secondary, disabled), `color.border` (subtle, default, strong, selected, error), `color.action` (primary, secondary, destructive — background default / hover / pressed and text; outline; ghost), `color.feedback` (success, warning, error, info — default and subtle), `color.focus` (ring, halo), `color.overlay` (scrim), `color.chart` (1–6). Each is a `{reference}` to a palette step; none holds a raw value.
- Component tokens, by part: `button` (primary, secondary, destructive, outline, ghost), `input`, `checkbox`, `radio`, `switch`, `card`, `badge`, `link`, `nav`, `alert`, `toast`, `focus` — each a `{reference}` to a semantic role, never to a palette step. Dark mode and sub-brands change the palette and the roles; component tokens are the same in every theme.
- A token never has children: states sit beside `.default` (`color.action.primary.background.hover`, `button.primary.background.hover`).
- Disabled controls are still drawn at the disabled opacity; `color.text.disabled` and `color.icon.disabled` are that result as a colour, for tools that need one, and are exempt from contrast.
- Use the nearest layer: components read their component tokens, layouts read semantic roles; a palette step is for illustrations and tints no role covers, and for the logo (`color.brand.base`).
- Custom components (a skill's own, beyond the core set) get component tokens too: `custom.<component>.<part>` (`custom.fab.accent` → `{color.action.selected.background}`), one for each colour the component draws with, and their markup in SKILL.md uses them as CSS variables from `assets/tailwind.css`.
- Core v2.0 removed the v1.0–v1.6 names (`surface.*`, `ink.*`, the `line` colours, `accent`, `secondary`, `action.primary-bg` …, `status.*`, the `state` colours, `deck.*`, the top-level `named.*`, the `color.action` ramp). Each skill's *Colour tokens* section lists every old name with its v2.0 token.
- Tools that can't follow references read `assets/tokens.resolved.json` (and a `.resolved.json` beside every other token file): the same tree, every value resolved.

### Elevation
- Level 0 · flat — page
- Level 1 · card — cards, tiles
- Level 2 · raised — hover, dragged
- Level 3 · popover — menus, tooltips
- Level 4 · modal — dialogs, sheets
The brand's depth dial decides whether a level renders as a hairline, a background step or a shadow.

### Motion
- 120ms · micro — hover, toggle, focus
- 200ms · standard — expand, reveal, tab change
- 320ms · enter / exit — dialogs, drawers, page
Respects prefers-reduced-motion. Brands choose the easing curve only.

### Accessibility
- 4.5:1 contrast for body text, 3:1 for large text and UI parts
- Visible focus on every interactive element (ring colour is the brand's only choice)
- 44px touch targets on mobile
- No meaning carried by colour alone — pair with a label, icon or shape
- Respects prefers-reduced-motion

### Brand colours
Every brand declares two brand colours. The **primary** (the accent) carries the primary action, outline buttons, the logo and the key figure. The **secondary** balances it: the secondary button, secondary badges, the second data series and secondary highlights, about one part to four. A brand with no secondary of its own takes the primary's complement, made legible at 4.5:1. Never give the two equal weight side by side.

### Colour roles (added in v1.1)
Besides surfaces, ink, the two brand colours and status, every brand fills: **info** (informational state, 4.5:1), **link** and **visited link**, **scrim** behind modals and drawers, and an **inverse** surface and ink for tooltips and toasts. Without values of its own a brand gets them from its tokens.

### Component states
Every component specifies the states that apply to it: default, hover, focus-visible, active, disabled, loading, error (inputs), success (inputs), selected, read-only (inputs), expanded / open, visited (links), dragging / drop target. *default* is the resting state (not *enabled*). *active* and *pressed* name the same state, as do *focus-visible* and *focus*; tools may use either. Core defines which token each state reads; brands only supply the token values.

### Button types and states
Five types — primary, secondary, dark, outline and ghost — share one state model, each from its own colour: hover one step deeper, active one step further with a 1px nudge (outline and ghost tint their own colour instead), focus-visible a 2px ring offset 2px, disabled 45% opacity with `aria-disabled`, loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state. A brand whose secondary button is an outline says so (`secondaryButton: outline`); its secondary colour then becomes an accent button.

### Logo
The mark keeps its own colour only where it reaches 3:1 against the background; otherwise it is one solid colour. A brand's own dark-background logo, or the colour its guidelines give for dark, is used on ink and dark screens. Without a supplied logo a brand uses a placeholder (an initial tile) and says so.

### Z-index
base 0 · sticky 100 · dropdown 200 · overlay 300 · modal 400 · toast 500

### Token classification
| Token / decision | Class | Who sets it | Brand may change |
|---|---|---|---|
| Spacing unit (4px) and scale | Locked | Core | Nothing |
| 12-column grid, gutters, breakpoints | Locked | Core | Nothing (may pick max width 1120 / 1200 / 1280px) |
| Touch target minimum (44px) | Locked | Core | Nothing |
| Contrast minimums (4.5:1 text, 3:1 UI) | Locked | Core | Nothing |
| Focus ring presence and offset | Locked | Core | Colour only |
| Component anatomy and states | Locked | Core | Nothing |
| Component size ladder (SM / MD / LG / XL; selection 16 / 20 / 24px) | Locked | Core | Nothing — follows the control height |
| Opacity scale and tonal step names | Locked | Core | Nothing |
| Borders drawn inside the element | Locked | Core | Nothing |
| Button state model (every type: hover, active, focus, disabled, loading) | Locked | Core | Colours only |
| Two brand colours (primary + secondary; outline buttons take the primary) | Locked | Core | The two values |
| Logo legibility (3:1 on every background; dark-background version) | Locked | Core | Logo files and colours |
| Motion durations (120 / 200 / 320ms) | Locked | Core | Easing curve choice |
| Z-index scale | Locked | Core | Nothing |
| Control height | Tunable | Brand picks step | 32 / 36 / 40 / 44px |
| Control radius | Tunable | Brand picks step | 2 / 4 / 6 / 8px / full |
| Card radius | Tunable | Brand picks step | 8 / 12 / 14 / 16 / 24px |
| Type scale ratio | Tunable | Brand picks step | 1.200 / 1.250 / 1.333 |
| Density (padding step) | Tunable | Brand picks step | Compact / Default / Comfortable |
| Border width | Tunable | Brand picks step | 0.5 / 1 / 1.5px |
| Colour palette | Free | Brand | Any, mapped to semantic roles, with a primary and a secondary brand colour |
| Typefaces and weights | Free | Brand | Any, mapped to display / body / mono |
| Heading tracking and case | Free | Brand | Any |
| Rule style (solid / dashed) | Free | Brand | Any |
| Icon set and stroke | Free | Brand | Phosphor / Lucide / Core Line / custom |
| Logo, voice, imagery | Free | Brand | Any |
| Signature patterns | Free (extension) | Brand | New components built from core primitives |

A value outside its class is an override: allowed only with a written reason in the brand's SKILL.md and a conformance flag in Celestial.

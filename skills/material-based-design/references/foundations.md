# Material-based — Foundations in detail

Part of the Material-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours. Every value here comes from the same tokens as `tokens.json`.

## Text roles
Use text by role, never by raw size: every role below is a token in `tokens.json` (`type.role.*`) and a Tailwind class (`text-<role>`). 15 of 16 roles carry Material-based's own values; the rest are derived from its body size and type ratio.

| Role | Use it for | Font | Size (mobile) | Line height | Weight | Tracking | Tokens |
|---|---|---|---|---|---|---|---|
| `display` | Hero and campaign headlines, one per page | Roboto | 57px | 1.123 | 400 | -0.004em | `size.1200` · `line-height.100` · `weight.regular` · `letter-spacing.tight` |
| `heading-xl` | Page title (h1) | Roboto | 32px | 1.25 | 400 | 0 | `size.900` · `line-height.400` · `weight.regular` · `letter-spacing.normal` |
| `heading-lg` | Section heading (h2) | Roboto | 28px | 1.286 | 400 | 0 | `size.800` · `line-height.600` · `weight.regular` · `letter-spacing.normal` |
| `heading-md` | Sub-section and card-group heading (h3) | Roboto | 24px | 1.333 | 400 | 0 | `size.700` · `line-height.700` · `weight.regular` · `letter-spacing.normal` |
| `heading-sm` | Card title and small heading (h4) | Roboto | 22px | 1.273 | 400 | 0 | `size.600` · `line-height.500` · `weight.regular` · `letter-spacing.normal` |
| `body-lg` | Lead paragraph and intro text | Roboto | 16px | 1.5 | 400 | +0.031em | `size.500` · `line-height.1000` · `weight.regular` · `letter-spacing.wide-4` |
| `body-md` | Default body text and form values | Roboto | 14px | 1.429 | 400 | +0.018em | `size.300` · `line-height.800` · `weight.regular` · `letter-spacing.widest` |
| `body-sm` | Supporting body text, table cells, help text | Roboto | 12px | 1.333 | 400 | +0.033em | `size.200` · `line-height.700` · `weight.regular` · `letter-spacing.wide-5` |
| `label` | Buttons, field labels, tabs and chips | Roboto | 14px | 1.429 | 500 | +0.007em | `size.300` · `line-height.800` · `weight.medium` · `letter-spacing.wide` |
| `caption` | Captions, meta and timestamps | Roboto | 12px | 1.333 | 500 | +0.042em | `size.200` · `line-height.700` · `weight.medium` · `letter-spacing.wide-6` |
| `code` | Code, IDs and tabular figures | Roboto Mono | 15px | 1.5 | 400 | 0 | `size.400` · `line-height.1000` · `weight.regular` · `letter-spacing.normal` |
| `display-md` | Display medium | Roboto | 45px | 1.156 | 400 | 0 | `size.1100` · `line-height.200` · `weight.regular` · `letter-spacing.normal` |
| `display-sm` | Display small | Roboto | 36px | 1.222 | 400 | 0 | `size.1000` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |
| `title-md` | Title medium: list and card titles | Roboto | 16px | 1.5 | 500 | +0.009em | `size.500` · `line-height.1000` · `weight.medium` · `letter-spacing.wider` |
| `title-sm` | Title small | Roboto | 14px | 1.429 | 500 | +0.007em | `size.300` · `line-height.800` · `weight.medium` · `letter-spacing.wide` |
| `label-sm` | Label small: badges and dense labels | Roboto | 11px | 1.455 | 500 | +0.045em | `size.100` · `line-height.900` · `weight.medium` · `letter-spacing.wide-7` |

Rules: one `heading-xl` per page and never skip a level; body text stays at `body-md` or larger for reading; text resizes to 200% without loss; mobile sizes apply below 640px.

## Spacing roles
Space by role, never by raw pixels: each role is a token in `tokens.json` (`space.*`) on the 4px scale and a Tailwind value (`p-inset-md`, `gap-stack-md`). Material-based uses the **Comfortable** density; the other densities are listed for compact tables and roomy marketing pages.

| Role | Use it for | Comfortable | Token | Compact · Default · Comfortable |
|---|---|---|---|---|
| `space.inset.xs` | Inside chips, tags and tight controls | 4px | `space.1` | 4 · 4 · 4px |
| `space.inset.sm` | Inside buttons and inputs (vertical), list rows | 12px | `space.3` | 8 · 8 · 12px |
| `space.inset.md` | Inside buttons and inputs (horizontal), small cards | 24px | `space.6` | 12 · 16 · 24px |
| `space.inset.lg` | Inside cards and panels | 16px | `space.4` | 16 · 20 · 16px |
| `space.inset.xl` | Inside dialogs, sheets and hero panels | 32px | `space.8` | 24 · 32 · 32px |
| `space.stack.xs` | Label to its field, icon to its caption | 8px | `space.2` | 4 · 4 · 8px |
| `space.stack.sm` | Between related lines and list items | 12px | `space.3` | 8 · 8 · 12px |
| `space.stack.md` | Between form fields and paragraphs | 16px | `space.4` | 12 · 16 · 16px |
| `space.stack.lg` | Between groups inside a section | 32px | `space.8` | 20 · 24 · 32px |
| `space.stack.xl` | Between a heading block and its content | 48px | `space.12` | 32 · 40 · 48px |
| `space.inline.xs` | Icon to its label | 4px | `space.1` | 4 · 4 · 4px |
| `space.inline.sm` | Between chips, tags and inline actions | 8px | `space.2` | 8 · 8 · 8px |
| `space.inline.md` | Between buttons in a group | 16px | `space.4` | 12 · 12 · 16px |
| `space.inline.lg` | Between columns of a toolbar or header | 24px | `space.6` | 16 · 16 · 24px |
| `space.section` | Between page sections | 96px | `space.24` | 64 · 80 · 96px |

Rules: **inset** is padding inside a component, **stack** is vertical space between elements, **inline** is horizontal space between elements; use gap on the parent, not margins on children; related things sit closer than unrelated ones.

## Radius roles
Pick a corner by what the element is (`radius.*` in `tokens.json`, `rounded-<role>` in Tailwind).

| Role | Value | Use it for |
|---|---|---|
| `radius.control` | 9999px | Buttons, toggles and other pressable controls |
| `radius.field` | 4px | Inputs, selects and text areas |
| `radius.badge` | 8px | Badges, tags and chips |
| `radius.box` | 12px | Alerts, toasts, tooltips and other small boxes of text |
| `radius.surface` | 12px | Cards, panels and tiles |
| `radius.overlay` | 28px | Dialogs, sheets and drawers |
| `radius.popover` | 4px | Menus, popovers and dropdown lists |
| `radius.nested` | 4px | An element inside a surface: the surface radius minus its padding step, never larger than its parent |
| `radius.round` | 9999px | Avatars, pills and round icon buttons |

Nested corners: an inner corner is its parent's radius minus the padding between them, and never larger than the parent.

## Border roles
Decorative borders separate; functional borders carry meaning and must reach 3:1 (`border.*`).

| Role | Width | Style | Colour | Use it for |
|---|---|---|---|---|
| `border.divider` | 1px | solid | `#cac4d0` | Decorative: rules between rows and sections |
| `border.surface` | 0px | solid | `#cac4d0` | Decorative: the edge of cards and panels |
| `border.field` | 1px | solid | `#79747e` | Functional: inputs, checkboxes and radios (3:1 against the page) |
| `border.selected` | 2px | solid | `#6750a4` | Functional: the selected item, tab or tile |
| `border.error` | 2px | solid | `#b3261e` | Functional: a field with an error, always with a message |
| `border.focus` | 2px | solid | `#625b71` | Functional: the focus ring, offset 2px, on every interactive element |

## Elevation roles
Depth shows hierarchy, never decoration. Material-based's depth is **Layered** (`elevationRoles.*`, with the z-index each level sits on).

| Role | Shadow | z-index | Use it for |
|---|---|---|---|
| `elevation.surface` | none | 0 | The page and flat sections |
| `elevation.card` | `0 1px 3px rgba(0,0,0,.08)` | 0 | Cards and tiles; separated by this shadow |
| `elevation.raised` | `0 4px 12px rgba(0,0,0,.10)` | 100 | Hovered or dragged cards, sticky headers; separated by this shadow |
| `elevation.overlay` | `0 1px 3px rgba(0,0,0,.08)` | 200 | Menus, popovers and tooltips |
| `elevation.modal` | `0 12px 32px -8px rgba(0,0,0,.22)` | 400 | Dialogs, sheets and drawers, above a scrim |
| `elevation.toast` | `0 1px 3px rgba(0,0,0,.08)` | 500 | Toasts and snackbars, above everything |

A modal sits above a scrim; only one modal level is open at a time. On dark surfaces, lift with a lighter surface tone, not a darker shadow.

## Motion roles
Motion explains a change, never decorates (`motion.*`). With "reduce motion" on, movement is removed and only the listed fallback remains.

| Role | Duration | Easing | Use it for | Reduced motion |
|---|---|---|---|---|
| `motion.feedback` | 120ms | `cubic-bezier(0.2, 0, 0, 1)` (standard) | Hover, press, toggle and focus changes | instant |
| `motion.transition` | 200ms | `cubic-bezier(0.2, 0, 0, 1)` (standard) | Expanding, revealing, switching tabs and moving within a page | instant |
| `motion.enter` | 320ms | `cubic-bezier(0, 0, 0.2, 1)` (enter) | Dialogs, drawers, toasts and pages arriving | a short fade, no movement |
| `motion.exit` | 200ms | `cubic-bezier(0.4, 0, 1, 1)` (exit) | Dialogs, drawers and toasts leaving | instant |
| `motion.loading` | 800ms | `cubic-bezier(0, 0, 1, 1)` (linear) | Spinners and progress that loop while work is under way | kept, as it reports status |

Nothing flashes more than three times a second, and anything that moves for more than five seconds can be paused.

## Layout roles
Pages reflow at these breakpoints with no horizontal scrolling down to 320px (`breakpoint.*`, `layout.*`).

| Breakpoint | From | Columns | Gutter | Margin |
|---|---|---|---|---|
| `breakpoint.mobile` | 0px | 4 | 16px | 16px |
| `breakpoint.tablet` | 640px | 8 | 24px | 32px |
| `breakpoint.desktop` | 1024px | 12 | 24px | 32px |
| `breakpoint.wide` | 1440px | 12 | 32px | 32px |

| Role | Value | Use it for |
|---|---|---|
| `layout.container` | 1200px | The widest the page content grows; centred, with the margin either side |
| `layout.reading` | 68ch | The widest a column of running text grows |
| `layout.columns` | 12 (desktop) | Columns in the page grid |
| `layout.gutter` | 24px (desktop) | Space between grid columns |
| `layout.margin` | 32px (desktop) | Space between the content and the screen edge |

## Colour primitives and states
The tonal ramps behind Material-based's colour roles (`color.<ramp>.50–950`; 500 is the brand's own value). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#f3f1f8` | `#e7e3f0` | `#cec7e2` | `#b0a4d0` | `#8b7aba` | `#6750a4` | `#59458d` | `#483873` | `#382b59` | `#271e3e` | `#191327` |
| `secondary` | `#f2f2f4` | `#e6e5e8` | `#cdcbd2` | `#adaab5` | `#888293` | `#625b71` | `#544e61` | `#45404f` | `#35313d` | `#25232b` | `#18161b` |
| `neutral` | `#f6f6f6` | `#edeced` | `#dbd9db` | `#c4c2c5` | `#a9a5ab` | `#8e8990` | `#7a767c` | `#636065` | `#4d4a4e` | `#363437` | `#222123` |
| `success` | `#edf6f1` | `#dbece2` | `#b7dac6` | `#8bc2a2` | `#55a677` | `#1f8a4c` | `#1b7741` | `#166135` | `#114b29` | `#0c341d` | `#072112` |
| `warning` | `#f9f3eb` | `#f4e8d6` | `#e8d1ad` | `#dab47a` | `#c9913d` | `#b86e00` | `#9e5f00` | `#814d00` | `#633b00` | `#462a00` | `#2c1a00` |
| `error` | `#f9eeed` | `#f3dcdb` | `#e7bab7` | `#d78e8a` | `#c55a54` | `#b3261e` | `#9a211a` | `#7d1b15` | `#611510` | `#440e0b` | `#2b0907` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#f1eaf2` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e8e1e9` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#e9e0f2` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#6750a4` | Text and icons on the selected fill |
| `state.focus` | `#625b71` | The focus ring |
| `state.focus-soft` | `#dcd5e0` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

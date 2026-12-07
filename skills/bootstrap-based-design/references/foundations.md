# Bootstrap-based — Foundations in detail

Part of the Bootstrap-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours. Every value here comes from the same tokens as `tokens.json`.

## Text roles
Use text by role, never by raw size: every role below is a token in `tokens.json` (`type.role.*`) and a Tailwind class (`text-<role>`). 14 of 14 roles carry Bootstrap-based's own values; the rest are derived from its body size and type ratio.

| Role | Use it for | Font | Size (mobile) | Line height | Weight | Tracking | Tokens |
|---|---|---|---|---|---|---|---|
| `display` | Hero and campaign headlines, one per page | system-ui | 80px (43px) | 1.2 | 300 | 0 | `size.1300` · `line-height.200` · `weight.light` · `letter-spacing.normal` |
| `heading-xl` | Page title (h1) | system-ui | 40px (28px) | 1.2 | 500 | 0 | `size.1100` · `line-height.200` · `weight.medium` · `letter-spacing.normal` |
| `heading-lg` | Section heading (h2) | system-ui | 32px (25px) | 1.2 | 500 | 0 | `size.1000` · `line-height.200` · `weight.medium` · `letter-spacing.normal` |
| `heading-md` | Sub-section and card-group heading (h3) | system-ui | 28px (23px) | 1.2 | 500 | 0 | `size.900` · `line-height.200` · `weight.medium` · `letter-spacing.normal` |
| `heading-sm` | Card title and small heading (h4) | system-ui | 24px (22px) | 1.2 | 500 | 0 | `size.700` · `line-height.200` · `weight.medium` · `letter-spacing.normal` |
| `body-lg` | Lead paragraph and intro text | system-ui | 20px | 1.5 | 300 | 0 | `size.400` · `line-height.300` · `weight.light` · `letter-spacing.normal` |
| `body-md` | Default body text and form values | system-ui | 16px | 1.5 | 400 | 0 | `size.300` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |
| `body-sm` | Supporting body text, table cells, help text | system-ui | 14px | 1.5 | 400 | 0 | `size.200` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |
| `label` | Buttons, field labels, tabs and chips | system-ui | 16px | 1.5 | 400 | 0 | `size.300` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |
| `caption` | Captions, meta and timestamps | system-ui | 14px | 1.5 | 400 | 0 | `size.200` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |
| `code` | Code, IDs and tabular figures | ui-monospace | 14px | 1.5 | 400 | 0 | `size.200` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |
| `heading-xs` | Fifth-level headings and card titles | system-ui | 20px | 1.2 | 500 | 0 | `size.400` · `line-height.200` · `weight.medium` · `letter-spacing.normal` |
| `heading-2xs` | Sixth-level headings and small group titles | system-ui | 16px | 1.2 | 500 | 0 | `size.300` · `line-height.200` · `weight.medium` · `letter-spacing.normal` |
| `badge` | Badges and counters (Bootstrap sets them at 0.75em, bold) | system-ui | 12px | 1 | 700 | 0 | `size.100` · `line-height.100` · `weight.bold` · `letter-spacing.normal` |

Rules: one `heading-xl` per page and never skip a level; body text stays at `body-md` or larger for reading; text resizes to 200% without loss; mobile sizes apply below 640px.

## Spacing roles
Space by role, never by raw pixels: each role is a token in `tokens.json` (`space.*`) on the 4px scale and a Tailwind value (`p-inset-md`, `gap-stack-md`). Bootstrap-based uses the **Default** density; the other densities are listed for compact tables and roomy marketing pages.

| Role | Use it for | Default | Token | Compact · Default · Comfortable |
|---|---|---|---|---|
| `space.inset.xs` | Inside chips, tags and tight controls | 4px | `space.1` | 4 · 4 · 4px |
| `space.inset.sm` | Inside buttons and inputs (vertical), list rows | 8px | `space.2` | 8 · 8 · 12px |
| `space.inset.md` | Inside buttons and inputs (horizontal), small cards | 12px | `space.3` | 12 · 12 · 16px |
| `space.inset.lg` | Inside cards and panels | 16px | `space.4` | 16 · 16 · 24px |
| `space.inset.xl` | Inside dialogs, sheets and hero panels | 32px | `space.8` | 24 · 32 · 32px |
| `space.stack.xs` | Label to its field, icon to its caption | 4px | `space.1` | 4 · 4 · 8px |
| `space.stack.sm` | Between related lines and list items | 8px | `space.2` | 8 · 8 · 12px |
| `space.stack.md` | Between form fields and paragraphs | 16px | `space.4` | 12 · 16 · 16px |
| `space.stack.lg` | Between groups inside a section | 24px | `space.6` | 20 · 24 · 32px |
| `space.stack.xl` | Between a heading block and its content | 40px | `space.10` | 32 · 40 · 48px |
| `space.inline.xs` | Icon to its label | 4px | `space.1` | 4 · 4 · 4px |
| `space.inline.sm` | Between chips, tags and inline actions | 8px | `space.2` | 8 · 8 · 8px |
| `space.inline.md` | Between buttons in a group | 12px | `space.3` | 12 · 12 · 16px |
| `space.inline.lg` | Between columns of a toolbar or header | 16px | `space.4` | 16 · 16 · 24px |
| `space.section` | Between page sections | 80px | `space.20` | 64 · 80 · 96px |

Rules: **inset** is padding inside a component, **stack** is vertical space between elements, **inline** is horizontal space between elements; use gap on the parent, not margins on children; related things sit closer than unrelated ones.

## Radius roles
Pick a corner by what the element is (`radius.*` in `tokens.json`, `rounded-<role>` in Tailwind).

| Role | Value | Use it for |
|---|---|---|
| `radius.control` | 6px | Buttons, toggles and other pressable controls |
| `radius.field` | 6px | Inputs, selects and text areas |
| `radius.badge` | 6px | Badges, tags and chips |
| `radius.box` | 6px | Alerts, toasts, tooltips and other small boxes of text |
| `radius.surface` | 6px | Cards, panels and tiles |
| `radius.overlay` | 6px | Dialogs, sheets and drawers |
| `radius.popover` | 6px | Menus, popovers and dropdown lists |
| `radius.nested` | 2px | An element inside a surface: the surface radius minus its padding step, never larger than its parent |
| `radius.round` | 9999px | Avatars, pills and round icon buttons |

Nested corners: an inner corner is its parent's radius minus the padding between them, and never larger than the parent.

## Border roles
Decorative borders separate; functional borders carry meaning and must reach 3:1 (`border.*`).

| Role | Width | Style | Colour | Use it for |
|---|---|---|---|---|
| `border.divider` | 1px | solid | `#dee2e6` | Decorative: rules between rows and sections |
| `border.surface` | 1px | solid | `#dee2e6` | Decorative: the edge of cards and panels |
| `border.field` | 1px | solid | `#6c757d` | Functional: inputs, checkboxes and radios (3:1 against the page) |
| `border.selected` | 2px | solid | `#0d6efd` | Functional: the selected item, tab or tile |
| `border.error` | 2px | solid | `#dc3545` | Functional: a field with an error, always with a message |
| `border.focus` | 2px | solid | `#0d6efd` | Functional: the focus ring, offset 2px, on every interactive element |

## Elevation roles
Depth shows hierarchy, never decoration. Bootstrap-based's depth is **Hairline** (`elevationRoles.*`, with the z-index each level sits on).

| Role | Shadow | z-index | Use it for |
|---|---|---|---|
| `elevation.surface` | none | 0 | The page and flat sections |
| `elevation.card` | none | 0 | Cards and tiles; separated by a 1px #dee2e6 border or a tone step |
| `elevation.raised` | none | 100 | Hovered or dragged cards, sticky headers; separated by a 1px #dee2e6 border or a tone step |
| `elevation.overlay` | `0 1px 3px rgba(0,0,0,.08)` | 200 | Menus, popovers and tooltips |
| `elevation.modal` | `0 12px 32px -8px rgba(0,0,0,.22)` | 400 | Dialogs, sheets and drawers, above a scrim |
| `elevation.toast` | `0 1px 3px rgba(0,0,0,.08)` | 500 | Toasts and snackbars, above everything |

A modal sits above a scrim; only one modal level is open at a time. On dark surfaces, lift with a lighter surface tone, not a darker shadow.

## Motion roles
Motion explains a change, never decorates (`motion.*`). With "reduce motion" on, movement is removed and only the listed fallback remains.

| Role | Duration | Easing | Use it for | Reduced motion |
|---|---|---|---|---|
| `motion.feedback` | 120ms | `cubic-bezier(0.4, 0, 0.2, 1)` (standard) | Hover, press, toggle and focus changes | instant |
| `motion.transition` | 200ms | `cubic-bezier(0.4, 0, 0.2, 1)` (standard) | Expanding, revealing, switching tabs and moving within a page | instant |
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
The tonal ramps behind Bootstrap-based's colour roles (`color.<ramp>.50–950`; 500 is the brand's own value). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#ecf3ff` | `#d8e8ff` | `#b2d1fe` | `#81b4fe` | `#4791fd` | `#0d6efd` | `#0b5fda` | `#094db1` | `#073b89` | `#052a60` | `#031a3d` |
| `secondary` | `#f2f2f2` | `#e9e9ea` | `#d0d3d5` | `#b3b7bb` | `#8f969c` | `#6c757d` | `#5c636a` | `#4c5258` | `#3a3f44` | `#292c30` | `#1a1c1e` |
| `neutral` | `#f6f6f6` | `#edeeee` | `#dbdcdd` | `#c5c6c7` | `#abacae` | `#909294` | `#7c7e7f` | `#656668` | `#4e4f50` | `#373738` | `#232324` |
| `success` | `#edf5f1` | `#daece4` | `#b5d9c8` | `#87c1a6` | `#50a47d` | `#198754` | `#167448` | `#125f3b` | `#0e492d` | `#0a3320` | `#062014` |
| `warning` | `#f3f1eb` | `#e7e3d7` | `#cec6ae` | `#afa27c` | `#8b783f` | `#664d03` | `#584203` | `#473602` | `#372a02` | `#271d01` | `#181201` |
| `error` | `#fceff0` | `#f9dfe1` | `#f4bec3` | `#ed969e` | `#e46572` | `#dc3545` | `#bd2e3b` | `#9a2530` | `#771d25` | `#54141a` | `#350d11` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#f2f2f2` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e9e9ea` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#ddebff` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#0b5ed7` | Text and icons on the selected fill |
| `state.focus` | `#0d6efd` | The focus ring |
| `state.focus-soft` | `#cadfff` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

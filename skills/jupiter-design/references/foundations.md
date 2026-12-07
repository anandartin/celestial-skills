# Jupiter Admin Kit — Foundations in detail

Part of the Jupiter Admin Kit design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours. Every value here comes from the same tokens as `tokens.json`.

## Text roles
Use text by role, never by raw size: every role below is a token in `tokens.json` (`type.role.*`) and a Tailwind class (`text-<role>`). 8 of 11 roles carry Jupiter Admin Kit's own values; the rest are derived from its body size and type ratio.

| Role | Use it for | Font | Size (mobile) | Line height | Weight | Tracking | Tokens |
|---|---|---|---|---|---|---|---|
| `display` | Hero and campaign headlines, one per page | Public Sans | 72px (56px) | 1.02 | 600 | -0.02em | `size.1600` · `line-height.200` · `weight.semibold` · `letter-spacing.tight` |
| `heading-xl` | Page title (h1) | Public Sans | 44px (30px) | 1.05 | 600 | -0.02em | `size.1400` · `line-height.300` · `weight.semibold` · `letter-spacing.tight` |
| `heading-lg` | Section heading (h2) | Public Sans | 36px (32px) | 1.1 | 600 | -0.02em | `size.1300` · `line-height.400` · `weight.semibold` · `letter-spacing.tight` |
| `heading-md` | Sub-section and card-group heading (h3) | Public Sans | 28px (22px) | 1.15 | 600 | -0.02em | `size.1000` · `line-height.500` · `weight.semibold` · `letter-spacing.tight` |
| `heading-sm` | Card title and small heading (h4) | Public Sans | 20px (18px) | 1.3 | 600 | 0 | `size.800` · `line-height.700` · `weight.semibold` · `letter-spacing.normal` |
| `body-lg` | Lead paragraph and intro text | Public Sans | 18px | 1.5 | 400 | 0 | `size.700` · `line-height.900` · `weight.regular` · `letter-spacing.normal` |
| `body-md` | Default body text and form values | Public Sans | 16px (15px) | 1.5 | 400 | 0 | `size.600` · `line-height.900` · `weight.regular` · `letter-spacing.normal` |
| `body-sm` | Supporting body text, table cells, help text | Public Sans | 14px (13px) | 1.45 | 400 | 0 | `size.400` · `line-height.800` · `weight.regular` · `letter-spacing.normal` |
| `label` | Buttons, field labels, tabs and chips | Public Sans | 14px | 1.25 | 500 | 0 | `size.400` · `line-height.600` · `weight.medium` · `letter-spacing.normal` |
| `caption` | Captions, meta and timestamps | JetBrains Mono | 12px (11px) | 1 | 400 | +0.06em, uppercase | `size.200` · `line-height.100` · `weight.regular` · `letter-spacing.wide` |
| `code` | Code, IDs and tabular figures | JetBrains Mono | 15px | 1.5 | 400 | 0 | `size.500` · `line-height.900` · `weight.regular` · `letter-spacing.normal` |

Rules: one `heading-xl` per page and never skip a level; body text stays at `body-md` or larger for reading; text resizes to 200% without loss; mobile sizes apply below 640px.

## Spacing roles
Space by role, never by raw pixels: each role is a token in `tokens.json` (`space.*`) on the 4px scale and a Tailwind value (`p-inset-md`, `gap-stack-md`). Jupiter Admin Kit uses the **Compact** density; the other densities are listed for compact tables and roomy marketing pages.

| Role | Use it for | Compact | Token | Compact · Default · Comfortable |
|---|---|---|---|---|
| `space.inset.xs` | Inside chips, tags and tight controls | 4px | `space.1` | 4 · 4 · 4px |
| `space.inset.sm` | Inside buttons and inputs (vertical), list rows | 8px | `space.2` | 8 · 8 · 12px |
| `space.inset.md` | Inside buttons and inputs (horizontal), small cards | 12px | `space.3` | 12 · 16 · 16px |
| `space.inset.lg` | Inside cards and panels | 16px | `space.4` | 16 · 20 · 24px |
| `space.inset.xl` | Inside dialogs, sheets and hero panels | 24px | `space.6` | 24 · 32 · 32px |
| `space.stack.xs` | Label to its field, icon to its caption | 4px | `space.1` | 4 · 4 · 8px |
| `space.stack.sm` | Between related lines and list items | 8px | `space.2` | 8 · 8 · 12px |
| `space.stack.md` | Between form fields and paragraphs | 12px | `space.3` | 12 · 16 · 16px |
| `space.stack.lg` | Between groups inside a section | 20px | `space.5` | 20 · 24 · 32px |
| `space.stack.xl` | Between a heading block and its content | 32px | `space.8` | 32 · 40 · 48px |
| `space.inline.xs` | Icon to its label | 4px | `space.1` | 4 · 4 · 4px |
| `space.inline.sm` | Between chips, tags and inline actions | 8px | `space.2` | 8 · 8 · 8px |
| `space.inline.md` | Between buttons in a group | 12px | `space.3` | 12 · 12 · 16px |
| `space.inline.lg` | Between columns of a toolbar or header | 16px | `space.4` | 16 · 16 · 24px |
| `space.section` | Between page sections | 64px | `space.16` | 64 · 80 · 96px |

Rules: **inset** is padding inside a component, **stack** is vertical space between elements, **inline** is horizontal space between elements; use gap on the parent, not margins on children; related things sit closer than unrelated ones.

## Radius roles
Pick a corner by what the element is (`radius.*` in `tokens.json`, `rounded-<role>` in Tailwind).

| Role | Value | Use it for |
|---|---|---|
| `radius.control` | 6px | Buttons, toggles and other pressable controls |
| `radius.field` | 6px | Inputs, selects and text areas |
| `radius.badge` | 6px | Badges, tags and chips |
| `radius.box` | 6px | Alerts, toasts, tooltips and other small boxes of text |
| `radius.surface` | 12px | Cards, panels and tiles |
| `radius.overlay` | 12px | Dialogs, sheets and drawers |
| `radius.popover` | 6px | Menus, popovers and dropdown lists |
| `radius.nested` | 4px | An element inside a surface: the surface radius minus its padding step, never larger than its parent |
| `radius.round` | 9999px | Avatars, pills and round icon buttons |

Nested corners: an inner corner is its parent's radius minus the padding between them, and never larger than the parent.

## Border roles
Decorative borders separate; functional borders carry meaning and must reach 3:1 (`border.*`).

| Role | Width | Style | Colour | Use it for |
|---|---|---|---|---|
| `border.divider` | 1px | solid | `#dbe3e9` | Decorative: rules between rows and sections |
| `border.surface` | 1px | solid | `#dbe3e9` | Decorative: the edge of cards and panels |
| `border.field` | 1px | solid | `#8796a1` | Functional: inputs, checkboxes and radios (3:1 against the page) |
| `border.selected` | 2px | solid | `#507992` | Functional: the selected item, tab or tile |
| `border.error` | 2px | solid | `#b42318` | Functional: a field with an error, always with a message |
| `border.focus` | 2px | solid | `#507992` | Functional: the focus ring, offset 2px, on every interactive element |

## Elevation roles
Depth shows hierarchy, never decoration. Jupiter Admin Kit's depth is **Hairline** (`elevationRoles.*`, with the z-index each level sits on).

| Role | Shadow | z-index | Use it for |
|---|---|---|---|
| `elevation.surface` | none | 0 | The page and flat sections |
| `elevation.card` | none | 0 | Cards and tiles; separated by a 1px #dbe3e9 border or a tone step |
| `elevation.raised` | none | 100 | Hovered or dragged cards, sticky headers; separated by a 1px #dbe3e9 border or a tone step |
| `elevation.overlay` | `0 8px 24px -6px rgba(0,0,0,.18)` | 200 | Menus, popovers and tooltips |
| `elevation.modal` | `0 12px 32px -8px rgba(0,0,0,.22)` | 400 | Dialogs, sheets and drawers, above a scrim |
| `elevation.toast` | `0 8px 24px -6px rgba(0,0,0,.18)` | 500 | Toasts and snackbars, above everything |

A modal sits above a scrim; only one modal level is open at a time. On dark surfaces, lift with a lighter surface tone, not a darker shadow.

## Motion roles
Motion explains a change, never decorates (`motion.*`). With "reduce motion" on, movement is removed and only the listed fallback remains.

| Role | Duration | Easing | Use it for | Reduced motion |
|---|---|---|---|---|
| `motion.feedback` | 120ms | `cubic-bezier(.2,.7,.2,1)` (standard) | Hover, press, toggle and focus changes | instant |
| `motion.transition` | 200ms | `cubic-bezier(.2,.7,.2,1)` (standard) | Expanding, revealing, switching tabs and moving within a page | instant |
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
| `layout.container` | 1280px | The widest the page content grows; centred, with the margin either side |
| `layout.reading` | 68ch | The widest a column of running text grows |
| `layout.columns` | 12 (desktop) | Columns in the page grid |
| `layout.gutter` | 24px (desktop) | Space between grid columns |
| `layout.margin` | 32px (desktop) | Space between the content and the screen edge |

## Colour primitives and states
The tonal ramps behind Jupiter Admin Kit's colour roles (`color.<ramp>.50–950`; 500 is the brand's own value). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#f3f6f8` | `#e3eaee` | `#c7d4dc` | `#a4b9c6` | `#7a99ac` | `#507992` | `#44677c` | `#385566` | `#2b414f` | `#1e2e37` | `#131d23` |
| `secondary` | `#f8f1ee` | `#f1e4de` | `#e3c9bc` | `#d2a793` | `#bd7f61` | `#a8562f` | `#904a28` | `#763c21` | `#5b2e19` | `#402112` | `#28150b` |
| `neutral` | `#f6f6f7` | `#edeeef` | `#dbddde` | `#c4c7c9` | `#a9aeb1` | `#8e9498` | `#7a7f83` | `#63686a` | `#4d5052` | `#36383a` | `#222424` |
| `success` | `#edf4f0` | `#dbeae0` | `#b7d4c1` | `#8aba9b` | `#549a6c` | `#1e7a3e` | `#1a6935` | `#15552b` | `#104221` | `#0b2e18` | `#071d0f` |
| `warning` | `#f6f2eb` | `#ece5d6` | `#dacaad` | `#c2a97a` | `#a6823d` | `#8a5a00` | `#774d00` | `#613f00` | `#4b3100` | `#342200` | `#211600` |
| `error` | `#f9eded` | `#f3dcda` | `#e7b9b5` | `#d88d87` | `#c6584f` | `#b42318` | `#9b1e15` | `#7e1911` | `#61130d` | `#440d09` | `#2b0806` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#f1f2f3` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e8eaea` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#e7ecf0` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#486d83` | Text and icons on the selected fill |
| `state.focus` | `#507992` | The focus ring |
| `state.focus-soft` | `#d9e2e7` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

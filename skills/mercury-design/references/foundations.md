# Mercury — Foundations in detail

Part of the Mercury design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours. Every value here comes from the same tokens as `tokens.json`.

## Text roles
Use text by role, never by raw size: every role below is a token in `tokens.json` (`type.role.*`) and a Tailwind class (`text-<role>`). 8 of 11 roles carry Mercury's own values; the rest are derived from its body size and type ratio.

| Role | Use it for | Font | Size (mobile) | Line height | Weight | Tracking | Tokens |
|---|---|---|---|---|---|---|---|
| `display` | Hero and campaign headlines, one per page | Manrope | 72px (56px) | 1.02 | 700 | -0.02em | `size.1600` · `line-height.200` · `weight.bold` · `letter-spacing.tight` |
| `heading-xl` | Page title (h1) | Manrope | 44px (30px) | 1.05 | 700 | -0.02em | `size.1400` · `line-height.300` · `weight.bold` · `letter-spacing.tight` |
| `heading-lg` | Section heading (h2) | Manrope | 36px (32px) | 1.1 | 700 | -0.02em | `size.1300` · `line-height.400` · `weight.bold` · `letter-spacing.tight` |
| `heading-md` | Sub-section and card-group heading (h3) | Manrope | 28px (22px) | 1.15 | 700 | -0.02em | `size.1000` · `line-height.500` · `weight.bold` · `letter-spacing.tight` |
| `heading-sm` | Card title and small heading (h4) | Manrope | 20px (18px) | 1.3 | 700 | 0 | `size.800` · `line-height.700` · `weight.bold` · `letter-spacing.normal` |
| `body-lg` | Lead paragraph and intro text | Manrope | 18px | 1.5 | 400 | 0 | `size.700` · `line-height.900` · `weight.regular` · `letter-spacing.normal` |
| `body-md` | Default body text and form values | Manrope | 16px (15px) | 1.5 | 400 | 0 | `size.600` · `line-height.900` · `weight.regular` · `letter-spacing.normal` |
| `body-sm` | Supporting body text, table cells, help text | Manrope | 14px (13px) | 1.45 | 400 | 0 | `size.400` · `line-height.800` · `weight.regular` · `letter-spacing.normal` |
| `label` | Buttons, field labels, tabs and chips | Manrope | 14px | 1.25 | 600 | 0 | `size.400` · `line-height.600` · `weight.semibold` · `letter-spacing.normal` |
| `caption` | Captions, meta and timestamps | DM Mono | 12px (11px) | 1 | 400 | +0.06em, uppercase | `size.200` · `line-height.100` · `weight.regular` · `letter-spacing.wide` |
| `code` | Code, IDs and tabular figures | DM Mono | 15px | 1.5 | 400 | 0 | `size.500` · `line-height.900` · `weight.regular` · `letter-spacing.normal` |

Rules: one `heading-xl` per page and never skip a level; body text stays at `body-md` or larger for reading; text resizes to 200% without loss; mobile sizes apply below 640px.

## Spacing roles
Space by role, never by raw pixels: each role is a token in `tokens.json` (`space.*`) on the 4px scale and a Tailwind value (`p-inset-md`, `gap-stack-md`). Mercury uses the **Default** density; the other densities are listed for compact tables and roomy marketing pages.

| Role | Use it for | Default | Token | Compact · Default · Comfortable |
|---|---|---|---|---|
| `space.inset.xs` | Inside chips, tags and tight controls | 4px | `space.1` | 4 · 4 · 4px |
| `space.inset.sm` | Inside buttons and inputs (vertical), list rows | 8px | `space.2` | 8 · 8 · 12px |
| `space.inset.md` | Inside buttons and inputs (horizontal), small cards | 16px | `space.4` | 12 · 16 · 16px |
| `space.inset.lg` | Inside cards and panels | 20px | `space.5` | 16 · 20 · 24px |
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
| `radius.control` | 8px | Buttons, toggles and other pressable controls |
| `radius.field` | 8px | Inputs, selects and text areas |
| `radius.badge` | 8px | Badges, tags and chips |
| `radius.box` | 8px | Alerts, toasts, tooltips and other small boxes of text |
| `radius.surface` | 16px | Cards, panels and tiles |
| `radius.overlay` | 16px | Dialogs, sheets and drawers |
| `radius.popover` | 8px | Menus, popovers and dropdown lists |
| `radius.nested` | 8px | An element inside a surface: the surface radius minus its padding step, never larger than its parent |
| `radius.round` | 9999px | Avatars, pills and round icon buttons |

Nested corners: an inner corner is its parent's radius minus the padding between them, and never larger than the parent.

## Border roles
Decorative borders separate; functional borders carry meaning and must reach 3:1 (`border.*`).

| Role | Width | Style | Colour | Use it for |
|---|---|---|---|---|
| `border.divider` | 1px | solid | `#dcdfe6` | Decorative: rules between rows and sections |
| `border.surface` | 1px | solid | `#dcdfe6` | Decorative: the edge of cards and panels |
| `border.field` | 1px | solid | `#868c99` | Functional: inputs, checkboxes and radios (3:1 against the page) |
| `border.selected` | 2px | solid | `#2547d0` | Functional: the selected item, tab or tile |
| `border.error` | 2px | solid | `#b42318` | Functional: a field with an error, always with a message |
| `border.focus` | 2px | solid | `#2547d0` | Functional: the focus ring, offset 2px, on every interactive element |

## Elevation roles
Depth shows hierarchy, never decoration. Mercury's depth is **Layered** (`elevationRoles.*`, with the z-index each level sits on).

| Role | Shadow | z-index | Use it for |
|---|---|---|---|
| `elevation.surface` | none | 0 | The page and flat sections |
| `elevation.card` | `0 1px 2px rgba(0,0,0,.06), 0 8px 24px rgba(0,0,0,.06)` | 0 | Cards and tiles; separated by this shadow |
| `elevation.raised` | `0 4px 12px rgba(0,0,0,.10)` | 100 | Hovered or dragged cards, sticky headers; separated by this shadow |
| `elevation.overlay` | `0 8px 24px -6px rgba(0,0,0,.18)` | 200 | Menus, popovers and tooltips |
| `elevation.modal` | `0 12px 32px -8px rgba(0,0,0,.22)` | 400 | Dialogs, sheets and drawers, above a scrim |
| `elevation.toast` | `0 8px 24px -6px rgba(0,0,0,.18)` | 500 | Toasts and snackbars, above everything |

A modal sits above a scrim; only one modal level is open at a time. On dark surfaces, lift with a lighter surface tone, not a darker shadow.

## Motion roles
Motion explains a change, never decorates (`motion.*`). With "reduce motion" on, movement is removed and only the listed fallback remains.

| Role | Duration | Easing | Use it for | Reduced motion |
|---|---|---|---|---|
| `motion.feedback` | 120ms | `cubic-bezier(.3,.7,.2,1)` (standard) | Hover, press, toggle and focus changes | instant |
| `motion.transition` | 200ms | `cubic-bezier(.3,.7,.2,1)` (standard) | Expanding, revealing, switching tabs and moving within a page | instant |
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
The tonal ramps behind Mercury's colour roles (`color.<ramp>.50–950`; 500 is the brand's own value). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#eef0fb` | `#dde2f6` | `#b9c4f0` | `#8e9fe7` | `#5973db` | `#2547d0` | `#203db3` | `#1a3292` | `#142670` | `#0e1b4f` | `#091132` |
| `secondary` | `#ecf4f5` | `#d8eaeb` | `#b2d4d7` | `#82babf` | `#489aa1` | `#0e7a83` | `#0c6971` | `#0a555c` | `#084247` | `#052e32` | `#031d1f` |
| `neutral` | `#f5f6f6` | `#ededef` | `#d9d9da` | `#c1c2c3` | `#a5a5a8` | `#88898c` | `#757678` | `#5f6062` | `#494a4c` | `#343435` | `#212122` |
| `success` | `#edf4f1` | `#dbeae2` | `#b7d4c6` | `#89baa2` | `#539a77` | `#1d7a4c` | `#196941` | `#145535` | `#104229` | `#0b2e1d` | `#071d12` |
| `warning` | `#f6f2eb` | `#ece5d6` | `#dacaad` | `#c2a97a` | `#a6823d` | `#8a5a00` | `#774d00` | `#613f00` | `#4b3100` | `#342200` | `#211600` |
| `error` | `#f9eded` | `#f3dcda` | `#e7b9b5` | `#d88d87` | `#c6584f` | `#b42318` | `#9b1e15` | `#7e1911` | `#61130d` | `#440d09` | `#2b0806` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#ededef` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e4e4e6` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#dde2f6` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#2547d0` | Text and icons on the selected fill |
| `state.focus` | `#2547d0` | The focus ring |
| `state.focus-soft` | `#ccd3f2` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

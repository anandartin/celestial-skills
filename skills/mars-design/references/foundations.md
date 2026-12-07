# Mars — Foundations in detail

Part of the Mars design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours. Every value here comes from the same tokens as `tokens.json`.

## Text roles
Use text by role, never by raw size: every role below is a token in `tokens.json` (`type.role.*`) and a Tailwind class (`text-<role>`). 13 of 14 roles carry Mars's own values; the rest are derived from its body size and type ratio.

| Role | Use it for | Font | Size (mobile) | Line height | Weight | Tracking | Tokens |
|---|---|---|---|---|---|---|---|
| `display` | Hero and campaign headlines, one per page | IBM Plex Serif | 100px (48px) | 0.9 (1) | 300 | -0.04em | `size.1700` · `line-height.100` · `weight.light` · `letter-spacing.tight-6` |
| `heading-xl` | Page title (h1) | IBM Plex Serif | 80px (40px) | 1 (0.95) | 300 | -0.03em | `size.1600` · `line-height.300` · `weight.light` · `letter-spacing.tight-4` |
| `heading-lg` | Section heading (h2) | IBM Plex Serif | 54px (30px) | 1 | 300 | -0.03em | `size.1500` · `line-height.300` · `weight.light` · `letter-spacing.tight-4` |
| `heading-md` | Sub-section and card-group heading (h3) | IBM Plex Serif | 40px (22px) | 1 (1.1) | 300 | -0.03em | `size.1300` · `line-height.300` · `weight.light` · `letter-spacing.tight-4` |
| `heading-sm` | Card title and small heading (h4) | Inter | 24px (20px) | 1 | 400 | -0.02em | `size.900` · `line-height.300` · `weight.regular` · `letter-spacing.tightest` |
| `body-lg` | Lead paragraph and intro text | Inter | 18px | 1.4 | 400 | -0.009em | `size.600` · `line-height.700` · `weight.regular` · `letter-spacing.tight` |
| `body-md` | Default body text and form values | Inter | 16px (14px) | 1.5 | 400 | 0 | `size.500` · `line-height.800` · `weight.regular` · `letter-spacing.normal` |
| `body-sm` | Supporting body text, table cells, help text | Inter | 14px | 1.4 | 400 | 0 | `size.300` · `line-height.700` · `weight.regular` · `letter-spacing.normal` |
| `label` | Buttons, field labels, tabs and chips | Inter | 16px (14px) | 1.1 | 400 | -0.01em | `size.500` · `line-height.400` · `weight.regular` · `letter-spacing.tighter` |
| `caption` | Captions, meta and timestamps | Geist Mono | 12px (11px) | 1 | 400 | +0.05em, uppercase | `size.200` · `line-height.300` · `weight.regular` · `letter-spacing.wide` |
| `code` | Code, IDs and tabular figures | Geist Mono | 15px | 1.5 | 400 | 0 | `size.400` · `line-height.800` · `weight.regular` · `letter-spacing.normal` |
| `callout` | Pull quotes and callouts | IBM Plex Serif | 28px (24px) | 1 | 300 | -0.036em | `size.1100` · `line-height.300` · `weight.light` · `letter-spacing.tight-5` |
| `body-xl` | Large intro text under a headline | Inter | 25.6px (18px) | 1.15 (1.1) | 400 | -0.03em | `size.1000` · `line-height.500` · `weight.regular` · `letter-spacing.tight-4` |
| `heading-xs` | Smallest heading (h6) | Inter | 20px (18px) | 1.2 | 400 | -0.01em | `size.700` · `line-height.600` · `weight.regular` · `letter-spacing.tighter` |

Rules: one `heading-xl` per page and never skip a level; body text stays at `body-md` or larger for reading; text resizes to 200% without loss; mobile sizes apply below 640px.

## Spacing roles
Space by role, never by raw pixels: each role is a token in `tokens.json` (`space.*`) on the 4px scale and a Tailwind value (`p-inset-md`, `gap-stack-md`). Mars uses the **Comfortable** density; the other densities are listed for compact tables and roomy marketing pages.

| Role | Use it for | Comfortable | Token | Compact · Default · Comfortable |
|---|---|---|---|---|
| `space.inset.xs` | Inside chips, tags and tight controls | 4px | `space.1` | 4 · 4 · 4px |
| `space.inset.sm` | Inside buttons and inputs (vertical), list rows | 12px | `space.3` | 8 · 8 · 12px |
| `space.inset.md` | Inside buttons and inputs (horizontal), small cards | 16px | `space.4` | 12 · 16 · 16px |
| `space.inset.lg` | Inside cards and panels | 24px | `space.6` | 16 · 20 · 24px |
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
| `radius.control` | 4px | Buttons, toggles and other pressable controls |
| `radius.field` | 4px | Inputs, selects and text areas |
| `radius.badge` | 9999px | Badges, tags and chips |
| `radius.box` | 4px | Alerts, toasts, tooltips and other small boxes of text |
| `radius.surface` | 12px | Cards, panels and tiles |
| `radius.overlay` | 12px | Dialogs, sheets and drawers |
| `radius.popover` | 4px | Menus, popovers and dropdown lists |
| `radius.nested` | 4px | An element inside a surface: the surface radius minus its padding step, never larger than its parent |
| `radius.round` | 9999px | Avatars, pills and round icon buttons |

Nested corners: an inner corner is its parent's radius minus the padding between them, and never larger than the parent.

## Border roles
Decorative borders separate; functional borders carry meaning and must reach 3:1 (`border.*`).

| Role | Width | Style | Colour | Use it for |
|---|---|---|---|---|
| `border.divider` | 1px | solid | `#dccac7` | Decorative: rules between rows and sections |
| `border.surface` | 1px | solid | `#dccac7` | Decorative: the edge of cards and panels |
| `border.field` | 1px | solid | `#a07e76` | Functional: inputs, checkboxes and radios (3:1 against the page) |
| `border.selected` | 2px | solid | `#c1440e` | Functional: the selected item, tab or tile |
| `border.error` | 2px | solid | `#a81b28` | Functional: a field with an error, always with a message |
| `border.focus` | 2px | solid | `#c1440e` | Functional: the focus ring, offset 2px, on every interactive element |

## Elevation roles
Depth shows hierarchy, never decoration. Mars's depth is **Flat** (`elevationRoles.*`, with the z-index each level sits on).

| Role | Shadow | z-index | Use it for |
|---|---|---|---|
| `elevation.surface` | none | 0 | The page and flat sections |
| `elevation.card` | none | 0 | Cards and tiles; separated by a 1px #dccac7 border or a tone step |
| `elevation.raised` | none | 100 | Hovered or dragged cards, sticky headers; separated by a 1px #dccac7 border or a tone step |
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
The tonal ramps behind Mars's colour roles (`color.<ramp>.50–950`; 500 is the brand's own value). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#faf0ec` | `#f5e1d8` | `#ebc3b2` | `#df9e82` | `#d07148` | `#c1440e` | `#a43a0c` | `#87300a` | `#682508` | `#491a05` | `#2e1003` |
| `secondary` | `#f4ecee` | `#e9dade` | `#d3b4bd` | `#b78693` | `#954e62` | `#741630` | `#641329` | `#510f22` | `#3f0c1a` | `#2c0812` | `#1c050c` |
| `neutral` | `#f6f5f6` | `#edeced` | `#dbd9da` | `#c5c1c3` | `#aba4a8` | `#90878c` | `#7c7478` | `#655f62` | `#4e494c` | `#373335` | `#232022` |
| `success` | `#eff4ef` | `#dfe9e0` | `#c0d2c0` | `#99b699` | `#69956a` | `#3a733b` | `#326333` | `#295129` | `#1f3e20` | `#162c16` | `#0e1c0e` |
| `warning` | `#f6f1eb` | `#ece3d6` | `#dac7ad` | `#c2a37a` | `#a6793d` | `#8a4f00` | `#774400` | `#613700` | `#4b2b00` | `#341e00` | `#211300` |
| `error` | `#f8edee` | `#f1dbdd` | `#e3b6ba` | `#d2888f` | `#bd525c` | `#a81b28` | `#901722` | `#76131c` | `#5b0f16` | `#400a0f` | `#28060a` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#eeeae9` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e6e1e1` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#f3ded6` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#ae3d0d` | Text and icons on the selected fill |
| `state.focus` | `#c1440e` | The focus ring |
| `state.focus-soft` | `#eed0c3` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

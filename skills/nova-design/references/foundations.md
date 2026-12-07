# Nova — Foundations in detail

Part of the Nova design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours. Every value here comes from the same tokens as `tokens.json`.

## Text roles
Use text by role, never by raw size: every role below is a token in `tokens.json` (`type.role.*`) and a Tailwind class (`text-<role>`). 14 of 15 roles carry Nova's own values; the rest are derived from its body size and type ratio.

| Role | Use it for | Font | Size (mobile) | Line height | Weight | Tracking | Tokens |
|---|---|---|---|---|---|---|---|
| `display` | Hero and campaign headlines, one per page | Poppins | 64px (44px) | 1.063 | 500 | -0.02em | `size.1600` · `line-height.100` · `weight.medium` · `letter-spacing.tight` |
| `heading-xl` | Page title (h1) | Poppins | 48px (33px) | 1.083 | 500 | -0.02em | `size.1500` · `line-height.200` · `weight.medium` · `letter-spacing.tight` |
| `heading-lg` | Section heading (h2) | Poppins | 40px (27px) | 1.1 | 500 | -0.02em | `size.1300` · `line-height.300` · `weight.medium` · `letter-spacing.tight` |
| `heading-md` | Sub-section and card-group heading (h3) | Poppins | 32px (26px) | 1.125 | 500 | -0.02em | `size.1100` · `line-height.400` · `weight.medium` · `letter-spacing.tight` |
| `heading-sm` | Card title and small heading (h4) | Poppins | 24px | 1.25 | 500 | -0.02em | `size.800` · `line-height.600` · `weight.medium` · `letter-spacing.tight` |
| `body-lg` | Lead paragraph and intro text | Poppins | 18px | 1.333 | 400 | +0.02em | `size.600` · `line-height.800` · `weight.regular` · `letter-spacing.wide` |
| `body-md` | Default body text and form values | Poppins | 16px | 1.375 | 400 | +0.02em | `size.500` · `line-height.900` · `weight.regular` · `letter-spacing.wide` |
| `body-sm` | Supporting body text, table cells, help text | Poppins | 14px | 1.286 | 400 | +0.0714em | `size.300` · `line-height.700` · `weight.regular` · `letter-spacing.wider` |
| `label` | Buttons, field labels, tabs and chips | Poppins | 14px | 1.286 | 600 | 0 | `size.300` · `line-height.700` · `weight.semibold` · `letter-spacing.normal` |
| `caption` | Captions, meta and timestamps | Poppins | 12px | 1.333 | 400 | +0.0833em | `size.200` · `line-height.800` · `weight.regular` · `letter-spacing.widest` |
| `code` | Code, IDs and tabular figures | monospace | 15px | 1.5 | 400 | 0 | `size.400` · `line-height.1100` · `weight.regular` · `letter-spacing.normal` |
| `heading-xs` | Smallest heading (h6) | Poppins | 20px | 1.2 | 500 | -0.02em | `size.700` · `line-height.500` · `weight.medium` · `letter-spacing.tight` |
| `pre-title` | Eyebrow above a heading | Poppins | 12px | 1.5 | 600 | 0, uppercase | `size.200` · `line-height.1100` · `weight.semibold` · `letter-spacing.normal` |
| `button-caps` | Uppercase button label | Poppins | 16px | 1.25 | 600 | 0, uppercase | `size.500` · `line-height.600` · `weight.semibold` · `letter-spacing.normal` |
| `body-xs` | Tiny legal and meta text | Poppins | 10px | 1.4 | 400 | +0.1em | `size.100` · `line-height.1000` · `weight.regular` · `letter-spacing.wide-4` |

Rules: one `heading-xl` per page and never skip a level; body text stays at `body-md` or larger for reading; text resizes to 200% without loss; mobile sizes apply below 640px.

## Spacing roles
Space by role, never by raw pixels: each role is a token in `tokens.json` (`space.*`) on the 4px scale and a Tailwind value (`p-inset-md`, `gap-stack-md`). Nova uses the **Default** density; the other densities are listed for compact tables and roomy marketing pages.

| Role | Use it for | Default | Token | Compact · Default · Comfortable |
|---|---|---|---|---|
| `space.inset.xs` | Inside chips, tags and tight controls | 4px | `space.1` | 4 · 4 · 4px |
| `space.inset.sm` | Inside buttons and inputs (vertical), list rows | 8px | `space.2` | 8 · 8 · 12px |
| `space.inset.md` | Inside buttons and inputs (horizontal), small cards | 24px | `space.6` | 12 · 24 · 16px |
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
| `radius.control` | 7px | Buttons, toggles and other pressable controls |
| `radius.field` | 8px | Inputs, selects and text areas |
| `radius.badge` | 6px | Badges, tags and chips |
| `radius.box` | 8px | Alerts, toasts, tooltips and other small boxes of text |
| `radius.surface` | 8px | Cards, panels and tiles |
| `radius.overlay` | 8px | Dialogs, sheets and drawers |
| `radius.popover` | 8px | Menus, popovers and dropdown lists |
| `radius.nested` | 2px | An element inside a surface: the surface radius minus its padding step, never larger than its parent |
| `radius.round` | 9999px | Avatars, pills and round icon buttons |

Nested corners: an inner corner is its parent's radius minus the padding between them, and never larger than the parent.

## Border roles
Decorative borders separate; functional borders carry meaning and must reach 3:1 (`border.*`).

| Role | Width | Style | Colour | Use it for |
|---|---|---|---|---|
| `border.divider` | 1px | solid | `#e6e6e9` | Decorative: rules between rows and sections |
| `border.surface` | 0px | solid | `#e6e6e9` | Decorative: the edge of cards and panels |
| `border.field` | 1px | solid | `#181d21` | Functional: inputs, checkboxes and radios (3:1 against the page) |
| `border.selected` | 2px | solid | `#3c4eee` | Functional: the selected item, tab or tile |
| `border.error` | 2px | solid | `#cc3c1d` | Functional: a field with an error, always with a message |
| `border.focus` | 2px | solid | `#3c4eee` | Functional: the focus ring, offset 2px, on every interactive element |

## Elevation roles
Depth shows hierarchy, never decoration. Nova's depth is **Flat** (`elevationRoles.*`, with the z-index each level sits on).

| Role | Shadow | z-index | Use it for |
|---|---|---|---|
| `elevation.surface` | none | 0 | The page and flat sections |
| `elevation.card` | none | 0 | Cards and tiles; separated by a 1px #e6e6e9 border or a tone step |
| `elevation.raised` | none | 100 | Hovered or dragged cards, sticky headers; separated by a 1px #e6e6e9 border or a tone step |
| `elevation.overlay` | `0 8px 24px -6px rgba(0,0,0,.18)` | 200 | Menus, popovers and tooltips |
| `elevation.modal` | `0 12px 32px -8px rgba(0,0,0,.22)` | 400 | Dialogs, sheets and drawers, above a scrim |
| `elevation.toast` | `0 8px 24px -6px rgba(0,0,0,.18)` | 500 | Toasts and snackbars, above everything |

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
| `layout.container` | 1280px | The widest the page content grows; centred, with the margin either side |
| `layout.reading` | 68ch | The widest a column of running text grows |
| `layout.columns` | 12 (desktop) | Columns in the page grid |
| `layout.gutter` | 24px (desktop) | Space between grid columns |
| `layout.margin` | 32px (desktop) | Space between the content and the screen edge |

## Colour primitives and states
The tonal ramps behind Nova's colour roles (`color.<ramp>.50–950`; 500 is the brand's own value). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#eff1fe` | `#dfe4fc` | `#c1c6fa` | `#9aa3f6` | `#6b78f2` | `#3c4eee` | `#3443cd` | `#2a37a7` | `#202a81` | `#171e5a` | `#0e1339` |
| `secondary` | `#f5fdff` | `#eafbff` | `#d6f6ff` | `#bcf0ff` | `#9deaff` | `#7ee3ff` | `#6cc3db` | `#589fb3` | `#447b8a` | `#305661` | `#1e363d` |
| `neutral` | `#f5f5f5` | `#ebebeb` | `#d7d7d7` | `#bebfbf` | `#a0a1a1` | `#828383` | `#707171` | `#5b5c5c` | `#464747` | `#313232` | `#1f1f1f` |
| `success` | `#ebf5f1` | `#d7ebe2` | `#afd7c6` | `#7ebea2` | `#42a077` | `#06824c` | `#057041` | `#045b35` | `#034629` | `#02311d` | `#011f12` |
| `warning` | `#f8f2eb` | `#f1e6d6` | `#e3ccad` | `#d1ad7a` | `#bb873d` | `#a66100` | `#8f5300` | `#744400` | `#5a3400` | `#3f2500` | `#281700` |
| `error` | `#fbefed` | `#f7e0db` | `#efc1b7` | `#e49a89` | `#d86b53` | `#cc3c1d` | `#af3419` | `#8f2a14` | `#6e2010` | `#4e170b` | `#310e07` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#ecedef` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e2e4e5` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#dfe4fc` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#3c4eee` | Text and icons on the selected fill |
| `state.focus` | `#3c4eee` | The focus ring |
| `state.focus-soft` | `#d0d6fa` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.4 | Disabled controls: 40% opacity, never a new grey; disabled text is exempt from contrast |

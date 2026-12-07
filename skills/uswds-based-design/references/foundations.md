# USWDS-based — Foundations in detail

Part of the USWDS-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours. Every value here comes from the same tokens as `tokens.json`.

## Text roles
Use text by role, never by raw size: every role below is a token in `tokens.json` (`type.role.*`) and a Tailwind class (`text-<role>`). 11 of 11 roles carry USWDS-based's own values; the rest are derived from its body size and type ratio.

| Role | Use it for | Font | Size (mobile) | Line height | Weight | Tracking | Tokens |
|---|---|---|---|---|---|---|---|
| `display` | Hero and campaign headlines, one per page | Merriweather | 39px | 1.2 | 700 | 0 | `size.600` · `line-height.100` · `weight.bold` · `letter-spacing.normal` |
| `heading-xl` | Page title (h1) | Merriweather | 39px | 1.2 | 700 | 0 | `size.600` · `line-height.100` · `weight.bold` · `letter-spacing.normal` |
| `heading-lg` | Section heading (h2) | Merriweather | 31px | 1.2 | 700 | 0 | `size.500` · `line-height.100` · `weight.bold` · `letter-spacing.normal` |
| `heading-md` | Sub-section and card-group heading (h3) | Merriweather | 21px | 1.2 | 700 | 0 | `size.400` · `line-height.100` · `weight.bold` · `letter-spacing.normal` |
| `heading-sm` | Card title and small heading (h4) | Merriweather | 16px | 1.2 | 700 | 0 | `size.200` · `line-height.100` · `weight.bold` · `letter-spacing.normal` |
| `body-lg` | Lead paragraph and intro text | Source Sans 3 | 21px | 1.5 | 400 | 0 | `size.400` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |
| `body-md` | Default body text and form values | Source Sans 3 | 17px | 1.5 | 400 | 0 | `size.300` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |
| `body-sm` | Supporting body text, table cells, help text | Source Sans 3 | 15px | 1.5 | 400 | 0 | `size.100` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |
| `label` | Buttons, field labels, tabs and chips | Source Sans 3 | 17px | 1.3 | 400 | 0 | `size.300` · `line-height.200` · `weight.regular` · `letter-spacing.normal` |
| `caption` | Captions, meta and timestamps | Source Sans 3 | 15px | 1.3 | 400 | 0 | `size.100` · `line-height.200` · `weight.regular` · `letter-spacing.normal` |
| `code` | Code, IDs and tabular figures | Roboto Mono | 15px | 1.5 | 400 | 0 | `size.100` · `line-height.300` · `weight.regular` · `letter-spacing.normal` |

Rules: one `heading-xl` per page and never skip a level; body text stays at `body-md` or larger for reading; text resizes to 200% without loss; mobile sizes apply below 640px.

## Spacing roles
Space by role, never by raw pixels: each role is a token in `tokens.json` (`space.*`) on the 4px scale and a Tailwind value (`p-inset-md`, `gap-stack-md`). USWDS-based uses the **Comfortable** density; the other densities are listed for compact tables and roomy marketing pages.

| Role | Use it for | Comfortable | Token | Compact · Default · Comfortable |
|---|---|---|---|---|
| `space.inset.xs` | Inside chips, tags and tight controls | 4px | `space.1` | 4 · 4 · 4px |
| `space.inset.sm` | Inside buttons and inputs (vertical), list rows | 12px | `space.3` | 8 · 8 · 12px |
| `space.inset.md` | Inside buttons and inputs (horizontal), small cards | 20px | `space.5` | 12 · 16 · 20px |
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
| `radius.field` | 0px | Inputs, selects and text areas |
| `radius.badge` | 2px | Badges, tags and chips |
| `radius.box` | 4px | Alerts, toasts, tooltips and other small boxes of text |
| `radius.surface` | 8px | Cards, panels and tiles |
| `radius.overlay` | 8px | Dialogs, sheets and drawers |
| `radius.popover` | 0px | Menus, popovers and dropdown lists |
| `radius.nested` | 2px | An element inside a surface: the surface radius minus its padding step, never larger than its parent |
| `radius.round` | 9999px | Avatars, pills and round icon buttons |

Nested corners: an inner corner is its parent's radius minus the padding between them, and never larger than the parent.

## Border roles
Decorative borders separate; functional borders carry meaning and must reach 3:1 (`border.*`).

| Role | Width | Style | Colour | Use it for |
|---|---|---|---|---|
| `border.divider` | 1px | solid | `#dfe1e2` | Decorative: rules between rows and sections |
| `border.surface` | 2px | solid | `#dfe1e2` | Decorative: the edge of cards and panels |
| `border.field` | 1px | solid | `#565c65` | Functional: inputs, checkboxes and radios (3:1 against the page) |
| `border.selected` | 2px | solid | `#005ea2` | Functional: the selected item, tab or tile |
| `border.error` | 2px | solid | `#b50909` | Functional: a field with an error, always with a message |
| `border.focus` | 2px | solid | `#0076d6` | Functional: the focus ring, offset 2px, on every interactive element |

## Elevation roles
Depth shows hierarchy, never decoration. USWDS-based's depth is **Hairline** (`elevationRoles.*`, with the z-index each level sits on).

| Role | Shadow | z-index | Use it for |
|---|---|---|---|
| `elevation.surface` | none | 0 | The page and flat sections |
| `elevation.card` | none | 0 | Cards and tiles; separated by a 1px #dfe1e2 border or a tone step |
| `elevation.raised` | none | 100 | Hovered or dragged cards, sticky headers; separated by a 1px #dfe1e2 border or a tone step |
| `elevation.overlay` | none | 200 | Menus, popovers and tooltips |
| `elevation.modal` | `0 12px 32px -8px rgba(0,0,0,.22)` | 400 | Dialogs, sheets and drawers, above a scrim |
| `elevation.toast` | none | 500 | Toasts and snackbars, above everything |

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
The tonal ramps behind USWDS-based's colour roles (`color.<ramp>.50–950`; 500 is the brand's own value). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#ebf2f8` | `#d6e5f0` | `#adcbe1` | `#7aabcf` | `#3d85b8` | `#005ea2` | `#00518b` | `#004271` | `#003357` | `#00243e` | `#001727` |
| `secondary` | `#fcefef` | `#f9dfde` | `#f3c0be` | `#eb9895` | `#e16964` | `#d83933` | `#ba312c` | `#972824` | `#751f1c` | `#521613` | `#340e0c` |
| `neutral` | `#f6f6f6` | `#ededed` | `#dbdbdb` | `#c4c4c4` | `#a8a8a8` | `#8d8d8d` | `#797979` | `#636363` | `#4c4c4c` | `#363636` | `#222222` |
| `success` | `#edf3ed` | `#dbe8db` | `#b8d1b7` | `#8cb48b` | `#569155` | `#216e1f` | `#1c5f1b` | `#174d16` | `#123b11` | `#0d2a0c` | `#081a07` |
| `warning` | `#f6f3ef` | `#eee8df` | `#dcd1bf` | `#c7b498` | `#ad9268` | `#936f38` | `#7e5f30` | `#674e27` | `#4f3c1e` | `#382a15` | `#231b0d` |
| `error` | `#f9ebeb` | `#f3d8d8` | `#e7b0b0` | `#d97f7f` | `#c74444` | `#b50909` | `#9c0808` | `#7f0606` | `#620505` | `#450303` | `#2b0202` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#f1f1f1` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e8e8e8` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#dbe8f2` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#005ea2` | Text and icons on the selected fill |
| `state.focus` | `#0076d6` | The focus ring |
| `state.focus-soft` | `#c7e1f6` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

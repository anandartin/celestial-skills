# USWDS-based — Foundations in detail

Part of the USWDS-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours, the size, padding and type of the button, input, badge and card, and the colour token layers (semantic roles and component tokens). Every value here comes from the same tokens as `tokens.json`.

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
The tonal ramps behind USWDS-based's colour roles (`color.<ramp>.50–950`; each colour sits at the step its lightness belongs to, named by `color.<ramp>.base`). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#f3f8fb` | `#e6f0f6` | `#c7dbea` | `#a4c6de` | `#79aace` | `#4e8fbe` | `#2576b0` | `#005ea2` | `#004679` | `#003358` | `#00233b` |
| `secondary` | `#fdf6f5` | `#fbebeb` | `#f6d2d0` | `#f0b5b2` | `#e98e8b` | `#e16662` | `#d83933` | `#ac2d29` | `#81221f` | `#5d1916` | `#40110f` |
| `neutral` | `#f6f6f6` | `#f0f0f0` | `#dadada` | `#c3c3c3` | `#a7a7a7` | `#8d8d8d` | `#717171` | `#5a5a5a` | `#444444` | `#303030` | `#212121` |
| `success` | `#f3f7f2` | `#e7efe6` | `#c6dac5` | `#a1c1a0` | `#75a573` | `#4a8948` | `#216e1f` | `#1b5919` | `#144413` | `#0f310e` | `#0a230a` |
| `warning` | `#f9f6f3` | `#f3eee8` | `#e2d9ca` | `#d1c1a9` | `#bba582` | `#a6895b` | `#936f38` | `#75582c` | `#574221` | `#3e2f18` | `#2a2010` |
| `error` | `#fcf4f4` | `#f9ebeb` | `#f1d1d1` | `#e8b2b2` | `#dd8e8e` | `#d16767` | `#c53e3e` | `#b50909` | `#8a0707` | `#670505` | `#480404` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#f1f1f1` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e8e8e8` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#dbe8f2` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#005ea2` | Text and icons on the selected fill |
| `state.focus` | `#0076d6` | The focus ring |
| `state.focus-soft` | `#c7e1f6` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

## Component sizes
The size, corner, padding and type of each base component: `button.*`, `input.*`, `badge.*` and `card.*` in `tokens.json`, and `--button-padding`, `--button-font`, `--input-radius`, `--card-padding` … in the starter `tokens.css`. Use these, never a typed size.

| Component | Height | Side padding | Corner | Border | Type |
|---|---|---|---|---|---|
| Button | 40px | 20px | 4px | 1px | 17px / 700 |
| Input | 40px | 12px | 0px | 1px | 17px / 400 |
| Badge | 24px | 10px | 2px | — | 15px / 400 / uppercase |
| Card | — | 24px | 8px | 2px | body 17px / 1.5 |

## Colour tokens
USWDS-based's colours come in three layers in `tokens.json` (W3C design-tokens format). Each layer points only at the one below it:

1. **Palette** — the only raw values: tonal ramps (`color.brand.50–950`, `color.neutral.*`, `color.success.*` …, with between steps such as `color.brand.650` where a role needs an exact colour), `color.white`, `color.black` and named colours.
2. **Semantic roles** — what a colour is for. Each is a `{reference}` to a palette step.
3. **Component tokens** — where it is used. Each is a `{reference}` to a semantic role.

Use component tokens inside components, semantic roles in layouts and anything without a component token, and a palette step only for illustration, tints no role covers and the logo. Dark mode and sub-brands change which steps the roles point at; component tokens stay the same. Tools that can't follow references read `assets/tokens.resolved.json`. In Tailwind each token is a variable (`--color-action-primary-background`, `--color-button-primary-background`), so `bg-button-primary-background` works in every mode.

### Semantic roles
| Token | Points at | Value | Use it for |
|---|---|---|---|
| `color.background.canvas` | `color.white` | `#ffffff` | The page behind everything |
| `color.background.subtle` | `color.neutral.100` | `#f0f0f0` | Bands, wells and alternate sections |
| `color.background.inverse` | `color.neutral.975` | `#1b1b1b` | Inverse sections, tooltips and snackbars |
| `color.surface.default` | `color.white` | `#ffffff` | Cards, panels, menus and fields |
| `color.surface.raised` | `color.white` | `#ffffff` | Navigation and raised areas |
| `color.surface.selected` | `color.brand.150` | `#dbe8f2` | The selected row, tab, chip or tile |
| `color.surface.hover` | `color.neutral.75` | `#f1f1f1` | Behind a hovered row, menu item or ghost button |
| `color.surface.pressed` | `color.neutral.150` | `#e8e8e8` | Behind a pressed row, menu item or ghost button |
| `color.text.primary` | `color.neutral.975` | `#1b1b1b` | Headings and primary text |
| `color.text.body` | `color.neutral.975` | `#1b1b1b` | Running text |
| `color.text.secondary` | `color.neutral.650` | `#565c65` | Captions, hints and help text |
| `color.text.disabled` | `color.neutral.350` | `#b3b6ba` | Disabled text: secondary text at 45% over the canvas. Exempt from contrast; components still draw disabled with opacity |
| `color.text.inverse` | `color.white` | `#ffffff` | Text on the inverse background |
| `color.text.link` | `color.brand.700` | `#005ea2` | Text links |
| `color.text.link-visited` | `color.brand.850` | `#54278f` | Visited links |
| `color.text.on-selected` | `color.brand.700` | `#005ea2` | Text and icons on the selected surface |
| `color.icon.primary` | `color.neutral.975` | `#1b1b1b` | Icons beside primary text and on their own |
| `color.icon.secondary` | `color.neutral.650` | `#565c65` | Icons beside secondary text |
| `color.icon.disabled` | `color.neutral.350` | `#b3b6ba` | Disabled icons. Exempt from contrast |
| `color.border.subtle` | `color.neutral.175` | `#dfe1e2` | Dividers between rows and sections |
| `color.border.default` | `color.neutral.175` | `#dfe1e2` | The edge of cards and panels |
| `color.border.strong` | `color.neutral.650` | `#565c65` | Inputs, checkboxes and radios: 3:1 against the page |
| `color.border.hover` | `color.neutral.975` | `#1b1b1b` | A field border under the pointer |
| `color.border.selected` | `color.brand.700` | `#005ea2` | The selected item, tab or tile |
| `color.border.error` | `color.error.700` | `#b50909` | A field with an error, always with a message |
| `color.action.primary.background.default` | `color.brand.700` | `#005ea2` | The primary button |
| `color.action.primary.background.hover` | `color.brand.750` | `#1a4480` | The primary button, hovered |
| `color.action.primary.background.pressed` | `color.brand.925` | `#162e51` | The primary button, pressed |
| `color.action.primary.text` | `color.white` | `#ffffff` | The label on the primary button |
| `color.action.secondary.background.default` | `color.white` | `#ffffff` | The secondary button's fill, inside its outline |
| `color.action.secondary.background.hover` | `color.secondary.150` | `#e6eff6` | The secondary button, hovered |
| `color.action.secondary.background.pressed` | `color.secondary.175` | `#d1e2ee` | The secondary button, pressed |
| `color.action.secondary.text` | `color.neutral.625` | `#005ea2` | The label on the secondary button |
| `color.action.accent.background.default` | `color.secondary.600` | `#d83933` | The secondary brand colour as a fill: the Accent button and small highlights |
| `color.action.accent.background.hover` | `color.secondary.750` | `#b50909` | The Accent button, hovered |
| `color.action.accent.background.pressed` | `color.secondary.775` | `#a42b27` | The Accent button, pressed |
| `color.action.accent.text` | `color.white` | `#ffffff` | The label on the secondary brand colour |
| `color.action.secondary.border` | `color.secondary.725` | `#005ea2` | The outline secondary button's border |
| `color.action.destructive.background.default` | `color.error.700` | `#b50909` | A button that deletes or cannot be undone |
| `color.action.destructive.background.hover` | `color.error.750` | `#9c0808` | The destructive button, hovered |
| `color.action.destructive.background.pressed` | `color.error.800` | `#8a0707` | The destructive button, pressed |
| `color.action.destructive.text` | `color.white` | `#ffffff` | The label on the destructive button |
| `color.action.outline.border` | `color.neutral.625` | `#005ea2` | The outline button's border |
| `color.action.outline.text` | `color.neutral.625` | `#005ea2` | The outline button's label |
| `color.action.outline.background.hover` | `color.neutral.125` | `#e6eff6` | The outline button, hovered |
| `color.action.outline.background.pressed` | `color.neutral.188` | `#d1e2ee` | The outline button, pressed |
| `color.action.ghost.background.hover` | `color.neutral.75` | `#f1f1f1` | A ghost button or icon button, hovered |
| `color.action.ghost.background.pressed` | `color.neutral.150` | `#e8e8e8` | A ghost button or icon button, pressed |
| `color.action.selected.background` | `color.brand.700` | `#005ea2` | A checked checkbox, radio, switch or other selected control |
| `color.action.selected.text` | `color.white` | `#ffffff` | The tick, dot or label on a selected control |
| `color.feedback.success.default` | `color.success.600` | `#216e1f` | The success colour: icons, borders and short text |
| `color.feedback.success.subtle` | `color.success.150` | `#dee9dd` | A tinted success background (alerts, badges) |
| `color.feedback.success.text` | `color.success.600` | `#216e1f` | Success text on the page or on the success tint |
| `color.feedback.warning.default` | `color.warning.600` | `#936f38` | The warning colour: icons, borders and short text |
| `color.feedback.warning.subtle` | `color.warning.150` | `#efe9e1` | A tinted warning background (alerts, badges) |
| `color.feedback.warning.text` | `color.warning.650` | `#7d5e30` | Warning text on the page or on the warning tint |
| `color.feedback.error.default` | `color.error.700` | `#b50909` | The error colour: icons, borders and short text |
| `color.feedback.error.subtle` | `color.error.150` | `#f4dada` | A tinted error background (alerts, badges) |
| `color.feedback.error.text` | `color.error.700` | `#b50909` | Error text on the page or on the error tint |
| `color.feedback.info.default` | `color.info.700` | `#2e6276` | The info colour: icons, borders and short text |
| `color.feedback.info.subtle` | `color.info.150` | `#e0e7ea` | A tinted info background (alerts, badges) |
| `color.feedback.info.text` | `color.info.700` | `#2e6276` | Info text on the page or on the info tint |
| `color.focus.ring` | `color.brand.550` | `#0076d6` | The focus ring on every interactive element |
| `color.focus.halo` | `color.brand.175` | `#c7e1f6` | A soft halo around focused fields |
| `color.overlay.scrim` | `color.alpha.scrim` | `rgba(27,27,27,0.48)` | Behind dialogs and drawers |
| `color.chart.1` | `color.brand.700` | `#005ea2` | Data series 1, in order |
| `color.chart.2` | `color.secondary.600` | `#d83933` | Data series 2, in order |
| `color.chart.3` | `color.brand.775` | `#094773` | Data series 3, in order |
| `color.chart.4` | `color.neutral.975` | `#1b1b1b` | Data series 4, in order |
| `color.chart.5` | `color.neutral.650` | `#565c65` | Data series 5, in order |
| `color.chart.6` | `color.info.450` | `#8695a0` | Data series 6, in order |

### Component tokens
| Token | Points at | Value |
|---|---|---|
| `button.primary.background.default` | `color.action.primary.background.default` | `#005ea2` |
| `button.primary.background.hover` | `color.action.primary.background.hover` | `#1a4480` |
| `button.primary.background.pressed` | `color.action.primary.background.pressed` | `#162e51` |
| `button.primary.text` | `color.action.primary.text` | `#ffffff` |
| `button.secondary.background.default` | `color.action.secondary.background.default` | `#ffffff` |
| `button.secondary.background.hover` | `color.action.secondary.background.hover` | `#e6eff6` |
| `button.secondary.background.pressed` | `color.action.secondary.background.pressed` | `#d1e2ee` |
| `button.secondary.text` | `color.action.secondary.text` | `#005ea2` |
| `button.secondary.border` | `color.action.secondary.border` | `#005ea2` |
| `button.accent.background.default` | `color.action.accent.background.default` | `#d83933` |
| `button.accent.background.hover` | `color.action.accent.background.hover` | `#b50909` |
| `button.accent.background.pressed` | `color.action.accent.background.pressed` | `#a42b27` |
| `button.accent.text` | `color.action.accent.text` | `#ffffff` |
| `button.destructive.background.default` | `color.action.destructive.background.default` | `#b50909` |
| `button.destructive.background.hover` | `color.action.destructive.background.hover` | `#9c0808` |
| `button.destructive.background.pressed` | `color.action.destructive.background.pressed` | `#8a0707` |
| `button.destructive.text` | `color.action.destructive.text` | `#ffffff` |
| `button.outline.border` | `color.action.outline.border` | `#005ea2` |
| `button.outline.text` | `color.action.outline.text` | `#005ea2` |
| `button.outline.background.hover` | `color.action.outline.background.hover` | `#e6eff6` |
| `button.outline.background.pressed` | `color.action.outline.background.pressed` | `#d1e2ee` |
| `button.ghost.text` | `color.text.primary` | `#1b1b1b` |
| `button.ghost.background.hover` | `color.action.ghost.background.hover` | `#f1f1f1` |
| `button.ghost.background.pressed` | `color.action.ghost.background.pressed` | `#e8e8e8` |
| `input.background.default` | `color.surface.default` | `#ffffff` |
| `input.background.disabled` | `color.background.subtle` | `#f0f0f0` |
| `input.text` | `color.text.primary` | `#1b1b1b` |
| `input.placeholder` | `color.text.secondary` | `#565c65` |
| `input.border.default` | `color.border.strong` | `#565c65` |
| `input.border.hover` | `color.border.hover` | `#1b1b1b` |
| `input.border.focus` | `color.focus.ring` | `#0076d6` |
| `input.border.error` | `color.border.error` | `#b50909` |
| `checkbox.background.checked` | `color.action.selected.background` | `#005ea2` |
| `checkbox.border` | `color.border.strong` | `#565c65` |
| `checkbox.mark` | `color.action.selected.text` | `#ffffff` |
| `radio.border.default` | `color.border.strong` | `#565c65` |
| `radio.border.checked` | `color.action.selected.background` | `#005ea2` |
| `radio.dot` | `color.action.selected.background` | `#005ea2` |
| `switch.track.off` | `color.border.default` | `#dfe1e2` |
| `switch.track.on` | `color.action.selected.background` | `#005ea2` |
| `switch.thumb` | `color.surface.default` | `#ffffff` |
| `card.background` | `color.surface.default` | `#ffffff` |
| `card.border` | `color.border.default` | `#dfe1e2` |
| `badge.neutral.background` | `color.background.subtle` | `#f0f0f0` |
| `badge.neutral.text` | `color.text.body` | `#1b1b1b` |
| `badge.brand.background` | `color.surface.selected` | `#dbe8f2` |
| `badge.brand.text` | `color.text.on-selected` | `#005ea2` |
| `badge.success.background` | `color.feedback.success.subtle` | `#dee9dd` |
| `badge.success.text` | `color.feedback.success.text` | `#216e1f` |
| `badge.warning.background` | `color.feedback.warning.subtle` | `#efe9e1` |
| `badge.warning.text` | `color.feedback.warning.text` | `#7d5e30` |
| `badge.error.background` | `color.feedback.error.subtle` | `#f4dada` |
| `badge.error.text` | `color.feedback.error.text` | `#b50909` |
| `badge.info.background` | `color.feedback.info.subtle` | `#e0e7ea` |
| `badge.info.text` | `color.feedback.info.text` | `#2e6276` |
| `link.text.default` | `color.text.link` | `#005ea2` |
| `link.text.visited` | `color.text.link-visited` | `#54278f` |
| `nav.item.text` | `color.text.body` | `#1b1b1b` |
| `nav.item.hover.background` | `color.surface.hover` | `#f1f1f1` |
| `nav.item.selected.background` | `color.background.subtle` | `#f0f0f0` |
| `nav.item.selected.text` | `color.text.primary` | `#1b1b1b` |
| `alert.success.background` | `color.feedback.success.subtle` | `#dee9dd` |
| `alert.success.border` | `color.feedback.success.default` | `#216e1f` |
| `alert.success.text` | `color.text.primary` | `#1b1b1b` |
| `alert.warning.background` | `color.feedback.warning.subtle` | `#efe9e1` |
| `alert.warning.border` | `color.feedback.warning.default` | `#936f38` |
| `alert.warning.text` | `color.text.primary` | `#1b1b1b` |
| `alert.error.background` | `color.feedback.error.subtle` | `#f4dada` |
| `alert.error.border` | `color.feedback.error.default` | `#b50909` |
| `alert.error.text` | `color.text.primary` | `#1b1b1b` |
| `alert.info.background` | `color.feedback.info.subtle` | `#e0e7ea` |
| `alert.info.border` | `color.feedback.info.default` | `#2e6276` |
| `alert.info.text` | `color.text.primary` | `#1b1b1b` |
| `toast.background` | `color.background.inverse` | `#1b1b1b` |
| `toast.text` | `color.text.inverse` | `#ffffff` |
| `focus.ring` | `color.focus.ring` | `#0076d6` |

### Palette only
No interface role in light mode points at these steps of `tokens.json` (the dark files have palettes of their own), and none has been checked for any use: use them for illustration, charts with direct labels and tints, never for text, icons, borders or controls.

- `color.brand`: 50, 100, 200, 300, 400, 500, 600, 800, 900, 950
- `color.secondary`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
- `color.neutral`: 50, 200, 300, 400, 500, 600, 700, 800, 900, 950
- `color.success`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
- `color.warning`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
- `color.error`: 50, 100, 200, 300, 400, 500, 600, 900, 950
Every step a role does use is checked for that use (text 4.5:1, icons, field edges, focus and graphics 3:1) in light and dark; the results are in *Accessibility*.

### Moving from core v1.x names
Core v2.0 removed the v1.0–v1.6 colour token names. Rename each to its v2.0 token; the values are the same.

| v1.x name | v2.0 token |
|---|---|
| `surface.ground` | `color.background.canvas` |
| `surface.raised` | `color.surface.raised` |
| `surface.card` | `color.surface.default` |
| `surface.muted` | `color.background.subtle` |
| `ink.primary` | `color.text.primary` |
| `ink.body` | `color.text.body` |
| `ink.muted` | `color.text.secondary` |
| `line.default` | `color.border.default` |
| `line.input` | `color.border.strong` |
| `action.primary-bg` | `color.action.primary.background.default` |
| `action.primary-hover` | `color.action.primary.background.hover` |
| `action.primary-active` | `color.action.primary.background.pressed` |
| `action.secondary-bg` | `color.action.secondary.background.default` |
| `action.secondary-hover` | `color.action.secondary.background.hover` |
| `action.secondary-active` | `color.action.secondary.background.pressed` |
| `action.outline-hover` | `color.action.outline.background.hover` |
| `action.ghost-hover` | `color.action.ghost.background.hover` |
| `action.focus-ring` | `color.focus.ring` |
| `status.success` | `color.feedback.success.default` |
| `status.warning` | `color.feedback.warning.default` |
| `status.error` | `color.feedback.error.default` |
| `status.info` | `color.feedback.info.default` |
| `link.default` | `color.text.link` |
| `link.visited` | `color.text.link-visited` |
| `overlay.scrim` | `color.overlay.scrim` |
| `inverse.surface` | `color.background.inverse` |
| `inverse.ink` | `color.text.inverse` |
| `state.hover` | `color.surface.hover` |
| `state.pressed` | `color.surface.pressed` |
| `state.selected` | `color.surface.selected` |
| `state.on-selected` | `color.text.on-selected` |
| `state.focus` | `color.focus.ring` |
| `state.focus-soft` | `color.focus.halo` |
| `accent` | `color.brand.base` |
| `secondary` | `color.secondary.base` |
| `action.primary-label` | `color.action.primary.text` |
| `deck.accent-1…6` | `color.chart.1…6` |
| `named.<name>` | `color.named.<name>` |
| `color.action.<step> (the button ramp)` | `color.button.<step>` |
| `theme.*` | `$extensions.celestial.preview` (not tokens) |
| `modes.dark.surface / ink / action …` | `modes.dark.color.<role>` (the same v2.0 names) |
| `themes.<id>.light / dark (old names)` | `themes.<id>.light` / dark .color.<role> |

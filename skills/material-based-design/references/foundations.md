# Material-based — Foundations in detail

Part of the Material-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours, the size, padding and type of the button, input, badge and card, and the colour token layers (semantic roles and component tokens). Every value here comes from the same tokens as `tokens.json`.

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
The tonal ramps behind Material-based's colour roles (`color.<ramp>.50–950`; each colour sits at the step its lightness belongs to, named by `color.<ramp>.base`). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#f8f6fb` | `#f0edf6` | `#dcd7ea` | `#c6bddd` | `#aca0cd` | `#9282be` | `#7b68b0` | `#6750a4` | `#4e3d7c` | `#372a57` | `#251c3a` |
| `secondary` | `#f7f7f8` | `#efeff1` | `#dad8de` | `#c3c0c9` | `#a8a5b1` | `#8e8898` | `#767084` | `#625b71` | `#4a4556` | `#34303c` | `#232028` |
| `tertiary` | `#f8f6f7` | `#f2edef` | `#e1d7da` | `#cebec3` | `#b7a0a8` | `#a1828d` | `#8e6875` | `#7d5260` | `#5e3d48` | `#422c33` | `#2d1e23` |
| `neutral` | `#f7f6f7` | `#efefef` | `#dad9db` | `#c3c1c5` | `#a8a5aa` | `#8e8990` | `#736f74` | `#5c595e` | `#444145` | `#313032` | `#212022` |
| `success` | `#f1f8f4` | `#e2f0e7` | `#bbdcc9` | `#8ec4a5` | `#57a879` | `#1f8a4c` | `#19703e` | `#145931` | `#0f4526` | `#0b331c` | `#082314` |
| `warning` | `#faf5ee` | `#f6ecdd` | `#e9d2b1` | `#dbb67f` | `#ca9240` | `#b86e00` | `#955900` | `#784700` | `#5b3600` | `#422800` | `#2e1b00` |
| `error` | `#fcf6f5` | `#f8eceb` | `#efd2d1` | `#e6b7b4` | `#d99390` | `#cd706a` | `#c04c46` | `#b3261e` | `#881d17` | `#621511` | `#430e0b` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#f1eaf2` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e8e1e9` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#e9e0f2` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#6750a4` | Text and icons on the selected fill |
| `state.focus` | `#625b71` | The focus ring |
| `state.focus-soft` | `#dcd5e0` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

## Component sizes
The size, corner, padding and type of each base component: `button.*`, `input.*`, `badge.*` and `card.*` in `tokens.json`, and `--button-padding`, `--button-font`, `--input-radius`, `--card-padding` … in the starter `tokens.css`. Use these, never a typed size.

| Component | Height | Side padding | Corner | Border | Type |
|---|---|---|---|---|---|
| Button | 40px | 24px | full | 1px | 14px / 500 / 0.007em |
| Input | 56px | 12px | 4px | 1px | 16px / 400 |
| Badge | 24px | 10px | 8px | — | 14px / 500 |
| Card | — | 16px | 12px | 0px | body 16px / 1.5 |

## Colour tokens
Material-based's colours come in three layers in `tokens.json` (W3C design-tokens format). Each layer points only at the one below it:

1. **Palette** — the only raw values: tonal ramps (`color.brand.50–950`, `color.neutral.*`, `color.success.*` …, with between steps such as `color.brand.650` where a role needs an exact colour), `color.white`, `color.black` and named colours.
2. **Semantic roles** — what a colour is for. Each is a `{reference}` to a palette step.
3. **Component tokens** — where it is used. Each is a `{reference}` to a semantic role.

Use component tokens inside components, semantic roles in layouts and anything without a component token, and a palette step only for illustration, tints no role covers and the logo. Dark mode and sub-brands change which steps the roles point at; component tokens stay the same. Tools that can't follow references read `assets/tokens.resolved.json`. In Tailwind each token is a variable (`--color-action-primary-background`, `--color-button-primary-background`), so `bg-button-primary-background` works in every mode.

### Semantic roles
| Token | Points at | Value | Use it for |
|---|---|---|---|
| `color.background.canvas` | `color.neutral.25` | `#fef7ff` | The page behind everything |
| `color.background.subtle` | `color.neutral.75` | `#f3edf7` | Bands, wells and alternate sections |
| `color.background.inverse` | `color.neutral.975` | `#1d1b20` | Inverse sections, tooltips and snackbars |
| `color.surface.default` | `color.neutral.63` | `#f7f2fa` | Cards, panels, menus and fields |
| `color.surface.raised` | `color.neutral.63` | `#f7f2fa` | Navigation and raised areas |
| `color.surface.selected` | `color.brand.150` | `#e9e0f2` | The selected row, tab, chip or tile |
| `color.surface.hover` | `color.neutral.150` | `#f1eaf2` | Behind a hovered row, menu item or ghost button |
| `color.surface.pressed` | `color.neutral.175` | `#e8e1e9` | Behind a pressed row, menu item or ghost button |
| `color.text.primary` | `color.neutral.975` | `#1d1b20` | Headings and primary text |
| `color.text.body` | `color.neutral.700` | `#5c595e` | Running text |
| `color.text.secondary` | `color.neutral.750` | `#49454f` | Captions, hints and help text |
| `color.text.disabled` | `color.neutral.350` | `#ada7b0` | Disabled text: secondary text at 45% over the canvas. Exempt from contrast; components still draw disabled with opacity |
| `color.text.inverse` | `color.neutral.25` | `#fef7ff` | Text on the inverse background |
| `color.text.link` | `color.brand.700` | `#6750a4` | Text links |
| `color.text.link-visited` | `color.brand.750` | `#625b71` | Visited links |
| `color.text.on-selected` | `color.brand.700` | `#6750a4` | Text and icons on the selected surface |
| `color.icon.primary` | `color.neutral.975` | `#1d1b20` | Icons beside primary text and on their own |
| `color.icon.secondary` | `color.neutral.750` | `#49454f` | Icons beside secondary text |
| `color.icon.disabled` | `color.neutral.350` | `#ada7b0` | Disabled icons. Exempt from contrast |
| `color.border.subtle` | `color.neutral.250` | `#cac4d0` | Dividers between rows and sections |
| `color.border.default` | `color.neutral.250` | `#cac4d0` | The edge of cards and panels |
| `color.border.strong` | `color.neutral.550` | `#79747e` | Inputs, checkboxes and radios: 3:1 against the page |
| `color.border.hover` | `color.neutral.700` | `#5c595e` | A field border under the pointer |
| `color.border.selected` | `color.brand.700` | `#6750a4` | The selected item, tab or tile |
| `color.border.error` | `color.error.700` | `#b3261e` | A field with an error, always with a message |
| `color.action.primary.background.default` | `color.brand.700` | `#6750a4` | The primary button |
| `color.action.primary.background.hover` | `color.brand.775` | `#59458d` | The primary button, hovered |
| `color.action.primary.background.pressed` | `color.brand.800` | `#4e3d7c` | The primary button, pressed |
| `color.action.primary.text` | `color.white` | `#ffffff` | The label on the primary button |
| `color.action.secondary.background.default` | `color.secondary.150` | `#e8def8` | The secondary button |
| `color.action.secondary.background.hover` | `color.secondary.250` | `#c8bfd5` | The secondary button, hovered |
| `color.action.secondary.background.pressed` | `color.secondary.350` | `#b0a9bc` | The secondary button, pressed |
| `color.action.secondary.text` | `color.neutral.988` | `#1d192b` | The label on the secondary button |
| `color.action.accent.background.default` | `color.secondary.700` | `#625b71` | The secondary brand colour as a fill: the Accent button and small highlights |
| `color.action.accent.background.hover` | `color.secondary.750` | `#544e61` | The Accent button, hovered |
| `color.action.accent.background.pressed` | `color.secondary.800` | `#4a4556` | The Accent button, pressed |
| `color.action.accent.text` | `color.white` | `#ffffff` | The label on the secondary brand colour |
| `color.action.secondary.border` | `color.secondary.150` | `#e8def8` | The secondary button's edge (its own fill) |
| `color.action.destructive.background.default` | `color.error.700` | `#b3261e` | A button that deletes or cannot be undone |
| `color.action.destructive.background.hover` | `color.error.750` | `#9a211a` | The destructive button, hovered |
| `color.action.destructive.background.pressed` | `color.error.800` | `#881d17` | The destructive button, pressed |
| `color.action.destructive.text` | `color.white` | `#ffffff` | The label on the destructive button |
| `color.action.outline.border` | `color.neutral.550` | `#79747e` | The outline button's border |
| `color.action.outline.text` | `color.neutral.650` | `#6750a4` | The outline button's label |
| `color.action.outline.background.hover` | `color.neutral.150` | `#f1eaf2` | The outline button, hovered |
| `color.action.outline.background.pressed` | `color.neutral.188` | `#e6dfe8` | The outline button, pressed |
| `color.action.ghost.background.hover` | `color.neutral.150` | `#f1eaf2` | A ghost button or icon button, hovered |
| `color.action.ghost.background.pressed` | `color.neutral.175` | `#e8e1e9` | A ghost button or icon button, pressed |
| `color.action.selected.background` | `color.brand.700` | `#6750a4` | A checked checkbox, radio, switch or other selected control |
| `color.action.selected.text` | `color.white` | `#ffffff` | The tick, dot or label on a selected control |
| `color.feedback.success.default` | `color.success.500` | `#1f8a4c` | The success colour: icons, borders and short text |
| `color.feedback.success.subtle` | `color.success.150` | `#dde7e4` | A tinted success background (alerts, badges) |
| `color.feedback.success.text` | `color.success.650` | `#196e3d` | Success text on the page or on the success tint |
| `color.feedback.warning.default` | `color.warning.500` | `#b86e00` | The warning colour: icons, borders and short text |
| `color.feedback.warning.subtle` | `color.warning.150` | `#f4e2d9` | A tinted warning background (alerts, badges) |
| `color.feedback.warning.text` | `color.warning.650` | `#8a5300` | Warning text on the page or on the warning tint |
| `color.feedback.error.default` | `color.error.700` | `#b3261e` | The error colour: icons, borders and short text |
| `color.feedback.error.subtle` | `color.error.150` | `#f3d8dd` | A tinted error background (alerts, badges) |
| `color.feedback.error.text` | `color.error.700` | `#b3261e` | Error text on the page or on the error tint |
| `color.feedback.info.default` | `color.info.600` | `#2f62d0` | The info colour: icons, borders and short text |
| `color.feedback.info.subtle` | `color.info.150` | `#dfe1f8` | A tinted info background (alerts, badges) |
| `color.feedback.info.text` | `color.info.650` | `#2d5dc6` | Info text on the page or on the info tint |
| `color.focus.ring` | `color.brand.750` | `#625b71` | The focus ring on every interactive element |
| `color.focus.halo` | `color.brand.250` | `#dcd5e0` | A soft halo around focused fields |
| `color.overlay.scrim` | `color.alpha.scrim` | `rgba(29,27,32,0.48)` | Behind dialogs and drawers |
| `color.chart.1` | `color.brand.700` | `#6750a4` | Data series 1, in order |
| `color.chart.2` | `color.brand.850` | `#4d3d76` | Data series 2, in order |
| `color.chart.3` | `color.brand.550` | `#8f81aa` | Data series 3, in order |
| `color.chart.4` | `color.neutral.700` | `#5c595e` | Data series 4, in order |
| `color.chart.5` | `color.neutral.750` | `#49454f` | Data series 5, in order |
| `color.chart.6` | `color.secondary.550` | `#8d8698` | Data series 6, in order |

### Component tokens
| Token | Points at | Value |
|---|---|---|
| `button.primary.background.default` | `color.action.primary.background.default` | `#6750a4` |
| `button.primary.background.hover` | `color.action.primary.background.hover` | `#59458d` |
| `button.primary.background.pressed` | `color.action.primary.background.pressed` | `#4e3d7c` |
| `button.primary.text` | `color.action.primary.text` | `#ffffff` |
| `button.secondary.background.default` | `color.action.secondary.background.default` | `#e8def8` |
| `button.secondary.background.hover` | `color.action.secondary.background.hover` | `#c8bfd5` |
| `button.secondary.background.pressed` | `color.action.secondary.background.pressed` | `#b0a9bc` |
| `button.secondary.text` | `color.action.secondary.text` | `#1d192b` |
| `button.secondary.border` | `color.action.secondary.border` | `#e8def8` |
| `button.accent.background.default` | `color.action.accent.background.default` | `#625b71` |
| `button.accent.background.hover` | `color.action.accent.background.hover` | `#544e61` |
| `button.accent.background.pressed` | `color.action.accent.background.pressed` | `#4a4556` |
| `button.accent.text` | `color.action.accent.text` | `#ffffff` |
| `button.destructive.background.default` | `color.action.destructive.background.default` | `#b3261e` |
| `button.destructive.background.hover` | `color.action.destructive.background.hover` | `#9a211a` |
| `button.destructive.background.pressed` | `color.action.destructive.background.pressed` | `#881d17` |
| `button.destructive.text` | `color.action.destructive.text` | `#ffffff` |
| `button.outline.border` | `color.action.outline.border` | `#79747e` |
| `button.outline.text` | `color.action.outline.text` | `#6750a4` |
| `button.outline.background.hover` | `color.action.outline.background.hover` | `#f1eaf2` |
| `button.outline.background.pressed` | `color.action.outline.background.pressed` | `#e6dfe8` |
| `button.ghost.text` | `color.text.primary` | `#1d1b20` |
| `button.ghost.background.hover` | `color.action.ghost.background.hover` | `#f1eaf2` |
| `button.ghost.background.pressed` | `color.action.ghost.background.pressed` | `#e8e1e9` |
| `input.background.default` | `color.surface.default` | `#f7f2fa` |
| `input.background.disabled` | `color.background.subtle` | `#f3edf7` |
| `input.text` | `color.text.primary` | `#1d1b20` |
| `input.placeholder` | `color.text.secondary` | `#49454f` |
| `input.border.default` | `color.border.strong` | `#79747e` |
| `input.border.hover` | `color.border.hover` | `#5c595e` |
| `input.border.focus` | `color.focus.ring` | `#625b71` |
| `input.border.error` | `color.border.error` | `#b3261e` |
| `checkbox.background.checked` | `color.action.selected.background` | `#6750a4` |
| `checkbox.border` | `color.border.strong` | `#79747e` |
| `checkbox.mark` | `color.action.selected.text` | `#ffffff` |
| `radio.border.default` | `color.border.strong` | `#79747e` |
| `radio.border.checked` | `color.action.selected.background` | `#6750a4` |
| `radio.dot` | `color.action.selected.background` | `#6750a4` |
| `switch.track.off` | `color.border.default` | `#cac4d0` |
| `switch.track.on` | `color.action.selected.background` | `#6750a4` |
| `switch.thumb` | `color.surface.default` | `#f7f2fa` |
| `card.background` | `color.surface.default` | `#f7f2fa` |
| `card.border` | `color.border.default` | `#cac4d0` |
| `badge.neutral.background` | `color.background.subtle` | `#f3edf7` |
| `badge.neutral.text` | `color.text.body` | `#5c595e` |
| `badge.brand.background` | `color.surface.selected` | `#e9e0f2` |
| `badge.brand.text` | `color.text.on-selected` | `#6750a4` |
| `badge.success.background` | `color.feedback.success.subtle` | `#dde7e4` |
| `badge.success.text` | `color.feedback.success.text` | `#196e3d` |
| `badge.warning.background` | `color.feedback.warning.subtle` | `#f4e2d9` |
| `badge.warning.text` | `color.feedback.warning.text` | `#8a5300` |
| `badge.error.background` | `color.feedback.error.subtle` | `#f3d8dd` |
| `badge.error.text` | `color.feedback.error.text` | `#b3261e` |
| `badge.info.background` | `color.feedback.info.subtle` | `#dfe1f8` |
| `badge.info.text` | `color.feedback.info.text` | `#2d5dc6` |
| `link.text.default` | `color.text.link` | `#6750a4` |
| `link.text.visited` | `color.text.link-visited` | `#625b71` |
| `nav.item.text` | `color.text.body` | `#5c595e` |
| `nav.item.hover.background` | `color.surface.hover` | `#f1eaf2` |
| `nav.item.selected.background` | `color.background.subtle` | `#f3edf7` |
| `nav.item.selected.text` | `color.text.primary` | `#1d1b20` |
| `alert.success.background` | `color.feedback.success.subtle` | `#dde7e4` |
| `alert.success.border` | `color.feedback.success.default` | `#1f8a4c` |
| `alert.success.text` | `color.text.primary` | `#1d1b20` |
| `alert.warning.background` | `color.feedback.warning.subtle` | `#f4e2d9` |
| `alert.warning.border` | `color.feedback.warning.default` | `#b86e00` |
| `alert.warning.text` | `color.text.primary` | `#1d1b20` |
| `alert.error.background` | `color.feedback.error.subtle` | `#f3d8dd` |
| `alert.error.border` | `color.feedback.error.default` | `#b3261e` |
| `alert.error.text` | `color.text.primary` | `#1d1b20` |
| `alert.info.background` | `color.feedback.info.subtle` | `#dfe1f8` |
| `alert.info.border` | `color.feedback.info.default` | `#2f62d0` |
| `alert.info.text` | `color.text.primary` | `#1d1b20` |
| `toast.background` | `color.background.inverse` | `#1d1b20` |
| `toast.text` | `color.text.inverse` | `#fef7ff` |
| `focus.ring` | `color.focus.ring` | `#625b71` |
| `custom.fab.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.icon-buttons.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.icon-buttons.border-strong` | `color.border.strong` | `#79747e` |
| `custom.icon-buttons.accent` | `color.action.selected.background` | `#6750a4` |
| `custom.icon-buttons.on-accent` | `color.action.selected.text` | `#ffffff` |
| `custom.icon-buttons.emphasis` | `color.text.primary` | `#1d1b20` |
| `custom.icon-buttons.on-emphasis` | `color.text.inverse` | `#fef7ff` |
| `custom.segmented-buttons.text` | `color.text.primary` | `#1d1b20` |
| `custom.segmented-buttons.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.segmented-buttons.border-strong` | `color.border.strong` | `#79747e` |
| `custom.segmented-buttons.emphasis` | `color.text.primary` | `#1d1b20` |
| `custom.segmented-buttons.on-emphasis` | `color.text.inverse` | `#fef7ff` |
| `custom.chips.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.chips.border-strong` | `color.border.strong` | `#79747e` |
| `custom.chips.accent` | `color.action.selected.background` | `#6750a4` |
| `custom.chips.emphasis` | `color.text.primary` | `#1d1b20` |
| `custom.chips.on-emphasis` | `color.text.inverse` | `#fef7ff` |
| `custom.switch.text` | `color.text.primary` | `#1d1b20` |
| `custom.switch.border-strong` | `color.border.strong` | `#79747e` |
| `custom.switch.accent` | `color.action.selected.background` | `#6750a4` |
| `custom.slider.accent` | `color.action.selected.background` | `#6750a4` |
| `custom.slider.on-accent` | `color.action.selected.text` | `#ffffff` |
| `custom.lists.canvas` | `color.background.canvas` | `#fef7ff` |
| `custom.lists.text` | `color.text.primary` | `#1d1b20` |
| `custom.lists.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.lists.border` | `color.border.default` | `#cac4d0` |
| `custom.top-app-bars.canvas` | `color.background.canvas` | `#fef7ff` |
| `custom.top-app-bars.text` | `color.text.primary` | `#1d1b20` |
| `custom.top-app-bars.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.top-app-bars.border` | `color.border.default` | `#cac4d0` |
| `custom.navigation-bar.subtle` | `color.background.subtle` | `#f3edf7` |
| `custom.navigation-bar.text` | `color.text.primary` | `#1d1b20` |
| `custom.navigation-bar.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.navigation-bar.emphasis` | `color.text.primary` | `#1d1b20` |
| `custom.navigation-bar.on-emphasis` | `color.text.inverse` | `#fef7ff` |
| `custom.navigation-rail.canvas` | `color.background.canvas` | `#fef7ff` |
| `custom.navigation-rail.text` | `color.text.primary` | `#1d1b20` |
| `custom.navigation-rail.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.navigation-rail.border` | `color.border.default` | `#cac4d0` |
| `custom.navigation-rail.emphasis` | `color.text.primary` | `#1d1b20` |
| `custom.navigation-rail.on-emphasis` | `color.text.inverse` | `#fef7ff` |
| `custom.navigation-drawer.surface` | `color.surface.default` | `#f7f2fa` |
| `custom.navigation-drawer.text` | `color.text.primary` | `#1d1b20` |
| `custom.navigation-drawer.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.navigation-drawer.emphasis` | `color.text.primary` | `#1d1b20` |
| `custom.navigation-drawer.on-emphasis` | `color.text.inverse` | `#fef7ff` |
| `custom.search-bar.text` | `color.text.primary` | `#1d1b20` |
| `custom.search-bar.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.tabs-m3.text` | `color.text.primary` | `#1d1b20` |
| `custom.tabs-m3.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.tabs-m3.border` | `color.border.default` | `#cac4d0` |
| `custom.tabs-m3.accent` | `color.action.selected.background` | `#6750a4` |
| `custom.dialog-m3.text` | `color.text.primary` | `#1d1b20` |
| `custom.dialog-m3.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.dialog-m3.accent` | `color.action.selected.background` | `#6750a4` |
| `custom.sheets.surface` | `color.surface.default` | `#f7f2fa` |
| `custom.sheets.text` | `color.text.primary` | `#1d1b20` |
| `custom.sheets.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.sheets.border-strong` | `color.border.strong` | `#79747e` |
| `custom.sheets.emphasis` | `color.text.primary` | `#1d1b20` |
| `custom.sheets.on-emphasis` | `color.text.inverse` | `#fef7ff` |
| `custom.snackbar-tooltips.subtle` | `color.background.subtle` | `#f3edf7` |
| `custom.snackbar-tooltips.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.snackbar-tooltips.accent` | `color.action.selected.background` | `#6750a4` |
| `custom.pickers.text` | `color.text.primary` | `#1d1b20` |
| `custom.pickers.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.pickers.border-strong` | `color.border.strong` | `#79747e` |
| `custom.pickers.accent` | `color.action.selected.background` | `#6750a4` |
| `custom.pickers.on-accent` | `color.action.selected.text` | `#ffffff` |
| `custom.pickers.emphasis` | `color.text.primary` | `#1d1b20` |
| `custom.pickers.on-emphasis` | `color.text.inverse` | `#fef7ff` |
| `custom.badges-progress.text-secondary` | `color.text.secondary` | `#49454f` |
| `custom.badges-progress.accent` | `color.action.selected.background` | `#6750a4` |
| `custom.bottom-app-bar.subtle` | `color.background.subtle` | `#f3edf7` |
| `custom.bottom-app-bar.text-secondary` | `color.text.secondary` | `#49454f` |

### Palette only
No interface role in light mode points at these steps of `tokens.json` (the dark files have palettes of their own), and none has been checked for any use: use them for illustration, charts with direct labels and tints, never for text, icons, borders or controls.

- `color.brand`: 50, 100, 200, 300, 400, 500, 600, 900, 950
- `color.secondary`: 50, 100, 200, 300, 400, 500, 600, 900, 950
- `color.tertiary`: 50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950
- `color.neutral`: 50, 100, 200, 300, 400, 500, 600, 800, 900, 950
- `color.success`: 50, 100, 200, 300, 400, 600, 700, 800, 900, 950
- `color.warning`: 50, 100, 200, 300, 400, 600, 700, 800, 900, 950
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

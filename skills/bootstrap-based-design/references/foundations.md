# Bootstrap-based — Foundations in detail

Part of the Bootstrap-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours, the size, padding and type of the button, input, badge and card, and the colour token layers (semantic roles and component tokens). Every value here comes from the same tokens as `tokens.json`.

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
The tonal ramps behind Bootstrap-based's colour roles (`color.<ramp>.50–950`; each colour sits at the step its lightness belongs to, named by `color.<ramp>.base`). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#f2f8ff` | `#e6f0ff` | `#c5dcff` | `#9fc6fe` | `#70a9fe` | `#408dfd` | `#0d6efd` | `#0a58ca` | `#084297` | `#062f6d` | `#04204a` |
| `secondary` | `#f6f7f7` | `#eeeff0` | `#d8dadc` | `#bfc2c6` | `#a2a8ad` | `#858d93` | `#6c757d` | `#555c63` | `#40464a` | `#2e3235` | `#1f2224` |
| `neutral` | `#f8f9fa` | `#f2f2f2` | `#dbdcdc` | `#c4c6c7` | `#aaacad` | `#909294` | `#747577` | `#5b5d5e` | `#454546` | `#313232` | `#212122` |
| `success` | `#f3f8f6` | `#e6f2ec` | `#c5e0d4` | `#a0cdb8` | `#72b596` | `#449d74` | `#198754` | `#146a42` | `#0f5032` | `#0b3924` | `#072718` |
| `warning` | `#f7f6f3` | `#f0ede6` | `#dbd6c5` | `#c6bca0` | `#ab9e75` | `#91804a` | `#7a6524` | `#664d03` | `#4d3a02` | `#382a02` | `#271d01` |
| `error` | `#fdf6f6` | `#fceced` | `#f7d2d5` | `#f2b3b9` | `#eb8e96` | `#e46571` | `#dc3545` | `#af2a37` | `#832029` | `#60171e` | `#411015` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#f2f2f2` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e9e9ea` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#ddebff` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#0b5ed7` | Text and icons on the selected fill |
| `state.focus` | `#0d6efd` | The focus ring |
| `state.focus-soft` | `#cadfff` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

## Component sizes
The size, corner, padding and type of each base component: `button.*`, `input.*`, `badge.*` and `card.*` in `tokens.json`, and `--button-padding`, `--button-font`, `--input-radius`, `--card-padding` … in the starter `tokens.css`. Use these, never a typed size.

| Component | Height | Side padding | Corner | Border | Type |
|---|---|---|---|---|---|
| Button | 38px | 12px | 6px | 1px | 16px / 400 |
| Input | 38px | 12px | 6px | 1px | 16px / 400 |
| Badge | 24px | 10px | 6px | — | 12px / 700 |
| Card | — | 16px | 6px | 1px | body 16px / 1.5 |

## Colour tokens
Bootstrap-based's colours come in three layers in `tokens.json` (W3C design-tokens format). Each layer points only at the one below it:

1. **Palette** — the only raw values: tonal ramps (`color.brand.50–950`, `color.neutral.*`, `color.success.*` …, with between steps such as `color.brand.650` where a role needs an exact colour), `color.white`, `color.black` and named colours.
2. **Semantic roles** — what a colour is for. Each is a `{reference}` to a palette step.
3. **Component tokens** — where it is used. Each is a `{reference}` to a semantic role.

Use component tokens inside components, semantic roles in layouts and anything without a component token, and a palette step only for illustration, tints no role covers and the logo. Dark mode and sub-brands change which steps the roles point at; component tokens stay the same. Tools that can't follow references read `assets/tokens.resolved.json`. In Tailwind each token is a variable (`--color-action-primary-background`, `--color-button-primary-background`), so `bg-button-primary-background` works in every mode.

### Semantic roles
| Token | Points at | Value | Use it for |
|---|---|---|---|
| `color.background.canvas` | `color.white` | `#ffffff` | The page behind everything |
| `color.background.subtle` | `color.neutral.50` | `#f8f9fa` | Bands, wells and alternate sections |
| `color.background.inverse` | `color.neutral.925` | `#212529` | Inverse sections, tooltips and snackbars |
| `color.surface.default` | `color.white` | `#ffffff` | Cards, panels, menus and fields |
| `color.surface.raised` | `color.white` | `#ffffff` | Navigation and raised areas |
| `color.surface.selected` | `color.brand.150` | `#ddebff` | The selected row, tab, chip or tile |
| `color.surface.hover` | `color.neutral.100` | `#f2f2f2` | Behind a hovered row, menu item or ghost button |
| `color.surface.pressed` | `color.neutral.150` | `#e9e9ea` | Behind a pressed row, menu item or ghost button |
| `color.text.primary` | `color.neutral.925` | `#212529` | Headings and primary text |
| `color.text.body` | `color.neutral.925` | `#212529` | Running text |
| `color.text.secondary` | `color.neutral.750` | `#595c5f` | Captions, hints and help text |
| `color.text.disabled` | `color.neutral.350` | `#b4b6b7` | Disabled text: secondary text at 45% over the canvas. Exempt from contrast; components still draw disabled with opacity |
| `color.text.inverse` | `color.white` | `#ffffff` | Text on the inverse background |
| `color.text.link` | `color.brand.700` | `#0a58ca` | Text links |
| `color.text.link-visited` | `color.brand.650` | `#5c636a` | Visited links |
| `color.text.on-selected` | `color.brand.625` | `#0b5ed7` | Text and icons on the selected surface |
| `color.icon.primary` | `color.neutral.925` | `#212529` | Icons beside primary text and on their own |
| `color.icon.secondary` | `color.neutral.750` | `#595c5f` | Icons beside secondary text |
| `color.icon.disabled` | `color.neutral.350` | `#b4b6b7` | Disabled icons. Exempt from contrast |
| `color.border.subtle` | `color.neutral.175` | `#dee2e6` | Dividers between rows and sections |
| `color.border.default` | `color.neutral.175` | `#dee2e6` | The edge of cards and panels |
| `color.border.strong` | `color.neutral.650` | `#6c757d` | Inputs, checkboxes and radios: 3:1 against the page |
| `color.border.hover` | `color.neutral.925` | `#212529` | A field border under the pointer |
| `color.border.selected` | `color.brand.600` | `#0d6efd` | The selected item, tab or tile |
| `color.border.error` | `color.error.600` | `#dc3545` | A field with an error, always with a message |
| `color.action.primary.background.default` | `color.brand.600` | `#0d6efd` | The primary button |
| `color.action.primary.background.hover` | `color.brand.625` | `#0b5ed7` | The primary button, hovered |
| `color.action.primary.background.pressed` | `color.brand.700` | `#0a58ca` | The primary button, pressed |
| `color.action.primary.text` | `color.white` | `#ffffff` | The label on the primary button |
| `color.action.secondary.background.default` | `color.secondary.600` | `#6c757d` | The secondary button |
| `color.action.secondary.background.hover` | `color.secondary.650` | `#5d656c` | The secondary button, hovered |
| `color.action.secondary.background.pressed` | `color.secondary.750` | `#52595f` | The secondary button, pressed |
| `color.action.secondary.text` | `color.white` | `#ffffff` | The label on the secondary button |
| `color.action.secondary.border` | `color.secondary.600` | `#6c757d` | The secondary button's edge (its own fill) |
| `color.action.destructive.background.default` | `color.error.600` | `#dc3545` | A button that deletes or cannot be undone |
| `color.action.destructive.background.hover` | `color.error.650` | `#bd2e3b` | The destructive button, hovered |
| `color.action.destructive.background.pressed` | `color.error.750` | `#a72834` | The destructive button, pressed |
| `color.action.destructive.text` | `color.white` | `#ffffff` | The label on the destructive button |
| `color.action.outline.border` | `color.neutral.650` | `#6c757d` | The outline button's border |
| `color.action.outline.text` | `color.neutral.925` | `#212529` | The outline button's label |
| `color.action.outline.background.hover` | `color.neutral.125` | `#f0f1f2` | The outline button, hovered |
| `color.action.outline.background.pressed` | `color.neutral.163` | `#e5e6e8` | The outline button, pressed |
| `color.action.ghost.background.hover` | `color.neutral.100` | `#f2f2f2` | A ghost button or icon button, hovered |
| `color.action.ghost.background.pressed` | `color.neutral.150` | `#e9e9ea` | A ghost button or icon button, pressed |
| `color.action.selected.background` | `color.brand.600` | `#0d6efd` | A checked checkbox, radio, switch or other selected control |
| `color.action.selected.text` | `color.white` | `#ffffff` | The tick, dot or label on a selected control |
| `color.feedback.success.default` | `color.success.600` | `#198754` | The success colour: icons, borders and short text |
| `color.feedback.success.subtle` | `color.success.150` | `#ddede5` | A tinted success background (alerts, badges) |
| `color.feedback.success.text` | `color.success.650` | `#157347` | Success text on the page or on the success tint |
| `color.feedback.warning.default` | `color.warning.700` | `#664d03` | The warning colour: icons, borders and short text |
| `color.feedback.warning.subtle` | `color.warning.150` | `#e8e4d9` | A tinted warning background (alerts, badges) |
| `color.feedback.warning.text` | `color.warning.700` | `#664d03` | Warning text on the page or on the warning tint |
| `color.feedback.error.default` | `color.error.600` | `#dc3545` | The error colour: icons, borders and short text |
| `color.feedback.error.subtle` | `color.error.150` | `#fae1e3` | A tinted error background (alerts, badges) |
| `color.feedback.error.text` | `color.error.675` | `#bb2d3b` | Error text on the page or on the error tint |
| `color.feedback.info.default` | `color.info.800` | `#055160` | The info colour: icons, borders and short text |
| `color.feedback.info.subtle` | `color.info.150` | `#dae5e7` | A tinted info background (alerts, badges) |
| `color.feedback.info.text` | `color.info.800` | `#055160` | Info text on the page or on the info tint |
| `color.focus.ring` | `color.brand.600` | `#0d6efd` | The focus ring on every interactive element |
| `color.focus.halo` | `color.brand.175` | `#cadfff` | A soft halo around focused fields |
| `color.overlay.scrim` | `color.alpha.scrim` | `rgba(33,37,41,0.48)` | Behind dialogs and drawers |
| `color.chart.1` | `color.brand.600` | `#0d6efd` | Data series 1, in order |
| `color.chart.2` | `color.brand.750` | `#1454b3` | Data series 2, in order |
| `color.chart.3` | `color.brand.450` | `#6893d3` | Data series 3, in order |
| `color.chart.4` | `color.neutral.925` | `#212529` | Data series 4, in order |
| `color.chart.5` | `color.neutral.750` | `#595c5f` | Data series 5, in order |
| `color.chart.6` | `color.secondary.450` | `#8292a9` | Data series 6, in order |

### Component tokens
| Token | Points at | Value |
|---|---|---|
| `button.primary.background.default` | `color.action.primary.background.default` | `#0d6efd` |
| `button.primary.background.hover` | `color.action.primary.background.hover` | `#0b5ed7` |
| `button.primary.background.pressed` | `color.action.primary.background.pressed` | `#0a58ca` |
| `button.primary.text` | `color.action.primary.text` | `#ffffff` |
| `button.secondary.background.default` | `color.action.secondary.background.default` | `#6c757d` |
| `button.secondary.background.hover` | `color.action.secondary.background.hover` | `#5d656c` |
| `button.secondary.background.pressed` | `color.action.secondary.background.pressed` | `#52595f` |
| `button.secondary.text` | `color.action.secondary.text` | `#ffffff` |
| `button.secondary.border` | `color.action.secondary.border` | `#6c757d` |
| `button.destructive.background.default` | `color.action.destructive.background.default` | `#dc3545` |
| `button.destructive.background.hover` | `color.action.destructive.background.hover` | `#bd2e3b` |
| `button.destructive.background.pressed` | `color.action.destructive.background.pressed` | `#a72834` |
| `button.destructive.text` | `color.action.destructive.text` | `#ffffff` |
| `button.outline.border` | `color.action.outline.border` | `#6c757d` |
| `button.outline.text` | `color.action.outline.text` | `#212529` |
| `button.outline.background.hover` | `color.action.outline.background.hover` | `#f0f1f2` |
| `button.outline.background.pressed` | `color.action.outline.background.pressed` | `#e5e6e8` |
| `button.ghost.text` | `color.text.primary` | `#212529` |
| `button.ghost.background.hover` | `color.action.ghost.background.hover` | `#f2f2f2` |
| `button.ghost.background.pressed` | `color.action.ghost.background.pressed` | `#e9e9ea` |
| `input.background.default` | `color.surface.default` | `#ffffff` |
| `input.background.disabled` | `color.background.subtle` | `#f8f9fa` |
| `input.text` | `color.text.primary` | `#212529` |
| `input.placeholder` | `color.text.secondary` | `#595c5f` |
| `input.border.default` | `color.border.strong` | `#6c757d` |
| `input.border.hover` | `color.border.hover` | `#212529` |
| `input.border.focus` | `color.focus.ring` | `#0d6efd` |
| `input.border.error` | `color.border.error` | `#dc3545` |
| `checkbox.background.checked` | `color.action.selected.background` | `#0d6efd` |
| `checkbox.border` | `color.border.strong` | `#6c757d` |
| `checkbox.mark` | `color.action.selected.text` | `#ffffff` |
| `radio.border.default` | `color.border.strong` | `#6c757d` |
| `radio.border.checked` | `color.action.selected.background` | `#0d6efd` |
| `radio.dot` | `color.action.selected.background` | `#0d6efd` |
| `switch.track.off` | `color.border.default` | `#dee2e6` |
| `switch.track.on` | `color.action.selected.background` | `#0d6efd` |
| `switch.thumb` | `color.surface.default` | `#ffffff` |
| `card.background` | `color.surface.default` | `#ffffff` |
| `card.border` | `color.border.default` | `#dee2e6` |
| `badge.neutral.background` | `color.background.subtle` | `#f8f9fa` |
| `badge.neutral.text` | `color.text.body` | `#212529` |
| `badge.brand.background` | `color.surface.selected` | `#ddebff` |
| `badge.brand.text` | `color.text.on-selected` | `#0b5ed7` |
| `badge.success.background` | `color.feedback.success.subtle` | `#ddede5` |
| `badge.success.text` | `color.feedback.success.text` | `#157347` |
| `badge.warning.background` | `color.feedback.warning.subtle` | `#e8e4d9` |
| `badge.warning.text` | `color.feedback.warning.text` | `#664d03` |
| `badge.error.background` | `color.feedback.error.subtle` | `#fae1e3` |
| `badge.error.text` | `color.feedback.error.text` | `#bb2d3b` |
| `badge.info.background` | `color.feedback.info.subtle` | `#dae5e7` |
| `badge.info.text` | `color.feedback.info.text` | `#055160` |
| `link.text.default` | `color.text.link` | `#0a58ca` |
| `link.text.visited` | `color.text.link-visited` | `#5c636a` |
| `nav.item.text` | `color.text.body` | `#212529` |
| `nav.item.hover.background` | `color.surface.hover` | `#f2f2f2` |
| `nav.item.selected.background` | `color.background.subtle` | `#f8f9fa` |
| `nav.item.selected.text` | `color.text.primary` | `#212529` |
| `alert.success.background` | `color.feedback.success.subtle` | `#ddede5` |
| `alert.success.border` | `color.feedback.success.default` | `#198754` |
| `alert.success.text` | `color.text.primary` | `#212529` |
| `alert.warning.background` | `color.feedback.warning.subtle` | `#e8e4d9` |
| `alert.warning.border` | `color.feedback.warning.default` | `#664d03` |
| `alert.warning.text` | `color.text.primary` | `#212529` |
| `alert.error.background` | `color.feedback.error.subtle` | `#fae1e3` |
| `alert.error.border` | `color.feedback.error.default` | `#dc3545` |
| `alert.error.text` | `color.text.primary` | `#212529` |
| `alert.info.background` | `color.feedback.info.subtle` | `#dae5e7` |
| `alert.info.border` | `color.feedback.info.default` | `#055160` |
| `alert.info.text` | `color.text.primary` | `#212529` |
| `toast.background` | `color.background.inverse` | `#212529` |
| `toast.text` | `color.text.inverse` | `#ffffff` |
| `focus.ring` | `color.focus.ring` | `#0d6efd` |

### Palette only
No interface role in light mode points at these steps of `tokens.json` (the dark files have palettes of their own), and none has been checked for any use: use them for illustration, charts with direct labels and tints, never for text, icons, borders or controls.

- `color.brand`: 50, 100, 200, 300, 400, 500, 800, 900, 950
- `color.secondary`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
- `color.neutral`: 200, 300, 400, 500, 600, 700, 800, 900, 950
- `color.success`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
- `color.warning`: 50, 100, 200, 300, 400, 500, 600, 800, 900, 950
- `color.error`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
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

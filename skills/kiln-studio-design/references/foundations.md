# Kiln Studio — Foundations in detail

Part of the Kiln Studio design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours, the size, padding and type of the button, input, badge and card, and the colour token layers (semantic roles and component tokens). Every value here comes from the same tokens as `tokens.json`.

## Text roles
Use text by role, never by raw size: every role below is a token in `tokens.json` (`type.role.*`) and a Tailwind class (`text-<role>`). 13 of 13 roles carry Kiln Studio's own values; the rest are derived from its body size and type ratio.

| Role | Use it for | Font | Size (mobile) | Line height | Weight | Tracking | Tokens |
|---|---|---|---|---|---|---|---|
| `display` | Hero and campaign headlines, one per page | Space Grotesk | 128px (56px) | 0.92 (0.98) | 600 | -0.05em | `size.1500` · `line-height.100` · `weight.semibold` · `letter-spacing.tight-7` |
| `heading-xl` | Page title (h1) | Space Grotesk | 88px (44px) | 0.95 (1) | 600 | -0.04em | `size.1400` · `line-height.200` · `weight.semibold` · `letter-spacing.tight-6` |
| `heading-lg` | Section heading (h2) | Space Grotesk | 56px (34px) | 1 | 600 | -0.03em | `size.1300` · `line-height.400` · `weight.semibold` · `letter-spacing.tight-5` |
| `heading-md` | Sub-section and card-group heading (h3) | Space Grotesk | 36px (26px) | 1.08 | 600 | -0.02em | `size.1000` · `line-height.600` · `weight.semibold` · `letter-spacing.tightest` |
| `heading-sm` | Card title and small heading (h4) | Space Grotesk | 24px (20px) | 1.2 | 600 | -0.01em | `size.700` · `line-height.800` · `weight.semibold` · `letter-spacing.tighter` |
| `body-lg` | Lead paragraph and intro text | Inter | 20px (18px) | 1.45 | 400 | -0.005em | `size.600` · `line-height.1100` · `weight.regular` · `letter-spacing.tight` |
| `body-md` | Default body text and form values | Inter | 16px | 1.55 | 400 | 0 | `size.400` · `line-height.1300` · `weight.regular` · `letter-spacing.normal` |
| `body-sm` | Supporting body text, table cells, help text | Inter | 14px | 1.5 | 400 | 0 | `size.300` · `line-height.1200` · `weight.regular` · `letter-spacing.normal` |
| `label` | Buttons, field labels, tabs and chips | Inter | 14px | 1.1 | 500 | 0 | `size.300` · `line-height.700` · `weight.medium` · `letter-spacing.normal` |
| `caption` | Captions, meta and timestamps | IBM Plex Mono | 12px | 1.3 | 400 | +0.06em, uppercase | `size.100` · `line-height.900` · `weight.regular` · `letter-spacing.wider` |
| `code` | Code, IDs and tabular figures | IBM Plex Mono | 13px | 1.5 | 400 | 0 | `size.200` · `line-height.1200` · `weight.regular` · `letter-spacing.normal` |
| `index-title` | Project titles in the project index rows | Space Grotesk | 40px (24px) | 1.05 | 500 | -0.025em | `size.1100` · `line-height.500` · `weight.medium` · `letter-spacing.tight-4` |
| `credit` | Case-study credits and image captions in sentence case | IBM Plex Mono | 13px (12px) | 1.4 | 400 | +0.02em | `size.200` · `line-height.1000` · `weight.regular` · `letter-spacing.wide` |

Rules: one `heading-xl` per page and never skip a level; body text stays at `body-md` or larger for reading; text resizes to 200% without loss; mobile sizes apply below 640px.

## Spacing roles
Space by role, never by raw pixels: each role is a token in `tokens.json` (`space.*`) on the 4px scale and a Tailwind value (`p-inset-md`, `gap-stack-md`). Kiln Studio uses the **Comfortable** density; the other densities are listed for compact tables and roomy marketing pages.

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
| `radius.control` | 2px | Buttons, toggles and other pressable controls |
| `radius.field` | 2px | Inputs, selects and text areas |
| `radius.badge` | 2px | Badges, tags and chips |
| `radius.box` | 2px | Alerts, toasts, tooltips and other small boxes of text |
| `radius.surface` | 2px | Cards, panels and tiles |
| `radius.overlay` | 2px | Dialogs, sheets and drawers |
| `radius.popover` | 2px | Menus, popovers and dropdown lists |
| `radius.nested` | 2px | An element inside a surface: the surface radius minus its padding step, never larger than its parent |
| `radius.round` | 9999px | Avatars, pills and round icon buttons |

Nested corners: an inner corner is its parent's radius minus the padding between them, and never larger than the parent.

## Border roles
Decorative borders separate; functional borders carry meaning and must reach 3:1 (`border.*`).

| Role | Width | Style | Colour | Use it for |
|---|---|---|---|---|
| `border.divider` | 1px | solid | `#dcd9d1` | Decorative: rules between rows and sections |
| `border.surface` | 1px | solid | `#dcd9d1` | Decorative: the edge of cards and panels |
| `border.field` | 1px | solid | `#8c887f` | Functional: inputs, checkboxes and radios (3:1 against the page) |
| `border.selected` | 2px | solid | `#ff4f1f` | Functional: the selected item, tab or tile |
| `border.error` | 2px | solid | `#a8152e` | Functional: a field with an error, always with a message |
| `border.focus` | 2px | solid | `#bf3b17` | Functional: the focus ring, offset 2px, on every interactive element |

## Elevation roles
Depth shows hierarchy, never decoration. Kiln Studio's depth is **Hairline** (`elevationRoles.*`, with the z-index each level sits on).

| Role | Shadow | z-index | Use it for |
|---|---|---|---|
| `elevation.surface` | none | 0 | The page and flat sections |
| `elevation.card` | none | 0 | Cards and tiles; separated by a 1px #dcd9d1 border or a tone step |
| `elevation.raised` | none | 100 | Hovered or dragged cards, sticky headers; separated by a 1px #dcd9d1 border or a tone step |
| `elevation.overlay` | none | 200 | Menus, popovers and tooltips |
| `elevation.modal` | `0 12px 32px -8px rgba(0,0,0,.22)` | 400 | Dialogs, sheets and drawers, above a scrim |
| `elevation.toast` | none | 500 | Toasts and snackbars, above everything |

A modal sits above a scrim; only one modal level is open at a time. On dark surfaces, lift with a lighter surface tone, not a darker shadow.

## Motion roles
Motion explains a change, never decorates (`motion.*`). With "reduce motion" on, movement is removed and only the listed fallback remains.

| Role | Duration | Easing | Use it for | Reduced motion |
|---|---|---|---|---|
| `motion.feedback` | 120ms | `cubic-bezier(.2,0,0,1)` (standard) | Hover, press, toggle and focus changes | instant |
| `motion.transition` | 200ms | `cubic-bezier(.2,0,0,1)` (standard) | Expanding, revealing, switching tabs and moving within a page | instant |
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
| `layout.container` | 1440px | The widest the page content grows; centred, with the margin either side |
| `layout.reading` | 68ch | The widest a column of running text grows |
| `layout.columns` | 12 (desktop) | Columns in the page grid |
| `layout.gutter` | 24px (desktop) | Space between grid columns |
| `layout.margin` | 32px (desktop) | Space between the content and the screen edge |

## Colour primitives and states
The tonal ramps behind Kiln Studio's colour roles (`color.<ramp>.50–950`; each colour sits at the step its lightness belongs to, named by `color.<ramp>.base`). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#fff4f2` | `#ffeae5` | `#ffd0c3` | `#ffb19b` | `#ff8666` | `#ff4f1f` | `#ce4019` | `#a53314` | `#7c260f` | `#5a1c0b` | `#3e1307` |
| `secondary` | `#f5f6f6` | `#ebedec` | `#d0d6d3` | `#b3bdb7` | `#909f96` | `#6f8276` | `#51695b` | `#385242` | `#1f3d2b` | `#182e21` | `#112017` |
| `neutral` | `#f7f7f6` | `#eeeded` | `#d7d7d6` | `#bebebc` | `#a0a09e` | `#848381` | `#6a6a68` | `#555553` | `#403f3f` | `#2e2e2d` | `#20201f` |
| `success` | `#f4f7f5` | `#ebf0ec` | `#d0ddd2` | `#b1c8b6` | `#8dae94` | `#6a9673` | `#4a7f55` | `#2e6b3a` | `#22502b` | `#193a1f` | `#112715` |
| `warning` | `#f8f6f1` | `#f2ece2` | `#e1d4bd` | `#cdb992` | `#b69861` | `#9f772e` | `#8a5a00` | `#6e4800` | `#543700` | `#3d2800` | `#2b1c00` |
| `error` | `#fbf5f6` | `#f7ebed` | `#eed0d5` | `#e2b2ba` | `#d58d99` | `#c66677` | `#b84155` | `#a8152e` | `#801023` | `#5e0c1a` | `#430812` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#e8e7e4` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#dfdedb` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#f7ded4` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#b33716` | Text and icons on the selected fill |
| `state.focus` | `#bf3b17` | The focus ring |
| `state.focus-soft` | `#eaccc1` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

## Component sizes
The size, corner, padding and type of each base component: `button.*`, `input.*`, `badge.*` and `card.*` in `tokens.json`, and `--button-padding`, `--button-font`, `--input-radius`, `--card-padding` … in the starter `tokens.css`. Use these, never a typed size.

| Component | Height | Side padding | Corner | Border | Type |
|---|---|---|---|---|---|
| Button | 44px | 20px | 2px | 1px | 14px / 500 |
| Input | 44px | 12px | 2px | 1px | 16px / 400 |
| Badge | 24px | 10px | 2px | — | 12px / 400 / uppercase |
| Card | — | 24px | 2px | 1px | body 16px / 1.55 |

## Colour tokens
Kiln Studio's colours come in three layers in `tokens.json` (W3C design-tokens format). Each layer points only at the one below it:

1. **Palette** — the only raw values: tonal ramps (`color.brand.50–950`, `color.neutral.*`, `color.success.*` …, with between steps such as `color.brand.650` where a role needs an exact colour), `color.white`, `color.black` and named colours.
2. **Semantic roles** — what a colour is for. Each is a `{reference}` to a palette step.
3. **Component tokens** — where it is used. Each is a `{reference}` to a semantic role.

Use component tokens inside components, semantic roles in layouts and anything without a component token, and a palette step only for illustration, tints no role covers and the logo. Dark mode and sub-brands change which steps the roles point at; component tokens stay the same. Tools that can't follow references read `assets/tokens.resolved.json`. In Tailwind each token is a variable (`--color-action-primary-background`, `--color-button-primary-background`), so `bg-button-primary-background` works in every mode.

### Semantic roles
| Token | Points at | Value | Use it for |
|---|---|---|---|
| `color.background.canvas` | `color.neutral.75` | `#f6f5f1` | The page behind everything |
| `color.background.subtle` | `color.neutral.150` | `#ecebe7` | Bands, wells and alternate sections |
| `color.background.inverse` | `color.neutral.975` | `#111111` | Inverse sections, tooltips and snackbars |
| `color.surface.default` | `color.white` | `#ffffff` | Cards, panels, menus and fields |
| `color.surface.raised` | `color.white` | `#ffffff` | Navigation and raised areas |
| `color.surface.selected` | `color.brand.150` | `#f7ded4` | The selected row, tab, chip or tile |
| `color.surface.hover` | `color.neutral.175` | `#e8e7e4` | Behind a hovered row, menu item or ghost button |
| `color.surface.pressed` | `color.neutral.188` | `#dfdedb` | Behind a pressed row, menu item or ghost button |
| `color.text.primary` | `color.neutral.975` | `#111111` | Headings and primary text |
| `color.text.body` | `color.neutral.750` | `#515150` | Running text |
| `color.text.secondary` | `color.neutral.650` | `#6b6862` | Captions, hints and help text |
| `color.text.disabled` | `color.neutral.350` | `#b7b6b1` | Disabled text: secondary text at 45% over the canvas. Exempt from contrast; components still draw disabled with opacity |
| `color.text.inverse` | `color.neutral.75` | `#f6f5f1` | Text on the inverse background |
| `color.text.link` | `color.brand.650` | `#bf3b17` | Text links |
| `color.text.link-visited` | `color.brand.850` | `#1f3d2b` | Visited links |
| `color.text.on-selected` | `color.brand.675` | `#b33716` | Text and icons on the selected surface |
| `color.icon.primary` | `color.neutral.975` | `#111111` | Icons beside primary text and on their own |
| `color.icon.secondary` | `color.neutral.650` | `#6b6862` | Icons beside secondary text |
| `color.icon.disabled` | `color.neutral.350` | `#b7b6b1` | Disabled icons. Exempt from contrast |
| `color.border.subtle` | `color.neutral.194` | `#dcd9d1` | Dividers between rows and sections |
| `color.border.default` | `color.neutral.194` | `#dcd9d1` | The edge of cards and panels |
| `color.border.strong` | `color.neutral.450` | `#8c887f` | Inputs, checkboxes and radios: 3:1 against the page |
| `color.border.hover` | `color.neutral.750` | `#515150` | A field border under the pointer |
| `color.border.selected` | `color.brand.500` | `#ff4f1f` | The selected item, tab or tile |
| `color.border.error` | `color.error.700` | `#a8152e` | A field with an error, always with a message |
| `color.action.primary.background.default` | `color.brand.500` | `#ff4f1f` | The primary button |
| `color.action.primary.background.hover` | `color.brand.550` | `#df5732` | The primary button, hovered |
| `color.action.primary.background.pressed` | `color.brand.575` | `#ca5f41` | The primary button, pressed |
| `color.action.primary.text` | `color.neutral.975` | `#111111` | The label on the primary button |
| `color.action.secondary.background.default` | `color.secondary.800` | `#1f3d2b` | The secondary button |
| `color.action.secondary.background.hover` | `color.secondary.850` | `#1b3425` | The secondary button, hovered |
| `color.action.secondary.background.pressed` | `color.secondary.900` | `#182e21` | The secondary button, pressed |
| `color.action.secondary.text` | `color.white` | `#ffffff` | The label on the secondary button |
| `color.action.secondary.border` | `color.secondary.800` | `#1f3d2b` | The secondary button's edge (its own fill) |
| `color.action.destructive.background.default` | `color.error.700` | `#a8152e` | A button that deletes or cannot be undone |
| `color.action.destructive.background.hover` | `color.error.750` | `#901228` | The destructive button, hovered |
| `color.action.destructive.background.pressed` | `color.error.800` | `#801023` | The destructive button, pressed |
| `color.action.destructive.text` | `color.white` | `#ffffff` | The label on the destructive button |
| `color.action.outline.border` | `color.neutral.425` | `#ff4f1f` | The outline button's border |
| `color.action.outline.text` | `color.neutral.675` | `#a63314` | The outline button's label |
| `color.action.outline.background.hover` | `color.neutral.163` | `#f7e4dc` | The outline button, hovered |
| `color.action.outline.background.pressed` | `color.neutral.191` | `#f8d7cb` | The outline button, pressed |
| `color.action.ghost.background.hover` | `color.neutral.175` | `#e8e7e4` | A ghost button or icon button, hovered |
| `color.action.ghost.background.pressed` | `color.neutral.188` | `#dfdedb` | A ghost button or icon button, pressed |
| `color.action.selected.background` | `color.brand.500` | `#ff4f1f` | A checked checkbox, radio, switch or other selected control |
| `color.action.selected.text` | `color.neutral.975` | `#111111` | The tick, dot or label on a selected control |
| `color.feedback.success.default` | `color.success.700` | `#2e6b3a` | The success colour: icons, borders and short text |
| `color.feedback.success.subtle` | `color.success.150` | `#d8e0d6` | A tinted success background (alerts, badges) |
| `color.feedback.success.text` | `color.success.700` | `#2e6b3a` | Success text on the page or on the success tint |
| `color.feedback.warning.default` | `color.warning.600` | `#8a5a00` | The warning colour: icons, borders and short text |
| `color.feedback.warning.subtle` | `color.warning.150` | `#e6decd` | A tinted warning background (alerts, badges) |
| `color.feedback.warning.text` | `color.warning.650` | `#835600` | Warning text on the page or on the warning tint |
| `color.feedback.error.default` | `color.error.700` | `#a8152e` | The error colour: icons, borders and short text |
| `color.feedback.error.subtle` | `color.error.150` | `#ead3d4` | A tinted error background (alerts, badges) |
| `color.feedback.error.text` | `color.error.700` | `#a8152e` | Error text on the page or on the error tint |
| `color.feedback.info.default` | `color.info.600` | `#2f62d0` | The info colour: icons, borders and short text |
| `color.feedback.info.subtle` | `color.info.150` | `#d8dfec` | A tinted info background (alerts, badges) |
| `color.feedback.info.text` | `color.info.650` | `#2a58bb` | Info text on the page or on the info tint |
| `color.focus.ring` | `color.brand.650` | `#bf3b17` | The focus ring on every interactive element |
| `color.focus.halo` | `color.brand.250` | `#eaccc1` | A soft halo around focused fields |
| `color.overlay.scrim` | `color.alpha.scrim` | `rgba(17,17,17,0.48)` | Behind dialogs and drawers |
| `color.chart.1` | `color.brand.500` | `#ff4f1f` | Data series 1, in order |
| `color.chart.2` | `color.brand.850` | `#1f3d2b` | Data series 2, in order |
| `color.chart.3` | `color.neutral.663` | `#ac391a` | Data series 3, in order |
| `color.chart.4` | `color.neutral.750` | `#515150` | Data series 4, in order |
| `color.chart.5` | `color.neutral.650` | `#6b6862` | Data series 5, in order |
| `color.chart.6` | `color.neutral.475` | `#9c8178` | Data series 6, in order |

### Component tokens
| Token | Points at | Value |
|---|---|---|
| `button.primary.background.default` | `color.action.primary.background.default` | `#ff4f1f` |
| `button.primary.background.hover` | `color.action.primary.background.hover` | `#df5732` |
| `button.primary.background.pressed` | `color.action.primary.background.pressed` | `#ca5f41` |
| `button.primary.text` | `color.action.primary.text` | `#111111` |
| `button.secondary.background.default` | `color.action.secondary.background.default` | `#1f3d2b` |
| `button.secondary.background.hover` | `color.action.secondary.background.hover` | `#1b3425` |
| `button.secondary.background.pressed` | `color.action.secondary.background.pressed` | `#182e21` |
| `button.secondary.text` | `color.action.secondary.text` | `#ffffff` |
| `button.secondary.border` | `color.action.secondary.border` | `#1f3d2b` |
| `button.destructive.background.default` | `color.action.destructive.background.default` | `#a8152e` |
| `button.destructive.background.hover` | `color.action.destructive.background.hover` | `#901228` |
| `button.destructive.background.pressed` | `color.action.destructive.background.pressed` | `#801023` |
| `button.destructive.text` | `color.action.destructive.text` | `#ffffff` |
| `button.outline.border` | `color.action.outline.border` | `#ff4f1f` |
| `button.outline.text` | `color.action.outline.text` | `#a63314` |
| `button.outline.background.hover` | `color.action.outline.background.hover` | `#f7e4dc` |
| `button.outline.background.pressed` | `color.action.outline.background.pressed` | `#f8d7cb` |
| `button.ghost.text` | `color.text.primary` | `#111111` |
| `button.ghost.background.hover` | `color.action.ghost.background.hover` | `#e8e7e4` |
| `button.ghost.background.pressed` | `color.action.ghost.background.pressed` | `#dfdedb` |
| `input.background.default` | `color.surface.default` | `#ffffff` |
| `input.background.disabled` | `color.background.subtle` | `#ecebe7` |
| `input.text` | `color.text.primary` | `#111111` |
| `input.placeholder` | `color.text.secondary` | `#6b6862` |
| `input.border.default` | `color.border.strong` | `#8c887f` |
| `input.border.hover` | `color.border.hover` | `#515150` |
| `input.border.focus` | `color.focus.ring` | `#bf3b17` |
| `input.border.error` | `color.border.error` | `#a8152e` |
| `checkbox.background.checked` | `color.action.selected.background` | `#ff4f1f` |
| `checkbox.border` | `color.border.strong` | `#8c887f` |
| `checkbox.mark` | `color.action.selected.text` | `#111111` |
| `radio.border.default` | `color.border.strong` | `#8c887f` |
| `radio.border.checked` | `color.action.selected.background` | `#ff4f1f` |
| `radio.dot` | `color.action.selected.background` | `#ff4f1f` |
| `switch.track.off` | `color.border.default` | `#dcd9d1` |
| `switch.track.on` | `color.action.selected.background` | `#ff4f1f` |
| `switch.thumb` | `color.surface.default` | `#ffffff` |
| `card.background` | `color.surface.default` | `#ffffff` |
| `card.border` | `color.border.default` | `#dcd9d1` |
| `badge.neutral.background` | `color.background.subtle` | `#ecebe7` |
| `badge.neutral.text` | `color.text.body` | `#515150` |
| `badge.brand.background` | `color.surface.selected` | `#f7ded4` |
| `badge.brand.text` | `color.text.on-selected` | `#b33716` |
| `badge.success.background` | `color.feedback.success.subtle` | `#d8e0d6` |
| `badge.success.text` | `color.feedback.success.text` | `#2e6b3a` |
| `badge.warning.background` | `color.feedback.warning.subtle` | `#e6decd` |
| `badge.warning.text` | `color.feedback.warning.text` | `#835600` |
| `badge.error.background` | `color.feedback.error.subtle` | `#ead3d4` |
| `badge.error.text` | `color.feedback.error.text` | `#a8152e` |
| `badge.info.background` | `color.feedback.info.subtle` | `#d8dfec` |
| `badge.info.text` | `color.feedback.info.text` | `#2a58bb` |
| `link.text.default` | `color.text.link` | `#bf3b17` |
| `link.text.visited` | `color.text.link-visited` | `#1f3d2b` |
| `nav.item.text` | `color.text.body` | `#515150` |
| `nav.item.hover.background` | `color.surface.hover` | `#e8e7e4` |
| `nav.item.selected.background` | `color.background.subtle` | `#ecebe7` |
| `nav.item.selected.text` | `color.text.primary` | `#111111` |
| `alert.success.background` | `color.feedback.success.subtle` | `#d8e0d6` |
| `alert.success.border` | `color.feedback.success.default` | `#2e6b3a` |
| `alert.success.text` | `color.text.primary` | `#111111` |
| `alert.warning.background` | `color.feedback.warning.subtle` | `#e6decd` |
| `alert.warning.border` | `color.feedback.warning.default` | `#8a5a00` |
| `alert.warning.text` | `color.text.primary` | `#111111` |
| `alert.error.background` | `color.feedback.error.subtle` | `#ead3d4` |
| `alert.error.border` | `color.feedback.error.default` | `#a8152e` |
| `alert.error.text` | `color.text.primary` | `#111111` |
| `alert.info.background` | `color.feedback.info.subtle` | `#d8dfec` |
| `alert.info.border` | `color.feedback.info.default` | `#2f62d0` |
| `alert.info.text` | `color.text.primary` | `#111111` |
| `toast.background` | `color.background.inverse` | `#111111` |
| `toast.text` | `color.text.inverse` | `#f6f5f1` |
| `focus.ring` | `color.focus.ring` | `#bf3b17` |
| `custom.project-figure.canvas` | `color.background.canvas` | `#f6f5f1` |
| `custom.project-figure.subtle` | `color.background.subtle` | `#ecebe7` |
| `custom.project-figure.text-secondary` | `color.text.secondary` | `#6b6862` |
| `custom.quote-band.canvas` | `color.background.canvas` | `#f6f5f1` |
| `custom.quote-band.surface` | `color.surface.default` | `#ffffff` |
| `custom.quote-band.text` | `color.text.primary` | `#111111` |
| `custom.quote-band.text-secondary` | `color.text.secondary` | `#6b6862` |
| `custom.quote-band.border` | `color.border.default` | `#dcd9d1` |
| `custom.next-project-link.canvas` | `color.background.canvas` | `#f6f5f1` |
| `custom.next-project-link.text` | `color.text.primary` | `#111111` |
| `custom.next-project-link.text-secondary` | `color.text.secondary` | `#6b6862` |
| `custom.next-project-link.border` | `color.border.default` | `#dcd9d1` |
| `custom.next-project-link.accent` | `color.action.selected.background` | `#ff4f1f` |
| `custom.next-project-link.on-selected` | `color.text.on-selected` | `#b33716` |
| `custom.next-project-link.focus` | `color.focus.ring` | `#bf3b17` |
| `custom.next-project-link.hover` | `color.surface.hover` | `#e8e7e4` |

### Palette only
No interface role in light mode points at these steps of `tokens.json` (the dark files have palettes of their own), and none has been checked for any use: use them for illustration, charts with direct labels and tints, never for text, icons, borders or controls.

- `color.brand`: 50, 100, 200, 300, 400, 600, 700, 800, 900, 950
- `color.secondary`: 50, 100, 200, 300, 400, 500, 600, 700, 950
- `color.neutral`: 50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950
- `color.success`: 50, 100, 200, 300, 400, 500, 600, 800, 900, 950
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

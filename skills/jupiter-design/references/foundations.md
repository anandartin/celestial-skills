# Jupiter Admin Kit — Foundations in detail

Part of the Jupiter Admin Kit design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours, the size, padding and type of the button, input, badge and card, and the colour token layers (semantic roles and component tokens). Every value here comes from the same tokens as `tokens.json`.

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
The tonal ramps behind Jupiter Admin Kit's colour roles (`color.<ramp>.50–950`; each colour sits at the step its lightness belongs to, named by `color.<ramp>.base`). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#f5f8f9` | `#ebeff2` | `#d1dce2` | `#b4c5d0` | `#91abba` | `#6f91a5` | `#507992` | `#3f6073` | `#2f4856` | `#22333e` | `#17222a` |
| `secondary` | `#faf5f3` | `#f5ede8` | `#e9d4c9` | `#dab8a8` | `#c9967e` | `#b87556` | `#a8562f` | `#864425` | `#65341c` | `#492514` | `#32190e` |
| `neutral` | `#f5f5f6` | `#e8eaea` | `#cfd2d4` | `#b1b5b8` | `#8e9498` | `#75797d` | `#5f6365` | `#4c4f51` | `#393c3e` | `#2a2c2d` | `#1d1e1f` |
| `success` | `#f2f8f4` | `#e6f1ea` | `#c5dccd` | `#a1c8ae` | `#73ad87` | `#479262` | `#1e7a3e` | `#186232` | `#124a25` | `#0d361b` | `#092513` |
| `warning` | `#f8f6f1` | `#f2ece2` | `#e1d4bd` | `#cdb992` | `#b69861` | `#9f772e` | `#8a5a00` | `#6e4800` | `#543700` | `#3d2800` | `#2b1c00` |
| `error` | `#fcf6f5` | `#f8eceb` | `#f0d2d0` | `#e6b7b3` | `#da938e` | `#ce6e67` | `#c14b42` | `#b42318` | `#891b12` | `#64130d` | `#440d09` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#f1f2f3` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e8eaea` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#e7ecf0` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#486d83` | Text and icons on the selected fill |
| `state.focus` | `#507992` | The focus ring |
| `state.focus-soft` | `#d9e2e7` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

## Component sizes
The size, corner, padding and type of each base component: `button.*`, `input.*`, `badge.*` and `card.*` in `tokens.json`, and `--button-padding`, `--button-font`, `--input-radius`, `--card-padding` … in the starter `tokens.css`. Use these, never a typed size.

| Component | Height | Side padding | Corner | Border | Type |
|---|---|---|---|---|---|
| Button | 36px | 14px | 6px | 1px | 14px / 500 |
| Input | 36px | 12px | 6px | 1px | 14px / 400 |
| Badge | 24px | 10px | 6px | — | 12px / 500 |
| Card | — | 16px | 12px | 1px | body 16px / 1.5 |

## Colour tokens
Jupiter Admin Kit's colours come in three layers in `tokens.json` (W3C design-tokens format). Each layer points only at the one below it:

1. **Palette** — the only raw values: tonal ramps (`color.brand.50–950`, `color.neutral.*`, `color.success.*` …, with between steps such as `color.brand.650` where a role needs an exact colour), `color.white`, `color.black` and named colours.
2. **Semantic roles** — what a colour is for. Each is a `{reference}` to a palette step.
3. **Component tokens** — where it is used. Each is a `{reference}` to a semantic role.

Use component tokens inside components, semantic roles in layouts and anything without a component token, and a palette step only for illustration, tints no role covers and the logo. Dark mode and sub-brands change which steps the roles point at; component tokens stay the same. Tools that can't follow references read `assets/tokens.resolved.json`. In Tailwind each token is a variable (`--color-action-primary-background`, `--color-button-primary-background`), so `bg-button-primary-background` works in every mode.

### Semantic roles
| Token | Points at | Value | Use it for |
|---|---|---|---|
| `color.background.canvas` | `color.white` | `#ffffff` | The page behind everything |
| `color.background.subtle` | `color.neutral.25` | `#f3f6f8` | Bands, wells and alternate sections |
| `color.background.inverse` | `color.neutral.925` | `#1c2830` | Inverse sections, tooltips and snackbars |
| `color.surface.default` | `color.white` | `#ffffff` | Cards, panels, menus and fields |
| `color.surface.raised` | `color.neutral.75` | `#eef3f6` | Navigation and raised areas |
| `color.surface.selected` | `color.brand.150` | `#e7ecf0` | The selected row, tab, chip or tile |
| `color.surface.hover` | `color.neutral.88` | `#f1f2f3` | Behind a hovered row, menu item or ghost button |
| `color.surface.pressed` | `color.neutral.100` | `#e8eaea` | Behind a pressed row, menu item or ghost button |
| `color.text.primary` | `color.neutral.925` | `#1c2830` | Headings and primary text |
| `color.text.body` | `color.neutral.750` | `#34434d` | Running text |
| `color.text.secondary` | `color.neutral.550` | `#586873` | Captions, hints and help text |
| `color.text.disabled` | `color.neutral.250` | `#b4bbc0` | Disabled text: secondary text at 45% over the canvas. Exempt from contrast; components still draw disabled with opacity |
| `color.text.inverse` | `color.white` | `#ffffff` | Text on the inverse background |
| `color.text.link` | `color.brand.650` | `#3e6077` | Text links |
| `color.text.link-visited` | `color.brand.625` | `#974d2a` | Visited links |
| `color.text.on-selected` | `color.brand.613` | `#486d83` | Text and icons on the selected surface |
| `color.icon.primary` | `color.neutral.925` | `#1c2830` | Icons beside primary text and on their own |
| `color.icon.secondary` | `color.neutral.550` | `#586873` | Icons beside secondary text |
| `color.icon.disabled` | `color.neutral.250` | `#b4bbc0` | Disabled icons. Exempt from contrast |
| `color.border.subtle` | `color.neutral.150` | `#dbe3e9` | Dividers between rows and sections |
| `color.border.default` | `color.neutral.150` | `#dbe3e9` | The edge of cards and panels |
| `color.border.strong` | `color.neutral.350` | `#8796a1` | Inputs, checkboxes and radios: 3:1 against the page |
| `color.border.hover` | `color.neutral.750` | `#34434d` | A field border under the pointer |
| `color.border.selected` | `color.brand.600` | `#507992` | The selected item, tab or tile |
| `color.border.error` | `color.error.700` | `#b42318` | A field with an error, always with a message |
| `color.action.primary.background.default` | `color.brand.600` | `#507992` | The primary button |
| `color.action.primary.background.hover` | `color.brand.650` | `#3e6077` | The primary button, hovered |
| `color.action.primary.background.pressed` | `color.brand.750` | `#375469` | The primary button, pressed |
| `color.action.primary.text` | `color.white` | `#ffffff` | The label on the primary button |
| `color.action.secondary.background.default` | `color.secondary.600` | `#a8562f` | The secondary button |
| `color.action.secondary.background.hover` | `color.secondary.650` | `#904a28` | The secondary button, hovered |
| `color.action.secondary.background.pressed` | `color.secondary.750` | `#804124` | The secondary button, pressed |
| `color.action.secondary.text` | `color.white` | `#ffffff` | The label on the secondary button |
| `color.action.secondary.border` | `color.secondary.600` | `#a8562f` | The secondary button's edge (its own fill) |
| `color.action.destructive.background.default` | `color.error.700` | `#b42318` | A button that deletes or cannot be undone |
| `color.action.destructive.background.hover` | `color.error.750` | `#9b1e15` | The destructive button, hovered |
| `color.action.destructive.background.pressed` | `color.error.800` | `#891b12` | The destructive button, pressed |
| `color.action.destructive.text` | `color.white` | `#ffffff` | The label on the destructive button |
| `color.action.outline.border` | `color.neutral.525` | `#507992` | The outline button's border |
| `color.action.outline.text` | `color.neutral.575` | `#44677c` | The outline button's label |
| `color.action.outline.background.hover` | `color.neutral.94` | `#eef2f4` | The outline button, hovered |
| `color.action.outline.background.pressed` | `color.neutral.125` | `#e0e7eb` | The outline button, pressed |
| `color.action.ghost.background.hover` | `color.neutral.88` | `#f1f2f3` | A ghost button or icon button, hovered |
| `color.action.ghost.background.pressed` | `color.neutral.100` | `#e8eaea` | A ghost button or icon button, pressed |
| `color.action.selected.background` | `color.brand.600` | `#507992` | A checked checkbox, radio, switch or other selected control |
| `color.action.selected.text` | `color.white` | `#ffffff` | The tick, dot or label on a selected control |
| `color.feedback.success.default` | `color.success.600` | `#1e7a3e` | The success colour: icons, borders and short text |
| `color.feedback.success.subtle` | `color.success.150` | `#ddebe2` | A tinted success background (alerts, badges) |
| `color.feedback.success.text` | `color.success.650` | `#1d743b` | Success text on the page or on the success tint |
| `color.feedback.warning.default` | `color.warning.600` | `#8a5a00` | The warning colour: icons, borders and short text |
| `color.feedback.warning.subtle` | `color.warning.150` | `#ede6d9` | A tinted warning background (alerts, badges) |
| `color.feedback.warning.text` | `color.warning.600` | `#8a5a00` | Warning text on the page or on the warning tint |
| `color.feedback.error.default` | `color.error.700` | `#b42318` | The error colour: icons, borders and short text |
| `color.feedback.error.subtle` | `color.error.150` | `#f4dedc` | A tinted error background (alerts, badges) |
| `color.feedback.error.text` | `color.error.700` | `#b42318` | Error text on the page or on the error tint |
| `color.feedback.info.default` | `color.info.600` | `#2f62d0` | The info colour: icons, borders and short text |
| `color.feedback.info.subtle` | `color.info.150` | `#e0e7f8` | A tinted info background (alerts, badges) |
| `color.feedback.info.text` | `color.info.650` | `#2d5dc6` | Info text on the page or on the info tint |
| `color.focus.ring` | `color.brand.600` | `#507992` | The focus ring on every interactive element |
| `color.focus.halo` | `color.brand.175` | `#d9e2e7` | A soft halo around focused fields |
| `color.overlay.scrim` | `color.alpha.scrim` | `rgba(28,40,48,0.48)` | Behind dialogs and drawers |
| `color.chart.1` | `color.brand.600` | `#507992` | Data series 1, in order |
| `color.chart.2` | `color.secondary.600` | `#a8562f` | Data series 2, in order |
| `color.chart.3` | `color.brand.725` | `#3e5d70` | Data series 3, in order |
| `color.chart.4` | `color.neutral.750` | `#34434d` | Data series 4, in order |
| `color.chart.5` | `color.neutral.550` | `#586873` | Data series 5, in order |
| `color.chart.6` | `color.neutral.375` | `#8a959c` | Data series 6, in order |

### Component tokens
| Token | Points at | Value |
|---|---|---|
| `button.primary.background.default` | `color.action.primary.background.default` | `#507992` |
| `button.primary.background.hover` | `color.action.primary.background.hover` | `#3e6077` |
| `button.primary.background.pressed` | `color.action.primary.background.pressed` | `#375469` |
| `button.primary.text` | `color.action.primary.text` | `#ffffff` |
| `button.secondary.background.default` | `color.action.secondary.background.default` | `#a8562f` |
| `button.secondary.background.hover` | `color.action.secondary.background.hover` | `#904a28` |
| `button.secondary.background.pressed` | `color.action.secondary.background.pressed` | `#804124` |
| `button.secondary.text` | `color.action.secondary.text` | `#ffffff` |
| `button.secondary.border` | `color.action.secondary.border` | `#a8562f` |
| `button.destructive.background.default` | `color.action.destructive.background.default` | `#b42318` |
| `button.destructive.background.hover` | `color.action.destructive.background.hover` | `#9b1e15` |
| `button.destructive.background.pressed` | `color.action.destructive.background.pressed` | `#891b12` |
| `button.destructive.text` | `color.action.destructive.text` | `#ffffff` |
| `button.outline.border` | `color.action.outline.border` | `#507992` |
| `button.outline.text` | `color.action.outline.text` | `#44677c` |
| `button.outline.background.hover` | `color.action.outline.background.hover` | `#eef2f4` |
| `button.outline.background.pressed` | `color.action.outline.background.pressed` | `#e0e7eb` |
| `button.ghost.text` | `color.text.primary` | `#1c2830` |
| `button.ghost.background.hover` | `color.action.ghost.background.hover` | `#f1f2f3` |
| `button.ghost.background.pressed` | `color.action.ghost.background.pressed` | `#e8eaea` |
| `input.background.default` | `color.surface.default` | `#ffffff` |
| `input.background.disabled` | `color.background.subtle` | `#f3f6f8` |
| `input.text` | `color.text.primary` | `#1c2830` |
| `input.placeholder` | `color.text.secondary` | `#586873` |
| `input.border.default` | `color.border.strong` | `#8796a1` |
| `input.border.hover` | `color.border.hover` | `#34434d` |
| `input.border.focus` | `color.focus.ring` | `#507992` |
| `input.border.error` | `color.border.error` | `#b42318` |
| `checkbox.background.checked` | `color.action.selected.background` | `#507992` |
| `checkbox.border` | `color.border.strong` | `#8796a1` |
| `checkbox.mark` | `color.action.selected.text` | `#ffffff` |
| `radio.border.default` | `color.border.strong` | `#8796a1` |
| `radio.border.checked` | `color.action.selected.background` | `#507992` |
| `radio.dot` | `color.action.selected.background` | `#507992` |
| `switch.track.off` | `color.border.default` | `#dbe3e9` |
| `switch.track.on` | `color.action.selected.background` | `#507992` |
| `switch.thumb` | `color.surface.default` | `#ffffff` |
| `card.background` | `color.surface.default` | `#ffffff` |
| `card.border` | `color.border.default` | `#dbe3e9` |
| `badge.neutral.background` | `color.background.subtle` | `#f3f6f8` |
| `badge.neutral.text` | `color.text.body` | `#34434d` |
| `badge.brand.background` | `color.surface.selected` | `#e7ecf0` |
| `badge.brand.text` | `color.text.on-selected` | `#486d83` |
| `badge.success.background` | `color.feedback.success.subtle` | `#ddebe2` |
| `badge.success.text` | `color.feedback.success.text` | `#1d743b` |
| `badge.warning.background` | `color.feedback.warning.subtle` | `#ede6d9` |
| `badge.warning.text` | `color.feedback.warning.text` | `#8a5a00` |
| `badge.error.background` | `color.feedback.error.subtle` | `#f4dedc` |
| `badge.error.text` | `color.feedback.error.text` | `#b42318` |
| `badge.info.background` | `color.feedback.info.subtle` | `#e0e7f8` |
| `badge.info.text` | `color.feedback.info.text` | `#2d5dc6` |
| `link.text.default` | `color.text.link` | `#3e6077` |
| `link.text.visited` | `color.text.link-visited` | `#974d2a` |
| `nav.item.text` | `color.text.body` | `#34434d` |
| `nav.item.hover.background` | `color.surface.hover` | `#f1f2f3` |
| `nav.item.selected.background` | `color.background.subtle` | `#f3f6f8` |
| `nav.item.selected.text` | `color.text.primary` | `#1c2830` |
| `alert.success.background` | `color.feedback.success.subtle` | `#ddebe2` |
| `alert.success.border` | `color.feedback.success.default` | `#1e7a3e` |
| `alert.success.text` | `color.text.primary` | `#1c2830` |
| `alert.warning.background` | `color.feedback.warning.subtle` | `#ede6d9` |
| `alert.warning.border` | `color.feedback.warning.default` | `#8a5a00` |
| `alert.warning.text` | `color.text.primary` | `#1c2830` |
| `alert.error.background` | `color.feedback.error.subtle` | `#f4dedc` |
| `alert.error.border` | `color.feedback.error.default` | `#b42318` |
| `alert.error.text` | `color.text.primary` | `#1c2830` |
| `alert.info.background` | `color.feedback.info.subtle` | `#e0e7f8` |
| `alert.info.border` | `color.feedback.info.default` | `#2f62d0` |
| `alert.info.text` | `color.text.primary` | `#1c2830` |
| `toast.background` | `color.background.inverse` | `#1c2830` |
| `toast.text` | `color.text.inverse` | `#ffffff` |
| `focus.ring` | `color.focus.ring` | `#507992` |

### Palette only
No interface role in light mode points at these steps of `tokens.json` (the dark files have palettes of their own), and none has been checked for any use: use them for illustration, charts with direct labels and tints, never for text, icons, borders or controls.

- `color.brand`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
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

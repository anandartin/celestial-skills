# Nova — Foundations in detail

Part of the Nova design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours, the size, padding and type of the button, input, badge and card, and the colour token layers (semantic roles and component tokens). Every value here comes from the same tokens as `tokens.json`.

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
The tonal ramps behind Nova's colour roles (`color.<ramp>.50–950`; each colour sits at the step its lightness belongs to, named by `color.<ramp>.base`). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#f5f5fe` | `#ebecfd` | `#ced2fb` | `#afb7f8` | `#8994f5` | `#6270f1` | `#3c4eee` | `#303cbd` | `#252f91` | `#1b236c` | `#13184b` |
| `secondary` | `#e6f9ff` | `#cbf4ff` | `#7ee3ff` | `#6fc8e1` | `#5eaabe` | `#4d8b9d` | `#3e707e` | `#325a65` | `#25434c` | `#1b3138` | `#132226` |
| `neutral` | `#f5f5f5` | `#ededed` | `#d6d7d7` | `#bdbebe` | `#9fa0a0` | `#828383` | `#6a6a6a` | `#545555` | `#3f3f3f` | `#2e2e2e` | `#1f2020` |
| `success` | `#f2f9f6` | `#e4f2ec` | `#c0e0d2` | `#99ccb6` | `#69b493` | `#379a6f` | `#06824c` | `#05683d` | `#044e2d` | `#033921` | `#022717` |
| `warning` | `#faf7f1` | `#f5eee3` | `#e8d6be` | `#dabd95` | `#c89d62` | `#b77e30` | `#a66100` | `#844d00` | `#623a00` | `#472a00` | `#311d00` |
| `error` | `#fcf5f4` | `#faebe8` | `#f3d2ca` | `#ebb3a7` | `#e28f7d` | `#d7674e` | `#cc3c1d` | `#a23017` | `#7b2412` | `#5a1a0d` | `#3e1209` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#ecedef` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e2e4e5` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#dfe4fc` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#3c4eee` | Text and icons on the selected fill |
| `state.focus` | `#3c4eee` | The focus ring |
| `state.focus-soft` | `#d0d6fa` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.4 | Disabled controls: 40% opacity, never a new grey; disabled text is exempt from contrast |

## Component sizes
The size, corner, padding and type of each base component: `button.*`, `input.*`, `badge.*` and `card.*` in `tokens.json`, and `--button-padding`, `--button-font`, `--input-radius`, `--card-padding` … in the starter `tokens.css`. Use these, never a typed size.

| Component | Height | Side padding | Corner | Border | Type |
|---|---|---|---|---|---|
| Button | 44px | 24px | 7px | 1px | 14px / 600 |
| Input | 48px | 12px | 8px | 1px | 16px / 400 |
| Badge | 24px | 10px | 6px | — | 14px / 400 |
| Card | — | 20px | 8px | 0px | body 16px / 1.38 |

## Colour tokens
Nova's colours come in three layers in `tokens.json` (W3C design-tokens format). Each layer points only at the one below it:

1. **Palette** — the only raw values: tonal ramps (`color.brand.50–950`, `color.neutral.*`, `color.success.*` …, with between steps such as `color.brand.650` where a role needs an exact colour), `color.white`, `color.black` and named colours.
2. **Semantic roles** — what a colour is for. Each is a `{reference}` to a palette step.
3. **Component tokens** — where it is used. Each is a `{reference}` to a semantic role.

Use component tokens inside components, semantic roles in layouts and anything without a component token, and a palette step only for illustration, tints no role covers and the logo. Dark mode and sub-brands change which steps the roles point at; component tokens stay the same. Tools that can't follow references read `assets/tokens.resolved.json`. In Tailwind each token is a variable (`--color-action-primary-background`, `--color-button-primary-background`), so `bg-button-primary-background` works in every mode.

### Semantic roles
| Token | Points at | Value | Use it for |
|---|---|---|---|
| `color.background.canvas` | `color.neutral.25` | `#fafcfe` | The page behind everything |
| `color.background.subtle` | `color.neutral.50` | `#f5f5f5` | Bands, wells and alternate sections |
| `color.background.inverse` | `color.neutral.975` | `#0a0908` | Inverse sections, tooltips and snackbars |
| `color.surface.default` | `color.white` | `#ffffff` | Cards, panels, menus and fields |
| `color.surface.raised` | `color.white` | `#ffffff` | Navigation and raised areas |
| `color.surface.selected` | `color.brand.150` | `#dfe4fc` | The selected row, tab, chip or tile |
| `color.surface.hover` | `color.neutral.150` | `#ecedef` | Behind a hovered row, menu item or ghost button |
| `color.surface.pressed` | `color.neutral.175` | `#e2e4e5` | Behind a pressed row, menu item or ghost button |
| `color.text.primary` | `color.neutral.975` | `#0a0908` | Headings and primary text |
| `color.text.body` | `color.neutral.750` | `#4a4a68` | Running text |
| `color.text.secondary` | `color.neutral.650` | `#66666e` | Captions, hints and help text |
| `color.text.disabled` | `color.neutral.250` | `#bfc0c4` | Disabled text: secondary text at 40% over the canvas. Exempt from contrast; components still draw disabled with opacity |
| `color.text.inverse` | `color.neutral.25` | `#fafcfe` | Text on the inverse background |
| `color.text.link` | `color.brand.600` | `#3c4eee` | Text links |
| `color.text.link-visited` | `color.brand.550` | `#3f7280` | Visited links |
| `color.text.on-selected` | `color.brand.600` | `#3c4eee` | Text and icons on the selected surface |
| `color.icon.primary` | `color.neutral.975` | `#0a0908` | Icons beside primary text and on their own |
| `color.icon.secondary` | `color.neutral.650` | `#66666e` | Icons beside secondary text |
| `color.icon.disabled` | `color.neutral.250` | `#bfc0c4` | Disabled icons. Exempt from contrast |
| `color.border.subtle` | `color.neutral.163` | `#e6e6e9` | Dividers between rows and sections |
| `color.border.default` | `color.neutral.163` | `#e6e6e9` | The edge of cards and panels |
| `color.border.strong` | `color.neutral.963` | `#181d21` | Inputs, checkboxes and radios: 3:1 against the page |
| `color.border.hover` | `color.neutral.750` | `#4a4a68` | A field border under the pointer |
| `color.border.selected` | `color.brand.600` | `#3c4eee` | The selected item, tab or tile |
| `color.border.error` | `color.error.600` | `#cc3c1d` | A field with an error, always with a message |
| `color.action.primary.background.default` | `color.brand.600` | `#3c4eee` | The primary button |
| `color.action.primary.background.hover` | `color.brand.700` | `#303cbd` | The primary button, hovered |
| `color.action.primary.background.pressed` | `color.brand.850` | `#232c8c` | The primary button, pressed |
| `color.action.primary.text` | `color.white` | `#ffffff` | The label on the primary button |
| `color.action.secondary.background.default` | `color.secondary.200` | `#7ee3ff` | The secondary button |
| `color.action.secondary.background.hover` | `color.secondary.350` | `#6cc3db` | The secondary button, hovered |
| `color.action.secondary.background.pressed` | `color.secondary.375` | `#60adc2` | The secondary button, pressed |
| `color.action.secondary.text` | `color.neutral.850` | `#232c8c` | The label on the secondary button |
| `color.action.secondary.border` | `color.secondary.200` | `#7ee3ff` | The secondary button's edge (its own fill) |
| `color.action.destructive.background.default` | `color.error.600` | `#cc3c1d` | A button that deletes or cannot be undone |
| `color.action.destructive.background.hover` | `color.error.650` | `#af3419` | The destructive button, hovered |
| `color.action.destructive.background.pressed` | `color.error.750` | `#9b2e16` | The destructive button, pressed |
| `color.action.destructive.text` | `color.white` | `#ffffff` | The label on the destructive button |
| `color.action.outline.border` | `color.neutral.675` | `#3c4eee` | The outline button's border |
| `color.action.outline.text` | `color.neutral.850` | `#232c8c` | The outline button's label |
| `color.action.outline.background.hover` | `color.neutral.157` | `#e7ebfc` | The outline button, hovered |
| `color.action.outline.background.pressed` | `color.neutral.188` | `#d8ddfb` | The outline button, pressed |
| `color.action.ghost.background.hover` | `color.neutral.150` | `#ecedef` | A ghost button or icon button, hovered |
| `color.action.ghost.background.pressed` | `color.neutral.175` | `#e2e4e5` | A ghost button or icon button, pressed |
| `color.action.selected.background` | `color.brand.600` | `#3c4eee` | A checked checkbox, radio, switch or other selected control |
| `color.action.selected.text` | `color.white` | `#ffffff` | The tick, dot or label on a selected control |
| `color.feedback.success.default` | `color.success.600` | `#06824c` | The success colour: icons, borders and short text |
| `color.feedback.success.subtle` | `color.success.150` | `#d5eae3` | A tinted success background (alerts, badges) |
| `color.feedback.success.text` | `color.success.650` | `#056f41` | Success text on the page or on the success tint |
| `color.feedback.warning.default` | `color.warning.600` | `#a66100` | The warning colour: icons, borders and short text |
| `color.feedback.warning.subtle` | `color.warning.150` | `#ede5d8` | A tinted warning background (alerts, badges) |
| `color.feedback.warning.text` | `color.warning.650` | `#955700` | Warning text on the page or on the warning tint |
| `color.feedback.error.default` | `color.error.600` | `#cc3c1d` | The error colour: icons, borders and short text |
| `color.feedback.error.subtle` | `color.error.150` | `#f3dfdc` | A tinted error background (alerts, badges) |
| `color.feedback.error.text` | `color.error.675` | `#ad3319` | Error text on the page or on the error tint |
| `color.feedback.info.default` | `color.info.600` | `#2f62d0` | The info colour: icons, borders and short text |
| `color.feedback.info.subtle` | `color.info.150` | `#dce5f7` | A tinted info background (alerts, badges) |
| `color.feedback.info.text` | `color.info.650` | `#2d5dc6` | Info text on the page or on the info tint |
| `color.focus.ring` | `color.brand.600` | `#3c4eee` | The focus ring on every interactive element |
| `color.focus.halo` | `color.brand.175` | `#d0d6fa` | A soft halo around focused fields |
| `color.overlay.scrim` | `color.alpha.scrim` | `rgba(10,9,8,0.48)` | Behind dialogs and drawers |
| `color.chart.1` | `color.brand.600` | `#3c4eee` | Data series 1, in order |
| `color.chart.2` | `color.secondary.450` | `#5597a9` | Data series 2, in order |
| `color.chart.3` | `color.brand.750` | `#2b369e` | Data series 3, in order |
| `color.chart.4` | `color.neutral.750` | `#4a4a68` | Data series 4, in order |
| `color.chart.5` | `color.neutral.650` | `#66666e` | Data series 5, in order |
| `color.chart.6` | `color.neutral.450` | `#878ba5` | Data series 6, in order |

### Component tokens
| Token | Points at | Value |
|---|---|---|
| `button.primary.background.default` | `color.action.primary.background.default` | `#3c4eee` |
| `button.primary.background.hover` | `color.action.primary.background.hover` | `#303cbd` |
| `button.primary.background.pressed` | `color.action.primary.background.pressed` | `#232c8c` |
| `button.primary.text` | `color.action.primary.text` | `#ffffff` |
| `button.secondary.background.default` | `color.action.secondary.background.default` | `#7ee3ff` |
| `button.secondary.background.hover` | `color.action.secondary.background.hover` | `#6cc3db` |
| `button.secondary.background.pressed` | `color.action.secondary.background.pressed` | `#60adc2` |
| `button.secondary.text` | `color.action.secondary.text` | `#232c8c` |
| `button.secondary.border` | `color.action.secondary.border` | `#7ee3ff` |
| `button.destructive.background.default` | `color.action.destructive.background.default` | `#cc3c1d` |
| `button.destructive.background.hover` | `color.action.destructive.background.hover` | `#af3419` |
| `button.destructive.background.pressed` | `color.action.destructive.background.pressed` | `#9b2e16` |
| `button.destructive.text` | `color.action.destructive.text` | `#ffffff` |
| `button.outline.border` | `color.action.outline.border` | `#3c4eee` |
| `button.outline.text` | `color.action.outline.text` | `#232c8c` |
| `button.outline.background.hover` | `color.action.outline.background.hover` | `#e7ebfc` |
| `button.outline.background.pressed` | `color.action.outline.background.pressed` | `#d8ddfb` |
| `button.ghost.text` | `color.text.primary` | `#0a0908` |
| `button.ghost.background.hover` | `color.action.ghost.background.hover` | `#ecedef` |
| `button.ghost.background.pressed` | `color.action.ghost.background.pressed` | `#e2e4e5` |
| `input.background.default` | `color.surface.default` | `#ffffff` |
| `input.background.disabled` | `color.background.subtle` | `#f5f5f5` |
| `input.text` | `color.text.primary` | `#0a0908` |
| `input.placeholder` | `color.text.secondary` | `#66666e` |
| `input.border.default` | `color.border.strong` | `#181d21` |
| `input.border.hover` | `color.border.hover` | `#4a4a68` |
| `input.border.focus` | `color.focus.ring` | `#3c4eee` |
| `input.border.error` | `color.border.error` | `#cc3c1d` |
| `checkbox.background.checked` | `color.action.selected.background` | `#3c4eee` |
| `checkbox.border` | `color.border.strong` | `#181d21` |
| `checkbox.mark` | `color.action.selected.text` | `#ffffff` |
| `radio.border.default` | `color.border.strong` | `#181d21` |
| `radio.border.checked` | `color.action.selected.background` | `#3c4eee` |
| `radio.dot` | `color.action.selected.background` | `#3c4eee` |
| `switch.track.off` | `color.border.default` | `#e6e6e9` |
| `switch.track.on` | `color.action.selected.background` | `#3c4eee` |
| `switch.thumb` | `color.surface.default` | `#ffffff` |
| `card.background` | `color.surface.default` | `#ffffff` |
| `card.border` | `color.border.default` | `#e6e6e9` |
| `badge.neutral.background` | `color.background.subtle` | `#f5f5f5` |
| `badge.neutral.text` | `color.text.body` | `#4a4a68` |
| `badge.brand.background` | `color.surface.selected` | `#dfe4fc` |
| `badge.brand.text` | `color.text.on-selected` | `#3c4eee` |
| `badge.success.background` | `color.feedback.success.subtle` | `#d5eae3` |
| `badge.success.text` | `color.feedback.success.text` | `#056f41` |
| `badge.warning.background` | `color.feedback.warning.subtle` | `#ede5d8` |
| `badge.warning.text` | `color.feedback.warning.text` | `#955700` |
| `badge.error.background` | `color.feedback.error.subtle` | `#f3dfdc` |
| `badge.error.text` | `color.feedback.error.text` | `#ad3319` |
| `badge.info.background` | `color.feedback.info.subtle` | `#dce5f7` |
| `badge.info.text` | `color.feedback.info.text` | `#2d5dc6` |
| `link.text.default` | `color.text.link` | `#3c4eee` |
| `link.text.visited` | `color.text.link-visited` | `#3f7280` |
| `nav.item.text` | `color.text.body` | `#4a4a68` |
| `nav.item.hover.background` | `color.surface.hover` | `#ecedef` |
| `nav.item.selected.background` | `color.background.subtle` | `#f5f5f5` |
| `nav.item.selected.text` | `color.text.primary` | `#0a0908` |
| `alert.success.background` | `color.feedback.success.subtle` | `#d5eae3` |
| `alert.success.border` | `color.feedback.success.default` | `#06824c` |
| `alert.success.text` | `color.text.primary` | `#0a0908` |
| `alert.warning.background` | `color.feedback.warning.subtle` | `#ede5d8` |
| `alert.warning.border` | `color.feedback.warning.default` | `#a66100` |
| `alert.warning.text` | `color.text.primary` | `#0a0908` |
| `alert.error.background` | `color.feedback.error.subtle` | `#f3dfdc` |
| `alert.error.border` | `color.feedback.error.default` | `#cc3c1d` |
| `alert.error.text` | `color.text.primary` | `#0a0908` |
| `alert.info.background` | `color.feedback.info.subtle` | `#dce5f7` |
| `alert.info.border` | `color.feedback.info.default` | `#2f62d0` |
| `alert.info.text` | `color.text.primary` | `#0a0908` |
| `toast.background` | `color.background.inverse` | `#0a0908` |
| `toast.text` | `color.text.inverse` | `#fafcfe` |
| `focus.ring` | `color.focus.ring` | `#3c4eee` |
| `custom.stepper.surface` | `color.surface.default` | `#ffffff` |
| `custom.stepper.text` | `color.text.primary` | `#0a0908` |
| `custom.stepper.text-body` | `color.text.body` | `#4a4a68` |
| `custom.stepper.text-secondary` | `color.text.secondary` | `#66666e` |
| `custom.stepper.border` | `color.border.default` | `#e6e6e9` |
| `custom.stepper.border-strong` | `color.border.strong` | `#181d21` |
| `custom.stepper.accent` | `color.action.selected.background` | `#3c4eee` |
| `custom.stepper.on-accent` | `color.action.selected.text` | `#ffffff` |
| `custom.stepper.selected` | `color.surface.selected` | `#dfe4fc` |
| `custom.stepper.on-selected` | `color.text.on-selected` | `#3c4eee` |
| `custom.stepper.error` | `color.feedback.error.default` | `#cc3c1d` |
| `custom.stepper.hover` | `color.surface.hover` | `#ecedef` |
| `custom.stat-tile.subtle` | `color.background.subtle` | `#f5f5f5` |
| `custom.stat-tile.text` | `color.text.primary` | `#0a0908` |
| `custom.stat-tile.text-body` | `color.text.body` | `#4a4a68` |
| `custom.stat-tile.text-secondary` | `color.text.secondary` | `#66666e` |
| `custom.stat-tile.on-selected` | `color.text.on-selected` | `#3c4eee` |
| `custom.chart-block.subtle` | `color.background.subtle` | `#f5f5f5` |
| `custom.chart-block.text` | `color.text.primary` | `#0a0908` |
| `custom.chart-block.text-body` | `color.text.body` | `#4a4a68` |
| `custom.chart-block.border` | `color.border.default` | `#e6e6e9` |
| `custom.chart-block.border-strong` | `color.border.strong` | `#181d21` |
| `custom.chart-block.accent` | `color.action.selected.background` | `#3c4eee` |
| `custom.chart-block.selected` | `color.surface.selected` | `#dfe4fc` |
| `custom.pull-quote.text` | `color.text.primary` | `#0a0908` |
| `custom.pull-quote.text-secondary` | `color.text.secondary` | `#66666e` |
| `custom.pull-quote.accent` | `color.action.selected.background` | `#3c4eee` |
| `custom.media-frame.surface` | `color.surface.default` | `#ffffff` |
| `custom.media-frame.text` | `color.text.primary` | `#0a0908` |
| `custom.media-frame.border-strong` | `color.border.strong` | `#181d21` |
| `custom.contributor-row.text-body` | `color.text.body` | `#4a4a68` |
| `custom.contributor-row.text-secondary` | `color.text.secondary` | `#66666e` |
| `custom.contributor-row.border-strong` | `color.border.strong` | `#181d21` |
| `custom.case-card.surface` | `color.surface.default` | `#ffffff` |
| `custom.case-card.text` | `color.text.primary` | `#0a0908` |
| `custom.case-card.text-body` | `color.text.body` | `#4a4a68` |
| `custom.case-card.text-secondary` | `color.text.secondary` | `#66666e` |
| `custom.case-card.border-strong` | `color.border.strong` | `#181d21` |
| `custom.case-card.selected` | `color.surface.selected` | `#dfe4fc` |
| `custom.case-card.on-selected` | `color.text.on-selected` | `#3c4eee` |
| `custom.quote-band.canvas` | `color.background.canvas` | `#fafcfe` |
| `custom.quote-band.surface` | `color.surface.default` | `#ffffff` |
| `custom.quote-band.subtle` | `color.background.subtle` | `#f5f5f5` |
| `custom.quote-band.text` | `color.text.primary` | `#0a0908` |
| `custom.quote-band.text-secondary` | `color.text.secondary` | `#66666e` |
| `custom.quote-band.border-strong` | `color.border.strong` | `#181d21` |
| `custom.quote-band.accent` | `color.action.selected.background` | `#3c4eee` |
| `custom.chapter-section.text` | `color.text.primary` | `#0a0908` |
| `custom.chapter-section.text-body` | `color.text.body` | `#4a4a68` |
| `custom.chapter-section.text-secondary` | `color.text.secondary` | `#66666e` |
| `custom.chapter-section.border-strong` | `color.border.strong` | `#181d21` |
| `custom.chapter-section.selected` | `color.surface.selected` | `#dfe4fc` |
| `custom.case-carousel.surface` | `color.surface.default` | `#ffffff` |
| `custom.case-carousel.text-secondary` | `color.text.secondary` | `#66666e` |
| `custom.case-carousel.border-strong` | `color.border.strong` | `#181d21` |
| `custom.case-carousel.selected` | `color.surface.selected` | `#dfe4fc` |
| `custom.signup-band.canvas` | `color.background.canvas` | `#fafcfe` |
| `custom.signup-band.text` | `color.text.primary` | `#0a0908` |
| `custom.wordmark-footer.canvas` | `color.background.canvas` | `#fafcfe` |
| `custom.wordmark-footer.text` | `color.text.primary` | `#0a0908` |
| `custom.wordmark-footer.text-body` | `color.text.body` | `#4a4a68` |

### Palette only
No interface role in light mode points at these steps of `tokens.json` (the dark files have palettes of their own), and none has been checked for any use: use them for illustration, charts with direct labels and tints, never for text, icons, borders or controls.

- `color.brand`: 50, 100, 200, 300, 400, 500, 800, 900, 950
- `color.secondary`: 50, 100, 300, 400, 500, 600, 700, 800, 900, 950
- `color.neutral`: 100, 200, 300, 400, 500, 600, 700, 800, 900, 950
- `color.success`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
- `color.warning`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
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

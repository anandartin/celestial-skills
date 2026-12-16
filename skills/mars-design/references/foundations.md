# Mars — Foundations in detail

Part of the Mars design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours, the size, padding and type of the button, input, badge and card, and the colour token layers (semantic roles and component tokens). Every value here comes from the same tokens as `tokens.json`.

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
The tonal ramps behind Mars's colour roles (`color.<ramp>.50–950`; each colour sits at the step its lightness belongs to, named by `color.<ramp>.base`). Build with the semantic colour tokens — `color.background`, `color.surface`, `color.text`, `color.icon`, `color.border`, `color.action`, `color.feedback`, `color.focus`, `color.overlay`, each a reference to a step here — and reach for a ramp step only for illustrations and tints no role covers.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#fcf6f3` | `#f9ece6` | `#eed0c3` | `#e7b5a0` | `#da9171` | `#ce6b40` | `#c1440e` | `#9a3409` | `#742908` | `#551e06` | `#3b1504` |
| `secondary` | `#f9f5f7` | `#f3ebee` | `#e4d1d7` | `#d3b6be` | `#be939f` | `#aa7181` | `#985265` | `#87364c` | `#741630` | `#581124` | `#3d0c19` |
| `neutral` | `#f7f7f7` | `#efeeef` | `#dbd9da` | `#c5c0c2` | `#aaa3a6` | `#90878c` | `#756d71` | `#5c575a` | `#454143` | `#322e30` | `#221f21` |
| `success` | `#f4f8f5` | `#e9efe9` | `#cbdacc` | `#aac3ab` | `#83a784` | `#5c8c5d` | `#3a733b` | `#2e5c2f` | `#234524` | `#19321a` | `#112312` |
| `warning` | `#f9f7f3` | `#f4eee6` | `#e5d7c6` | `#d4bea2` | `#c0a076` | `#ac824b` | `#9a6823` | `#8a4f00` | `#673b00` | `#4a2b00` | `#321c00` |
| `error` | `#fbf6f6` | `#f8ebec` | `#edd0d3` | `#e2b2b7` | `#d48f95` | `#c66971` | `#b8444e` | `#a81b28` | `#80151e` | `#5e0f16` | `#420b10` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#eeeae9` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e6e1e1` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#f3ded6` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#ae3d0d` | Text and icons on the selected fill |
| `state.focus` | `#c1440e` | The focus ring |
| `state.focus-soft` | `#eed0c3` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

## Component sizes
The size, corner, padding and type of each base component: `button.*`, `input.*`, `badge.*` and `card.*` in `tokens.json`, and `--button-padding`, `--button-font`, `--input-radius`, `--card-padding` … in the starter `tokens.css`. Use these, never a typed size.

| Component | Height | Side padding | Corner | Border | Type |
|---|---|---|---|---|---|
| Button | 40px | 16px | 4px | 1px | 16px / 500 |
| Input | 40px | 12px | 4px | 1px | 16px / 400 |
| Badge | 24px | 10px | full | — | 12px / 500 |
| Card | — | 24px | 12px | 1px | body 16px / 1.5 |

## Colour tokens
Mars's colours come in three layers in `tokens.json` (W3C design-tokens format). Each layer points only at the one below it:

1. **Palette** — the only raw values: tonal ramps (`color.brand.50–950`, `color.neutral.*`, `color.success.*` …, with between steps such as `color.brand.650` where a role needs an exact colour), `color.white`, `color.black` and named colours.
2. **Semantic roles** — what a colour is for. Each is a `{reference}` to a palette step.
3. **Component tokens** — where it is used. Each is a `{reference}` to a semantic role.

Use component tokens inside components, semantic roles in layouts and anything without a component token, and a palette step only for illustration, tints no role covers and the logo. Dark mode and sub-brands change which steps the roles point at; component tokens stay the same. Tools that can't follow references read `assets/tokens.resolved.json`. In Tailwind each token is a variable (`--color-action-primary-background`, `--color-button-primary-background`), so `bg-button-primary-background` works in every mode.

### Semantic roles
| Token | Points at | Value | Use it for |
|---|---|---|---|
| `color.background.canvas` | `color.neutral.25` | `#fbf7f6` | The page behind everything |
| `color.background.subtle` | `color.neutral.150` | `#f0e7e7` | Bands, wells and alternate sections |
| `color.background.inverse` | `color.neutral.975` | `#241721` | Inverse sections, tooltips and snackbars |
| `color.surface.default` | `color.neutral.75` | `#f6efee` | Cards, panels, menus and fields |
| `color.surface.raised` | `color.neutral.75` | `#f6efee` | Navigation and raised areas |
| `color.surface.selected` | `color.brand.150` | `#f3ded6` | The selected row, tab, chip or tile |
| `color.surface.hover` | `color.neutral.125` | `#eeeae9` | Behind a hovered row, menu item or ghost button |
| `color.surface.pressed` | `color.neutral.175` | `#e6e1e1` | Behind a pressed row, menu item or ghost button |
| `color.text.primary` | `color.neutral.975` | `#241721` | Headings and primary text |
| `color.text.body` | `color.neutral.925` | `#451804` | Running text |
| `color.text.secondary` | `color.neutral.650` | `#735650` | Captions, hints and help text |
| `color.text.disabled` | `color.neutral.350` | `#beafab` | Disabled text: secondary text at 45% over the canvas. Exempt from contrast; components still draw disabled with opacity |
| `color.text.inverse` | `color.neutral.25` | `#fbf7f6` | Text on the inverse background |
| `color.text.link` | `color.brand.850` | `#741630` | Text links |
| `color.text.link-visited` | `color.brand.850` | `#741630` | Visited links |
| `color.text.on-selected` | `color.brand.650` | `#ae3d0d` | Text and icons on the selected surface |
| `color.icon.primary` | `color.neutral.975` | `#241721` | Icons beside primary text and on their own |
| `color.icon.secondary` | `color.neutral.650` | `#735650` | Icons beside secondary text |
| `color.icon.disabled` | `color.neutral.350` | `#beafab` | Disabled icons. Exempt from contrast |
| `color.border.subtle` | `color.neutral.250` | `#dccac7` | Dividers between rows and sections |
| `color.border.default` | `color.neutral.250` | `#dccac7` | The edge of cards and panels |
| `color.border.strong` | `color.neutral.550` | `#a07e76` | Inputs, checkboxes and radios: 3:1 against the page |
| `color.border.hover` | `color.neutral.925` | `#451804` | A field border under the pointer |
| `color.border.selected` | `color.brand.600` | `#c1440e` | The selected item, tab or tile |
| `color.border.error` | `color.error.700` | `#a81b28` | A field with an error, always with a message |
| `color.action.primary.background.default` | `color.brand.600` | `#c1440e` | The primary button |
| `color.action.primary.background.hover` | `color.brand.700` | `#9a3409` | The primary button, hovered |
| `color.action.primary.background.pressed` | `color.brand.750` | `#882e08` | The primary button, pressed |
| `color.action.primary.text` | `color.white` | `#ffffff` | The label on the primary button |
| `color.action.secondary.background.default` | `color.secondary.800` | `#741630` | The secondary button |
| `color.action.secondary.background.hover` | `color.secondary.850` | `#641329` | The secondary button, hovered |
| `color.action.secondary.background.pressed` | `color.secondary.900` | `#581124` | The secondary button, pressed |
| `color.action.secondary.text` | `color.white` | `#ffffff` | The label on the secondary button |
| `color.action.secondary.border` | `color.secondary.800` | `#741630` | The secondary button's edge (its own fill) |
| `color.action.destructive.background.default` | `color.error.700` | `#a81b28` | A button that deletes or cannot be undone |
| `color.action.destructive.background.hover` | `color.error.750` | `#901722` | The destructive button, hovered |
| `color.action.destructive.background.pressed` | `color.error.800` | `#80151e` | The destructive button, pressed |
| `color.action.destructive.text` | `color.white` | `#ffffff` | The label on the destructive button |
| `color.action.outline.border` | `color.neutral.625` | `#c1440e` | The outline button's border |
| `color.action.outline.text` | `color.neutral.638` | `#a43a0c` | The outline button's label |
| `color.action.outline.background.hover` | `color.neutral.163` | `#f5e5df` | The outline button, hovered |
| `color.action.outline.background.pressed` | `color.neutral.188` | `#f1d7cc` | The outline button, pressed |
| `color.action.ghost.background.hover` | `color.neutral.125` | `#eeeae9` | A ghost button or icon button, hovered |
| `color.action.ghost.background.pressed` | `color.neutral.175` | `#e6e1e1` | A ghost button or icon button, pressed |
| `color.action.selected.background` | `color.brand.600` | `#c1440e` | A checked checkbox, radio, switch or other selected control |
| `color.action.selected.text` | `color.white` | `#ffffff` | The tick, dot or label on a selected control |
| `color.feedback.success.default` | `color.success.600` | `#3a733b` | The success colour: icons, borders and short text |
| `color.feedback.success.subtle` | `color.success.150` | `#dee3da` | A tinted success background (alerts, badges) |
| `color.feedback.success.text` | `color.success.650` | `#376d38` | Success text on the page or on the success tint |
| `color.feedback.warning.default` | `color.warning.700` | `#8a4f00` | The warning colour: icons, borders and short text |
| `color.feedback.warning.subtle` | `color.warning.150` | `#eaded1` | A tinted warning background (alerts, badges) |
| `color.feedback.warning.text` | `color.warning.700` | `#8a4f00` | Warning text on the page or on the warning tint |
| `color.feedback.error.default` | `color.error.700` | `#a81b28` | The error colour: icons, borders and short text |
| `color.feedback.error.subtle` | `color.error.150` | `#efd6d7` | A tinted error background (alerts, badges) |
| `color.feedback.error.text` | `color.error.700` | `#a81b28` | Error text on the page or on the error tint |
| `color.feedback.info.default` | `color.info.600` | `#2f62d0` | The info colour: icons, borders and short text |
| `color.feedback.info.subtle` | `color.info.150` | `#dce1f0` | A tinted info background (alerts, badges) |
| `color.feedback.info.text` | `color.info.650` | `#2d5dc6` | Info text on the page or on the info tint |
| `color.focus.ring` | `color.brand.600` | `#c1440e` | The focus ring on every interactive element |
| `color.focus.halo` | `color.brand.200` | `#eed0c3` | A soft halo around focused fields |
| `color.overlay.scrim` | `color.alpha.scrim` | `rgba(36,23,33,0.48)` | Behind dialogs and drawers |
| `color.chart.1` | `color.brand.600` | `#c1440e` | Data series 1, in order |
| `color.chart.2` | `color.brand.850` | `#741630` | Data series 2, in order |
| `color.chart.3` | `color.brand.725` | `#8a3415` | Data series 3, in order |
| `color.chart.4` | `color.neutral.925` | `#451804` | Data series 4, in order |
| `color.chart.5` | `color.neutral.650` | `#735650` | Data series 5, in order |
| `color.chart.6` | `color.neutral.525` | `#9d827e` | Data series 6, in order |

### Component tokens
| Token | Points at | Value |
|---|---|---|
| `button.primary.background.default` | `color.action.primary.background.default` | `#c1440e` |
| `button.primary.background.hover` | `color.action.primary.background.hover` | `#9a3409` |
| `button.primary.background.pressed` | `color.action.primary.background.pressed` | `#882e08` |
| `button.primary.text` | `color.action.primary.text` | `#ffffff` |
| `button.secondary.background.default` | `color.action.secondary.background.default` | `#741630` |
| `button.secondary.background.hover` | `color.action.secondary.background.hover` | `#641329` |
| `button.secondary.background.pressed` | `color.action.secondary.background.pressed` | `#581124` |
| `button.secondary.text` | `color.action.secondary.text` | `#ffffff` |
| `button.secondary.border` | `color.action.secondary.border` | `#741630` |
| `button.destructive.background.default` | `color.action.destructive.background.default` | `#a81b28` |
| `button.destructive.background.hover` | `color.action.destructive.background.hover` | `#901722` |
| `button.destructive.background.pressed` | `color.action.destructive.background.pressed` | `#80151e` |
| `button.destructive.text` | `color.action.destructive.text` | `#ffffff` |
| `button.outline.border` | `color.action.outline.border` | `#c1440e` |
| `button.outline.text` | `color.action.outline.text` | `#a43a0c` |
| `button.outline.background.hover` | `color.action.outline.background.hover` | `#f5e5df` |
| `button.outline.background.pressed` | `color.action.outline.background.pressed` | `#f1d7cc` |
| `button.ghost.text` | `color.text.primary` | `#241721` |
| `button.ghost.background.hover` | `color.action.ghost.background.hover` | `#eeeae9` |
| `button.ghost.background.pressed` | `color.action.ghost.background.pressed` | `#e6e1e1` |
| `input.background.default` | `color.surface.default` | `#f6efee` |
| `input.background.disabled` | `color.background.subtle` | `#f0e7e7` |
| `input.text` | `color.text.primary` | `#241721` |
| `input.placeholder` | `color.text.secondary` | `#735650` |
| `input.border.default` | `color.border.strong` | `#a07e76` |
| `input.border.hover` | `color.border.hover` | `#451804` |
| `input.border.focus` | `color.focus.ring` | `#c1440e` |
| `input.border.error` | `color.border.error` | `#a81b28` |
| `checkbox.background.checked` | `color.action.selected.background` | `#c1440e` |
| `checkbox.border` | `color.border.strong` | `#a07e76` |
| `checkbox.mark` | `color.action.selected.text` | `#ffffff` |
| `radio.border.default` | `color.border.strong` | `#a07e76` |
| `radio.border.checked` | `color.action.selected.background` | `#c1440e` |
| `radio.dot` | `color.action.selected.background` | `#c1440e` |
| `switch.track.off` | `color.border.default` | `#dccac7` |
| `switch.track.on` | `color.action.selected.background` | `#c1440e` |
| `switch.thumb` | `color.surface.default` | `#f6efee` |
| `card.background` | `color.surface.default` | `#f6efee` |
| `card.border` | `color.border.default` | `#dccac7` |
| `badge.neutral.background` | `color.background.subtle` | `#f0e7e7` |
| `badge.neutral.text` | `color.text.body` | `#451804` |
| `badge.brand.background` | `color.surface.selected` | `#f3ded6` |
| `badge.brand.text` | `color.text.on-selected` | `#ae3d0d` |
| `badge.success.background` | `color.feedback.success.subtle` | `#dee3da` |
| `badge.success.text` | `color.feedback.success.text` | `#376d38` |
| `badge.warning.background` | `color.feedback.warning.subtle` | `#eaded1` |
| `badge.warning.text` | `color.feedback.warning.text` | `#8a4f00` |
| `badge.error.background` | `color.feedback.error.subtle` | `#efd6d7` |
| `badge.error.text` | `color.feedback.error.text` | `#a81b28` |
| `badge.info.background` | `color.feedback.info.subtle` | `#dce1f0` |
| `badge.info.text` | `color.feedback.info.text` | `#2d5dc6` |
| `link.text.default` | `color.text.link` | `#741630` |
| `link.text.visited` | `color.text.link-visited` | `#741630` |
| `nav.item.text` | `color.text.body` | `#451804` |
| `nav.item.hover.background` | `color.surface.hover` | `#eeeae9` |
| `nav.item.selected.background` | `color.background.subtle` | `#f0e7e7` |
| `nav.item.selected.text` | `color.text.primary` | `#241721` |
| `alert.success.background` | `color.feedback.success.subtle` | `#dee3da` |
| `alert.success.border` | `color.feedback.success.default` | `#3a733b` |
| `alert.success.text` | `color.text.primary` | `#241721` |
| `alert.warning.background` | `color.feedback.warning.subtle` | `#eaded1` |
| `alert.warning.border` | `color.feedback.warning.default` | `#8a4f00` |
| `alert.warning.text` | `color.text.primary` | `#241721` |
| `alert.error.background` | `color.feedback.error.subtle` | `#efd6d7` |
| `alert.error.border` | `color.feedback.error.default` | `#a81b28` |
| `alert.error.text` | `color.text.primary` | `#241721` |
| `alert.info.background` | `color.feedback.info.subtle` | `#dce1f0` |
| `alert.info.border` | `color.feedback.info.default` | `#2f62d0` |
| `alert.info.text` | `color.text.primary` | `#241721` |
| `toast.background` | `color.background.inverse` | `#241721` |
| `toast.text` | `color.text.inverse` | `#fbf7f6` |
| `focus.ring` | `color.focus.ring` | `#c1440e` |

### Palette only
No interface role in light mode points at these steps of `tokens.json` (the dark files have palettes of their own), and none has been checked for any use: use them for illustration, charts with direct labels and tints, never for text, icons, borders or controls.

- `color.brand`: 50, 100, 300, 400, 500, 800, 900, 950
- `color.secondary`: 50, 100, 200, 300, 400, 500, 600, 700, 950
- `color.neutral`: 50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950
- `color.success`: 50, 100, 200, 300, 400, 500, 700, 800, 900, 950
- `color.warning`: 50, 100, 200, 300, 400, 500, 600, 800, 900, 950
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

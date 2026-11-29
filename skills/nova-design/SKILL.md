---
name: nova-design
core: "1.6"
dials: { density: default, shape: soft, depth: flat, contrast: standard }
accent-scope: primary actions, links and selected states
icons: lucide
overrides:
  - { token: radius-control, value: 7px, reason: "Nova buttons use a 7px corner — between the 6px and 8px core steps — and inputs use 8px; keep both" }
  - { token: letter-spacing-body, value: "0.02em–0.07em", reason: "Nova body and small text are tracked open (+1–2px), headings tracked tight (−2px)" }
description: "Design-system skill for Nova, the HAI Automation Platform: Poppins everywhere (headings 500 with −2px tracking, body 400 tracked open), a near-white #FAFCFE canvas with white cards, Nova Primary Blue #3C4EEE for primary actions and links, Secondary Sky Blue #7EE3FF for secondary actions, #0A0908 ink, #E6E6E9 hairlines, 7px buttons, 8px inputs and cards, Lucide-style line icons, and a white asterisk-star wordmark on black. Use for any Nova-branded product UI, marketing page, doc, deck or graphic. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
---

# Nova — Design System Skill

Nova is the visual language of the HAI Automation Platform: a calm, technical product where people set up and supervise automations and AI agents. The look is clean and confident — a near-white canvas, white cards, black type set in Poppins, and one saturated blue that marks every primary action. A bright sky blue is the secondary colour, used for secondary buttons, chips and highlights, never for body text.

Everything in this skill is read from the Nova Figma design system (Logo, Color Scheme, Typography and Components frames). Where a value was not in the file it is marked as derived.

---

## Where these values come from
- **No reference link recorded:** the values come from this skill's own brief or design source (see the introduction), not from a linked website.
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v1.6:** spacing, grid, motion and the accessibility minimums.
- **Off the core ladders:** 3 values (listed under `overrides` in the frontmatter, each with its reason).

## Brand Personality

| Trait | Expression |
|---|---|
| **Precise** | Poppins Medium headings tracked −2px, tight 1.1 line height, a strict type ladder from 64px to 10px. |
| **Calm** | Near-white `#FAFCFE` canvas, white cards, generous whitespace, grey hairlines instead of shadows. |
| **Energetic** | One electric blue `#3C4EEE` for primary actions, a sky blue `#7EE3FF` for secondary actions and highlights. |
| **Clear** | One primary action per view, arrow-right on forward actions, labels above every field, helper text below. |
| **Technical, not cold** | Open-tracked body copy, soft 7–8px corners, friendly pastel chip colours for categories and status. |

Tone of voice: plain and direct product language — "Create automation", "Connect a source", "Run now". Sentence case for headings, buttons and labels; Pre Title labels (12px, 600, +3px tracking) may be uppercase. No exclamation marks; say what happens next. Write original copy in this voice.

**Logo** — the Nova wordmark: an eight-point asterisk star followed by **NOVA** in a heavy geometric sans, set in a single colour. Primary lockup is white on Nova Primary Black `#0A0908`; it also sits black on white and black on Secondary Sky Blue `#7EE3FF`. Keep clear space equal to the height of the star on all sides; never recolour the star separately from the wordmark, never add effects, never stretch.

Sample copy: headline "Automate the work, keep the judgement." · body "Nova runs your routine operations with AI agents and hands every decision that matters back to you." · CTA "Create automation" · stat "3.4× faster resolution".

---

## Color Tokens

```css
:root {
  /* Surfaces */
  --nova-light:               #FAFCFE;  /* page background */
  --nova-white:               #FFFFFF;  /* cards, inputs, panels */
  --nova-light-grey:          #F5F5F5;  /* section band, disabled fill */
  --nova-extra-light-grey:    #F8F8F8;  /* table stripe, hover */
  --nova-medium-light-grey:   #E6E6E9;  /* hairlines, tag border */
  --nova-dark-grey:           #181D21;  /* dark surfaces, input border, form labels */

  /* Ink */
  --nova-primary-black:       #0A0908;  /* body text, headings */
  --nova-medium-dark-grey:    #66666E;  /* secondary text */
  --nova-medium-grey:         #6B6B71;  /* placeholder and helper text (large text only) */
  --nova-text-body:           #4A4A68;  /* long-form body copy */

  /* Brand */
  --nova-primary-blue:        #3C4EEE;  /* primary buttons, links, selected states */
  --nova-primary-blue-200:    #303CBD;  /* hover */
  --nova-primary-blue-400:    #232C8C;  /* pressed; label on sky-blue and outline buttons */
  --nova-sky-blue:            #7EE3FF;  /* secondary button fill, highlights */
  --nova-sky-blue-200:        #5AC8FA;
  --nova-sky-blue-400:        #479FC8;
  --nova-light-green:         #8FFFB1;  /* positive highlight */
  --nova-light-green-200:     #6FE392;
  --nova-light-green-400:     #49B46B;

  /* Chips */
  --nova-chip-blue:   #D9E8FF;  --nova-chip-cyan:   #C5EEF9;  --nova-chip-pink:  #FAD8F3;
  --nova-chip-orange: #F8E3CA;  --nova-chip-teal:   #9EF0F0;  --nova-chip-purple:#E8DAFF;
  --nova-chip-cool:   #DDE1E6;

  /* Status */
  --nova-success:             #06824C;
  --nova-error:               #CC3C1D;
  --nova-amber:               #A66100;
}
```

Rules: body text is `--nova-primary-black` on white or `--nova-light`. Blue is the only colour for primary actions and links. Sky blue carries a `--nova-primary-blue-400` label, never white. `#6B6B71` (5.3:1 on white) is the placeholder and helper grey — readable at every size, always with a visible label.

---

## Typography

Poppins is the system face; Work Sans appears for a few bold body and subtitle styles.

```css
:root {
  --nova-font: "Poppins", system-ui, sans-serif;
  --nova-font-alt: "Work Sans", system-ui, sans-serif;
}
body { font: 400 16px/22px var(--nova-font); letter-spacing: 0.02em; color: #0A0908; background: #FAFCFE; }
```

| Style (Figma) | Size / line | Weight | Tracking |
|---|---|---|---|
| Heading 1 | 64 / 68 | 500 | −2% |
| Heading 2 | 48 / 52 | 500 | −2% |
| Heading 3 | 40 / 44 | 500 | −2% |
| Heading 4 | 32 / 36 | 500 | −2% |
| Heading 5 | 24 / 30 | 500 | −2% |
| Heading 6 | 20 / 24 | 500 | −2% |
| Subtitle | 24 / 30 (Work Sans) | 500 | 0 |
| Body Large | 18 / 24 | 400 | +2% |
| Body Medium | 16 / 22 | 400 | +2% |
| Body Medium Bold | 16 / 22 | 600 | 0 |
| Body Small | 14 / 18 | 400 | +1px |
| Body Smaller / Tiny | 12 / 16 · 10 / 14 | 400 | +1px |
| Pre Title | 12 / 18 | 600 | +3px, uppercase |
| Button Caps | 16 / 20 | 600 | +4px, uppercase |
| Link Large / Medium / Small | 16 / 20 · 14 / 18 · 12 / 16 | 600 | 0, underlined variants |

---

## Shape and density

- Corners: **7px** buttons and icon buttons, **8px** inputs, text areas and cards, **6px** tags.
- Borders: 1px. `#E6E6E9` for hairlines and tags; `#181D21` for input fields; `#3C4EEE` for outline buttons.
- Depth: Flat. Inputs carry a soft inner shadow (`inset 0 2px 2px -1px rgba(74,74,104,.1)`); small menus may use `0 1px 3px rgba(10,13,18,.1)`. Cards sit on the page without shadow.
- Density: Default. Controls 52 / 44 / 32px (large / medium / small); inputs 48px.

Everything else follows Celestial core v1.6.

---

## Components

### Button
Primary: `#3C4EEE` fill, white Poppins SemiBold 14px label (16px on large), **7px** radius, 44px high (52 large, 32 small), 24px left / 18px right padding, trailing 18px arrow-right on forward actions. Hover `#303CBD`, pressed `#232C8C`, focus 2px `#3C4EEE` ring offset 2px, disabled 40% opacity.
Secondary: `#7EE3FF` sky-blue fill, `#232C8C` label, same sizes.
Outline: white fill, 1px `#3C4EEE` border, `#232C8C` label.
Ghost / text: no fill, `#232C8C` label.
Icon buttons: square 52 / 44 / 32px in the same four styles, 7px radius, plus or arrow glyph.

### Input, textarea and select
White fill, 1px `#181D21` border, **8px** radius, 48px high, 16px horizontal padding, inner shadow `Field/Inset`. Label above in Body Medium Bold (16/22, 600, `#181D21`); placeholder Body Medium `#6B6B71`; helper text Body Small `#6B6B71`. Optional 24px leading and trailing icons. Error: `#CC3C1D` border and helper text; success: `#06824C`. Dark mode: `#181D21` field with white text.

### Toggle, checkbox, radio
Three sizes (32 / 24 / 16px). Selected states fill `#3C4EEE` with white tick or knob; unselected use a `#E6E6E9` track or 1px `#181D21` outline. Group label above, helper text beside each control.

### Tag
6px radius, 1px `#E6E6E9` border on white (Grey), or filled chip colours (Blue, Cyan, Pink, Orange, Teal, Purple, Cool) with `#0A0908` text; solid variants in `#3C4EEE`, `#7EE3FF` and `#181D21`. Sizes 40 / 32 / 24 / 18px; Body Small 14px with +1px tracking; optional leading plus and trailing close icons.

### Card
White, 8px radius, 16–24px padding, no border on the `#F5F5F5` band (1px `#E6E6E9` on white pages). Anatomy: 24px line icon or image, Heading 6 title, Body Small description, an outline button, an icon button and a link with arrow.

### Links
Poppins SemiBold, `#3C4EEE` (or `#7EE3FF` on dark), underlined in the "Underline" variants, trailing arrow-right.

---

## Layout

Product-led: a near-white canvas, white cards on a `#F5F5F5` band for grouped content, a 12-column grid with 24px gutters, and generous 48–64px section spacing. Marketing pages open with a black hero carrying the white wordmark and a single Heading 1, then light sections with cards. Keep one primary blue action per view.

---

## Signature patterns

- **Automation card** — 24px line icon, Heading 6 title, two-line description, outline "Button label →", icon button and link: the standard way to present an automation or capability.
- **Black hero with star** — `#0A0908` panel, white wordmark, thin grey rules radiating from the asterisk star, Heading 1 in white.
- **Chip categories** — pastel chip colours tag automations by type (blue, cyan, pink, orange, teal, purple, cool grey).
- **Labelled form field** — Body Medium Bold label, 48px field with inner shadow, helper text below; error and success swap only the border and helper colour.

---

## Do / Don't

- Do use `#3C4EEE` for one primary action per view. Don't put white text on sky blue.
- Do track headings −2px and body +1–2px. Don't set body copy in Work Sans except the bold and subtitle styles.
- Do keep 7px corners on buttons and 8px on fields and cards. Don't use pills except for toggles.
- Do use labels above fields. Don't use a grey lighter than `#6B6B71` for anything that must be read.
- Do keep the wordmark one colour. Don't separate or recolour the star.

---

## Quick-start CSS

```css
@import url("https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&family=Work+Sans:wght@500;600&display=swap");
.nova-btn { display:inline-flex; align-items:center; gap:8px; height:44px; padding:0 18px 0 24px; border:1px solid transparent; border-radius:7px;
  background:#3C4EEE; color:#fff; font:600 14px/18px "Poppins", sans-serif; cursor:pointer; }
.nova-btn:hover { background:#303CBD; } .nova-btn:active { background:#232C8C; }
.nova-btn:focus-visible { outline:2px solid #3C4EEE; outline-offset:2px; }
.nova-btn--secondary { background:#7EE3FF; color:#232C8C; }
.nova-btn--outline { background:#fff; border-color:#3C4EEE; color:#232C8C; }
.nova-input { height:48px; padding:0 16px; border:1px solid #181D21; border-radius:8px; background:#fff;
  box-shadow:inset 0 2px 2px -1px rgba(74,74,104,.1); font:400 16px/22px "Poppins", sans-serif; letter-spacing:.02em; }
.nova-tag { display:inline-flex; align-items:center; height:32px; padding:0 13px; border:1px solid #E6E6E9; border-radius:6px; background:#fff;
  font:400 14px/18px "Poppins", sans-serif; letter-spacing:1px; color:#0A0908; }
.nova-card { background:#fff; border-radius:8px; padding:20px; }
```

## Icons — Lucide
Use the Lucide set (Lucide contributors, ISC — free for commercial use, no attribution required; 24-unit grid, 2px round-capped stroke; the shadcn/ui default set): https://lucide.dev/. Draw icons in `currentColor` so they take the text or action colour, at 16px in dense controls, 20px in buttons and fields and 24px on their own. An icon that does something has a text label or an accessible name; a decorative icon is hidden from screen readers. Keep to this one set; never mix sets in the same view.

## Brand colours
Two brand colours balance every Nova output. **Primary** `#3c4eee` — the primary action, outline buttons (border `#3c4eee`, label `#394ae2`), the logo and the key figure. **Secondary** `#7ee3ff` — the secondary button (`#7ee3ff` fill, `#111111` label), secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#3f7280` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#3c4eee` → hover `#303cbd` → active `#2a35a6`; secondary `#7ee3ff` → `#6cc3db` → `#60adc2`; outline fill → `#e7ebfc` → `#d8ddfb`; ghost → `#ecedef` → `#e2e4e5`. Focus-visible is a 2px `#3c4eee` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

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
The tonal ramps behind Nova's colour roles (`color.<ramp>.50–950`; 500 is the brand's own value). Build with the roles above — `surface`, `ink`, `action`, `status` — and reach for a ramp step only for charts, illustrations and tints the roles don't cover.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#eff1fe` | `#e0e3fc` | `#c1c6fa` | `#9aa3f6` | `#6b78f2` | `#3c4eee` | `#3443cd` | `#2a37a7` | `#202a81` | `#171e5a` | `#0e1339` |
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
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

## Dark mode
Nova's dark palette was designed for this skill and checked against the same contrast rules as the light one. The roles are the same in both modes; only these values change (`modes.dark` in `tokens.json`, the whole file as `assets/tokens.dark.json`, and the `.dark` block in the Tailwind theme). Type, spacing, radius and motion are shared.

| Role | Light | Dark |
|---|---|---|
| Page | `#fafcfe` | `#0d0f14` |
| Card surface | `#ffffff` | `#161920` |
| Section band | `#f5f5f5` | `#1e222b` |
| Ink | `#0a0908` | `#f2f4f8` |
| Body text | `#4a4a68` | `#d5d8e2` |
| Muted text | `#6a6b6a` | `#a2a6b4` |
| Border | `#e6e6e9` | `#2a2e3a` |
| Field border | `#181d21` | `#6c7182` |
| Brand | `#3c4eee` | `#8793ff` |
| Primary button | `#3c4eee` | `#4f60f5` |
| Button label | `#ffffff` | `#ffffff` |
| Secondary | `#7ee3ff` | `#7ee3ff` |
| Focus | `#3c4eee` | `#8793ff` |
| Success | `#06824c` | `#45c98b` |
| Warning | `#a66100` | `#e8a94a` |
| Error | `#cc3c1d` | `#f27a5e` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
No imagery rules came with the references, so these Celestial defaults apply until the brand's own are added:
- **Photography:** real people and products in natural light, one clear subject, no stock clichés; crop to the card corner (8px).
- **Illustration:** flat shapes in the palette — the primary `#3c4eee`, the secondary `#7ee3ff` and the neutrals — with no gradients unless the brand uses them.
- **Icons:** Lucide icons at 16–24px in `currentColor`, never as the only label for an action.
- **Text on images:** only over a scrim or a calm area, and still at 4.5:1.

## Agent prompt guide
How an AI agent should build anything with Nova:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them.
2. **Actions.** One primary action per view: `#3c4eee` with a `#ffffff` label, 8px corners, 44px tall. Next most important: the secondary button (`#7ee3ff` fill, `#111111` label). Everything else: outline or ghost.
3. **Type.** Headings in Poppins at weight 500; body in Poppins at 16px; labels in Sentence case.
4. **Surfaces.** Page `#fafcfe`, cards `#ffffff` with 8px corners, hairlines `#e6e6e9`, field borders `#181d21`.
5. **Brand colour scope.** `#3c4eee` is for primary actions, links and selected states; success `#06824c`, warning `#a66100` and error `#cc3c1d` mean state only, always with words or an icon.
6. **States.** Hover `#303cbd`, pressed `#2a35a6`, focus a 2px `#3c4eee` ring, disabled at 45%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the Nova style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in Nova.”
- “Write a launch email in Nova's voice with one call to action.”

## Using Nova beyond the web

Nova applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for Nova" or "in Nova's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#fafcfe` | Slide and page background |
| Surface | `#ffffff` | Cards, panels, table rows |
| Band | `#f5f5f5` | Section bands, divider slides, table headers |
| Ink | `#0a0908` | Headlines and body text |
| Ink 2 | `#4a4a68` | Secondary text |
| Muted | `#6a6b6a` | Captions, footers, axis labels |
| Line | `#e6e6e9` | Rules, borders, chart gridlines |
| Accent | `#3c4eee` | One highlight per slide or page (primary actions, links and selected states) |
| On accent | `#ffffff` | Text on the accent |
| Secondary | `#7ee3ff` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#06824c / #a66100 / #cc3c1d` | Status only, never decoration |

### Type
- Headlines: **Poppins**, weight 500, tracking -.01em.
- Body: **Poppins**. Labels and code: **monospace**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every Nova output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#ffffff` on the accent, `#0a0908` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
| Output | Where the logo goes |
|---|---|
| Web and app UI | Top-left of the header on every page and screen; again in the footer; the mark as favicon and app icon |
| Presentations | Title slide, top-left (about 0.5 in tall); every slide's footer, bottom-left (about 0.25 in); the closing slide |
| Print, articles, whitepapers | Cover or masthead, top-left; running header on every page; back cover or colophon |
| Banners and ads | Every size, top-left or left of the message, at least 24 px tall digital / 40 mm on a roll-up |
| Posters and social posts | Top-left, plus the sign-off at the bottom |
| Email | Header (120–160 px wide) and footer |
| Native apps | Navigation bar on the first screen (iOS: an asset named BrandLogo; Android: res/drawable/brand_logo) |

### Presentations (PowerPoint, Keynote, Google Slides)
- 16:9, 13.333 × 7.5 in (1920 × 1080). Margins 0.6 in; a 12-column grid.
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#0a0908`, light 1 = `#fafcfe`, dark 2 = `#4a4a68`, light 2 = `#f5f5f5`, accent 1–6 = `#3c4eee`, `#2b369e`, `#929cf5`, `#4a4a68`, `#6a6b6a`, `#cbd1fa`; heading font = Poppins, body font = Poppins.
- **Title slide**: background `#fafcfe`; headline in Poppins 54–64 pt, ink; one-line subtitle in Poppins 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#f5f5f5` (or `#0a0908` with `#ffffff` text); section number in monospace.
- **Content slide**: title in Poppins 32–40 pt; body Poppins 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#ffffff`, 1 pt `#e6e6e9` border, corner radius 8px (about 0.08 in).
- **Charts**: series in the accent order above; gridlines `#e6e6e9`; labels `#6a6b6a`; no 3-D, no gradients.
- **Footer**: monospace 10 pt in `#6a6b6a`: Nova · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#fafcfe`, text `#0a0908`. H1 Poppins 28 pt, H2 20 pt, H3 15 pt; body Poppins 11 pt, line spacing 1.5.
- Table header row `#f5f5f5`, 1 pt `#e6e6e9` rules, numbers right-aligned in monospace.
- Callouts: `#ffffff` box with a 3 pt left rule in `#3c4eee`.
- Cover page: logo, title in Poppins, date and owner in monospace.

### Email, social and diagrams
- Email: 600 px column on `#fafcfe`; one primary button in `#3c4eee` with `#ffffff` text, 8px corners.
- Social: square 1080 × 1080 or 1200 × 628; headline in Poppins; accent used once; logo bottom-left.
- Diagrams: nodes `#ffffff` with `#e6e6e9` borders and 8px corners; connectors `#6a6b6a`; the one emphasised node in `#3c4eee`.


## Brand assets
### Logo (SVG)
Use this mark as-is: don't redraw, recolour (except to one solid colour on dark backgrounds), stretch or add effects. File: `assets/logo.svg`.

```svg
<svg viewBox="0 0 620.487 154" fill="none" xmlns="http://www.w3.org/2000/svg"><g>
<path d="M153.095 83.5143L1 83.5143L1 70.4857L153.095 70.4857V83.5143Z" fill="currentColor"/>
<path d="M83.5657 1L83.5657 153H70.529L70.529 1L83.5657 1Z" fill="currentColor"/>
<path d="M135.43 27.8662L27.8829 135.346L18.6646 126.134L126.212 18.6536L135.43 27.8662Z" fill="currentColor"/>
<path d="M126.212 135.346L18.6646 27.8661L27.8829 18.6535L135.43 126.134L126.212 135.346Z" fill="currentColor"/>
<path d="M293.022 27.0571V118.257H268.252L219.364 43.9943H218.061V118.257H199.158V27.0571H223.927L272.815 101.32H274.119V27.0571H293.022Z" fill="currentColor"/>
<path d="M360.858 33.5714C356.426 33.5714 352.254 34.3531 348.343 35.9166C344.519 37.48 341.173 39.8686 338.305 43.0823C335.437 46.296 333.134 50.3783 331.395 55.3291C329.744 60.1931 328.918 65.9691 328.918 72.6572C328.918 79.3451 329.744 85.1646 331.395 90.1154C333.134 94.9794 335.437 99.0183 338.305 102.232C341.173 105.446 344.519 107.834 348.343 109.398C352.254 110.961 356.426 111.743 360.858 111.743C365.291 111.743 369.419 110.961 373.243 109.398C377.154 107.834 380.544 105.446 383.412 102.232C386.28 99.0183 388.54 94.9794 390.191 90.1154C391.929 85.1646 392.798 79.3451 392.798 72.6572C392.798 65.9691 391.929 60.1931 390.191 55.3291C388.54 50.3783 386.28 46.296 383.412 43.0823C380.544 39.8686 377.154 37.48 373.243 35.9166C369.419 34.3531 365.291 33.5714 360.858 33.5714ZM360.858 24.4514C368.68 24.4514 375.764 25.4937 382.108 27.5783C388.54 29.6629 394.015 32.7463 398.534 36.8286C403.141 40.9109 406.704 45.9486 409.224 51.9417C411.745 57.9349 413.005 64.84 413.005 72.6572C413.005 80.4743 411.745 87.3794 409.224 93.3726C406.704 99.3657 403.141 104.403 398.534 108.486C394.015 112.568 388.54 115.651 382.108 117.736C375.764 119.821 368.68 120.863 360.858 120.863C353.036 120.863 345.91 119.821 339.478 117.736C333.047 115.651 327.528 112.568 322.922 108.486C318.402 104.403 314.882 99.3657 312.362 93.3726C309.928 87.3794 308.712 80.4743 308.712 72.6572C308.712 64.84 309.928 57.9349 312.362 51.9417C314.882 45.9486 318.402 40.9109 322.922 36.8286C327.528 32.7463 333.047 29.6629 339.478 27.5783C345.91 25.4937 353.036 24.4514 360.858 24.4514Z" fill="currentColor"/>
<path d="M469.078 107.183H470.382L503.104 27.0571H522.529L485.374 118.257H454.086L416.931 27.0571H436.356L469.078 107.183Z" fill="currentColor"/>
<path d="M546.646 86.3372H587.06L567.505 38.1314H566.201L546.646 86.3372ZM581.845 27.0571L619 118.257H600.227L591.623 96.1086H542.083L533.479 118.257H514.706L551.861 27.0571H581.845Z" fill="currentColor"/>
<path d="M153.095 83.5143L1 83.5143L1 70.4857L153.095 70.4857V83.5143ZM83.5657 1L83.5657 153H70.529L70.529 1L83.5657 1ZM135.43 27.8662L27.8829 135.346L18.6646 126.134L126.212 18.6536L135.43 27.8662ZM126.212 135.346L18.6646 27.8661L27.8829 18.6535L135.43 126.134L126.212 135.346ZM293.022 27.0571V118.257H268.252L219.364 43.9943H218.061V118.257H199.158V27.0571H223.927L272.815 101.32H274.119V27.0571H293.022ZM360.858 33.5714C356.426 33.5714 352.254 34.3531 348.343 35.9166C344.519 37.48 341.173 39.8686 338.305 43.0823C335.437 46.296 333.134 50.3783 331.395 55.3291C329.744 60.1931 328.918 65.9691 328.918 72.6571C328.918 79.3451 329.744 85.1646 331.395 90.1154C333.134 94.9794 335.437 99.0183 338.305 102.232C341.173 105.446 344.519 107.834 348.343 109.398C352.254 110.961 356.426 111.743 360.858 111.743C365.291 111.743 369.419 110.961 373.243 109.398C377.154 107.834 380.544 105.446 383.412 102.232C386.28 99.0183 388.54 94.9794 390.191 90.1154C391.929 85.1646 392.798 79.3451 392.798 72.6571C392.798 65.9691 391.929 60.1931 390.191 55.3291C388.54 50.3783 386.28 46.296 383.412 43.0823C380.544 39.8686 377.154 37.48 373.243 35.9166C369.419 34.3531 365.291 33.5714 360.858 33.5714ZM360.858 24.4514C368.68 24.4514 375.764 25.4937 382.108 27.5783C388.54 29.6629 394.015 32.7463 398.534 36.8286C403.141 40.9109 406.704 45.9486 409.224 51.9417C411.745 57.9349 413.005 64.84 413.005 72.6571C413.005 80.4743 411.745 87.3794 409.224 93.3726C406.704 99.3657 403.141 104.403 398.534 108.486C394.015 112.568 388.54 115.651 382.108 117.736C375.764 119.821 368.68 120.863 360.858 120.863C353.036 120.863 345.91 119.821 339.478 117.736C333.047 115.651 327.528 112.568 322.922 108.486C318.402 104.403 314.882 99.3657 312.362 93.3726C309.928 87.3794 308.712 80.4743 308.712 72.6571C308.712 64.84 309.928 57.9349 312.362 51.9417C314.882 45.9486 318.402 40.9109 322.922 36.8286C327.528 32.7463 333.047 29.6629 339.478 27.5783C345.91 25.4937 353.036 24.4514 360.858 24.4514ZM469.078 107.183H470.382L503.104 27.0571H522.528L485.374 118.257H454.086L416.931 27.0571H436.356L469.078 107.183ZM546.646 86.3372H587.06L567.505 38.1314H566.201L546.646 86.3372ZM581.845 27.0571L619 118.257H600.227L591.623 96.1086H542.084L533.479 118.257H514.706L551.861 27.0571H581.845Z" stroke-width="2" stroke="currentColor"/>
</g></svg>
```

### Fonts
| Family | Used for | Weights | Source and licence |
|---|---|---|---|
| Poppins | Display, Body | 400, 500, 600 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Poppins |
| monospace | Mono | 400 | The system font stack; nothing to install. |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make Nova work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.


## Components (core v1.6)
Every component's anatomy and states are core: Nova only supplies the token values. Control sizes for Nova: SM 36px · MD 44px · LG 52px · XL 60px; anything under 44px keeps a 44px hit area on touch. Borders are drawn inside. Disabled is 0.45 opacity with `aria-disabled`.

| Group | Component | Anatomy | Sizes | States | Keyboard and accessibility |
|---|---|---|---|---|---|
| Actions | Button | container · label · leading or trailing icon · loading indicator | SM · MD · LG · XL; hug or fill width | default · hover · active · focus-visible · disabled · loading · selected (toggle buttons) | A native button; Enter and Space; `aria-busy` while loading, `aria-pressed` for toggles (A11Y-K1, A11Y-P1) |
| Actions | Icon button | container · one icon | SM · MD · LG | as button | An accessible name from `aria-label`; 44px hit area on touch (A11Y-T1) |
| Actions | Button group | container · segments | one height for all segments | default · hover · selected · focus-visible · disabled | Arrow keys move between segments; one selected (A11Y-K1) |
| Actions | Dropdown menu | trigger · menu · items · dividers | SM · MD · LG | closed · open · item hover · item focus · item disabled | Escape closes and returns focus; arrow keys move; type-ahead (A11Y-K1, A11Y-O1) |
| Forms | Input | label · field · leading icon · trailing action · helper or error text | SM · MD · LG | default · hover · focus-visible · disabled · read-only · error · success | A visible label tied to the field; errors in text and announced; typed value kept (A11Y-N2, A11Y-E1, A11Y-S1) |
| Forms | Textarea | label · field · counter · helper or error text | SM · MD · LG (rows grow) | as input | Counter changes announced politely (A11Y-S1) |
| Forms | Select | label · trigger · value · chevron · option list | SM · MD · LG | as input, plus open | Native select first; a custom one follows the listbox pattern (A11Y-P1) |
| Forms | Search | search icon · field · clear button · result count | SM · MD · LG | empty · typing · results · no results · focus-visible | A search landmark or labelled field; Escape clears; the result count is announced (A11Y-S1, A11Y-K1) |
| Forms | Multiselect | label · field with removable tags · option list with checkboxes · count | SM · MD · LG | closed · open · option selected · focus-visible · disabled · error | Each tag's remove button names the option; the count is in text (A11Y-N2, A11Y-P1) |
| Forms | Date picker | label · input with calendar button · calendar panel (month nav, weekday row, day grid) · helper text | SM · MD · LG | default · focus-visible · open · day hover · today · selected · range · disabled day · error | Dates can always be typed; the grid moves with arrow keys, Page Up/Down for months; the format is shown (A11Y-K1, A11Y-G1, A11Y-N2) |
| Forms | File upload | drop zone · browse button · constraints text · file list with progress | SM · MD · LG | default · drag over · uploading · success · error | A real file button beside the drop zone; progress and errors announced (A11Y-G1, A11Y-S1) |
| Forms | Range | label · track · fill · thumb · value | one size | default · hover · focus-visible · active · disabled | Arrow keys step; the value is shown in text (A11Y-K1) |
| Selection | Checkbox | box · tick (checked) or dash (indeterminate) in the label colour on the fill · label · helper text | 16 · 20 · 24px | unchecked · checked · indeterminate · hover · focus-visible · disabled · error | The label is clickable; a group has a legend (A11Y-P1) |
| Selection | Radio | ring · inner dot in the brand colour when selected · label · helper text | 16 · 20 · 24px | unselected · selected · hover · focus-visible · disabled · error | Arrow keys move within the group; one selected (A11Y-K1) |
| Selection | Switch | track · thumb · label | 16 · 20 · 24px | off · on · hover · focus-visible · disabled | Takes effect at once; `role="switch"` with `aria-checked` (A11Y-U1) |
| Selection | Tags | label · optional remove button | SM · MD | default · selected (filter) · hover · focus-visible · disabled | A remove button says what it removes; colour is never the only sign of a selected tag (A11Y-C2, A11Y-N2) |
| Selection | Rating | stars (or other marks) · value · count | 12 · 16 · 20 · 24px marks | display · hover preview · selected · focus-visible · disabled · read-only | The value is in text ("4.5 out of 5, 128 reviews"); input ratings are radio groups (A11Y-C2, A11Y-I1) |
| Feedback | Alert | container · icon · title · text · action · close | one size | info · success · warning · error | Status in text and icon, not colour alone; important alerts announced (A11Y-C2, A11Y-S1) |
| Feedback | Badge | container · label · optional dot or icon | SM · MD · LG | neutral · brand · secondary · success · warning · error | Text always says the status (A11Y-C2) |
| Feedback | Progress and loading | bar · spinner · skeleton · toast | one size each | determinate · indeterminate · complete | `role="progressbar"` with a name; loading regions marked busy (A11Y-S1, A11Y-M1) |
| Feedback | Inline loading | spinner or icon · status text · retry | one size | loading · done · failed | The status text is announced; nothing moves out from under the pointer (A11Y-S1, A11Y-U1) |
| Feedback | Toast notification | icon · message · action (Undo, Retry) · close | one size | info · success · error · leaving | Announced politely; a toast with an action stays until dismissed or long enough to use it (A11Y-S1, A11Y-W1) |
| Feedback | Popover | trigger · panel with title, text and links · pointer | one size | closed · open | Opens on click or Enter, traps nothing, closes on Escape and returns focus (A11Y-O1, A11Y-K1) |
| Feedback | Tooltip | trigger · bubble | one size | hidden · shown | Shown on hover and focus, dismissable with Escape, never the only place information lives (A11Y-O1) |
| Navigation | Header and navigation menu | bar · logo · destinations · search · account | SM · MD · LG bar heights | default · hover · current · focus-visible · open (mobile menu) | A `nav` landmark; the current page has `aria-current`; a skip link comes first (A11Y-N1, A11Y-H1) |
| Navigation | Link | text · optional icon | inherits the text size | default · hover · focus-visible · visited · disabled | Underlined in body text; says where it goes (A11Y-N2, A11Y-C2) |
| Navigation | Progress indicator | steps (number · name · done, current, upcoming) · connector | one size | done · current · upcoming · error · disabled | The current step has `aria-current="step"`; states are written, not colour only (A11Y-C2, A11Y-N1) |
| Navigation | Side navigation | groups · destinations (icon · label) · current marker · collapse | one size; collapsed rail | default · hover · current · focus-visible · collapsed | A `nav` landmark; the current page has `aria-current`; the rail keeps labels as tooltips (A11Y-N1, A11Y-H1) |
| Navigation | Tree view | items · expand chevron · icon · label · indentation | compact · default | collapsed · expanded · selected · focus-visible · disabled | The tree pattern: arrow keys move, Right opens, Left closes, Home and End jump (A11Y-K1, A11Y-P1) |
| Navigation | Breadcrumb | trail · separators · current page | SM · MD · LG | default · hover · current · collapsed (overflow) | A `nav` with `aria-label`; the current item has `aria-current` (A11Y-N1) |
| Navigation | Tabs | tab list · tabs · indicator · panels | SM · MD · LG | default · hover · selected · focus-visible · disabled | Arrow keys move between tabs; one selected (A11Y-K1, A11Y-P1) |
| Navigation | Pagination | previous · pages · ellipsis · next · count | SM · MD · LG | default · hover · current · disabled | `aria-current` on the current page; previous and next are named (A11Y-N2) |
| Surfaces | Card | container · media · header · body · footer actions | SM · MD · LG padding | default · hover (interactive) · selected · focus-visible · disabled · loading | One link or button per card; the whole card is not a click trap (A11Y-K1) |
| Surfaces | Structured list | rows of label and value · optional row selection | compact · default | default · hover · selected | A description list or table, read in order (A11Y-P1) |
| Surfaces | Selectable tile | card · selection mark · title · detail | SM · MD · LG | default · hover · selected · focus-visible · disabled | Works as a radio or checkbox; the selected tile is outlined and marked, not colour only (A11Y-C2, A11Y-P1) |
| Surfaces | Code snippet | monospace block · copy button · expand | inline · single line · multi-line | default · copied · expanded | The copy button is named and says "Copied"; long lines scroll, never wrap code (A11Y-N2, A11Y-S1) |
| Surfaces | List | container · items (leading visual · title · meta · trailing action) · dividers | SM · MD · LG row heights | default · hover · selected · focus-visible · disabled · dragging · drop target | Reordering has a keyboard and button alternative to dragging (A11Y-G1) |
| Surfaces | Avatar | image or initials or icon · optional status dot · group stack | 24 · 32 · 40 · 48 · 64 · 96px | default · hover (clickable) · focus-visible | An image has alt text with the name; the status dot has text (A11Y-I1, A11Y-C2) |
| Surfaces | Accordion | item · trigger (label · chevron) · panel | SM · MD · LG | collapsed · expanded · hover · focus-visible · disabled | The trigger is a button with `aria-expanded` (A11Y-P1) |
| Surfaces | Table | header · rows · cells · sort · selection · row actions | compact · default · comfortable | default · hover · selected · sorted · loading · empty | Real table markup; sort order announced (A11Y-P1, A11Y-S1) |
| Overlays | Modal | scrim · dialog · title · body · actions · close | 320 · 480 · 600 · 800 · 1024px or full screen | closed · opening · open · closing | Focus moves in and is kept inside; Escape closes and returns focus (A11Y-K1, A11Y-O1) |
| AI (HAI) | AI label | "AI" chip with a spark icon · optional "Made by AI assistant" tag on filled fields and drafts | SM · MD | default · hover (explains what the AI did) · accepted (tag removed) | The text says "AI assistant" or "AI agent", never just "agent"; the tag stays until a person accepts the content (A11Y-C2) |
| AI (HAI) | Mode indicator | current mode (Assistive · Advisory · Autonomous) · what that means here · change link | one size | assistive · advisory · autonomous · paused | The mode is in text, not colour alone; changing it is a person's action (A11Y-C2) |
| AI (HAI) | Decision card | AI label · proposed action with exact values · reasons and sources · confidence · approve · edit · decline | one size | default · low confidence · approved · edited · declined | Nothing is committed until a person chooses; low confidence is said in words (A11Y-E3, A11Y-S1) |
| AI (HAI) | Activity and undo | list of AI actions (what · when · result) · undo or reverse · stop | compact · default | running · done · undone · failed | Stop and undo are buttons, reachable by keyboard; results are announced (A11Y-K1, A11Y-S1) |
| AI (HAI) | Standing rules | limits (amount, categories) · expiry · set by · end rules | one size | active · expiring soon · ended | Ending the rules is one step and is confirmed in text (A11Y-E3) |
| AI (HAI) | AI states | message with icon: uncertain · degraded · escalating · resolved by a person | one size | uncertain · degraded · escalating · resolved | Each state says what happens next; nothing fails silently (A11Y-S1, A11Y-C2) |
| AI (HAI) | Handover | announcement · summary of what is done and what remains (editable) · wait time · keep reading answers | one size | connecting · connected · call-back offered | The person can correct the summary; the receiving person sees the full context (A11Y-H1) |
| AI (HAI) | AI receipt | what was done · prepared by the AI · approved by whom · reference · undo or dispute | one size | default · reversed · disputed | Says who did what in words; undo or dispute links name the action (A11Y-E3) |
| Overlays | Drawer | scrim · panel · header · body · footer | 280 · 400 · 600 · 800px or full | closed · opening · open · closing | As modal; it slides in from the edge (motion respects reduced-motion) (A11Y-M1) |

Commerce parts (product price, product media, size and colour selector, store rating) are compositions of these components and belong to a brand's own patterns.

## Patterns (core v1.6)
Compositions of core components for recurring jobs. Each uses only contract tokens, so it renders in Nova and in any other brand. Nova's own signature patterns follow at the end.

### Navigation
- **App shell:** side navigation with the logo on top and 4–7 destinations (icon and label), one marked current (`aria-current="page"`); content on the right under a page title.
- **Breadcrumb and tabs** show the same current location as the navigation; they never disagree.
- **Mobile:** a top bar (menu · title · one action); destinations move into a drawer or a bottom bar of up to 5 items.

### Forms
- One column, labels above fields, helper text below, one primary action at the end with the secondary beside it.
- Validate on blur and on submit, never while typing. The error sits under the field in text with an icon, the border turns to the error colour, and the typed value is kept.
- **Multi-step:** a step indicator (done · current · upcoming), one task per step, Back never loses answers, and the last step reviews everything before submit.

### Search
- **Command palette** (⌘K / Ctrl+K): one input, results grouped by type with the match highlighted; ↑ ↓ to move, Enter to open, Esc to close.
- **Results list:** a search field with removable filter chips, a result count, and an empty result that says what to change.

### Tables
- Dense and scannable: the first cell is the record, numbers right-aligned, status as a badge with text, row actions in a trailing menu.
- Sortable headers announce their sort order; search and filters sit above; bulk actions appear only after a selection.

### Global header
- Product switcher, current area, search (⌘K), help, notifications and account — in the same order on every page.

### Common actions
- Primary action on the right; the rest in an overflow menu in the order edit, duplicate, export, then destructive last and separated, with "…" when it asks to confirm.
- Bulk actions replace the toolbar only while something is selected and always say how many ("3 selected").

### Sign-in
- Passkey first, then email and password with Show; paste and password managers work; no memory or puzzle tests.
- An error never says which of email or password was wrong; the email stays filled in; after repeated failures offer a sign-in link.

### Filtering
- A filter panel with counts next to each option and a button that says how many results it will show.
- Applied filters are removable chips with Clear all, and the result count is written out ("Showing 170 of 212").

### Dialogs
- Only when the person must decide or must know now: one purpose, a title that says it, Escape closes and focus returns.
- Form dialogs for short input on one object; passive dialogs for information with one next step; confirmations only for what can't be undone.

### Disclosures
- "Show more" names what it reveals and becomes "Show less" in place; expandable rows open under their row with a chevron and aria-expanded.

### Empty states
- First use teaches by doing; **no results** repeats the search, suggests a fix and offers to clear filters; **couldn't load** says what failed and offers Try again; **no access** names who can grant it.

### Loading
- Skeletons keep the final layout so nothing jumps; long work shows real progress and an estimate and lets the person keep working.

### Notifications
- One notification centre: unread items are bold with a dot and the count is written out; Mark all as read; each item opens where it happened.

### Disabled and read-only
- Disabled controls always show the reason next to them; read-only values are selectable text with one clear Edit.

### Text toolbar
- Grouped formatting buttons with names; pressed styles look and announce pressed (aria-pressed); arrow keys move along the toolbar.

### Onboarding
- **Welcome:** a greeting by name and one decision (template, import or blank).
- **Checklist:** 3–5 tasks with a progress count ("2 of 4"); each task opens where it is done.
- **First-run empty state:** an icon, one sentence on what goes here, one primary action — teach by doing.

### Feedback
- **Toast** for something that happened (dismisses itself, with Undo where possible); **alert** for something that needs attention (stays until resolved).
- **Confirmation** only for what can't be undone: name the thing and the consequence ("Delete “Atlas”? This removes 42 issues"), and the destructive button names the action.
- Status always pairs colour with an icon and words.

### AI interactions
- A prompt that invites a job, a streamed answer that cites its sources, and 2–3 suggestions to continue.
- Anything irreversible stops at an **approval step** — what will happen, why, and the data it touches — with Approve, Edit and Reject. Never act first.
- Long runs show progress; the person's prompt stays editable.

### Nova signature patterns
- **Automation card** — Present an automation or capability Anatomy: 24px line icon → Heading 6 → two-line Body Small → outline button → icon button → link with arrow. Tokens: surface-card, ink, accent, line.
- **Black hero with star** — Open marketing pages and decks Anatomy: #0A0908 panel → white wordmark → thin grey rules radiating from the star → Heading 1 in white. Tokens: ink, on-ink, line-strong.
- **Chip categories** — Tag automations by type Anatomy: 6px tags in pastel chip fills with black text. Tokens: chip palette, ink.
- **Labelled form field** — Collect input clearly Anatomy: Body Medium Bold label → 48px field with inner shadow → helper text. Tokens: surface-card, ink, line-strong, danger, success.


## Templates (core v1.6)

Ready-made compositions of the components and patterns above, drawn in Nova's tokens. Build any page, screen, journey or document from the recipe that fits; swap the copy and data, keep the order, and take every value from the tokens. Every screen also needs its empty, loading and error states from *Patterns*. The starter code and documents sit beside this file in `templates/` (in the download and the public repository), and a linked copy lists each one's web address under *Files with this skill*.

### Marketing pages
Nova's default landing layout is **Product-led**; the other two suit other briefs. Sections run top to bottom in this order.

**Product-led (default)**
1. A minimal top bar (lowercase lockup, one ink button, a menu button on phones)
2. Hero: a headline and lead, centred, with two buttons
3. A large product frame on a photo: the app shell with its side navigation and working screen (the dashboard of the first app area where the brand has them)
4. A row of customer names
5. A prompt card: a question and an example request in a pill input
6. A four-up grid: an illustration icon, a title and a line each
7. Alternating sections: a headline, a paragraph and a link beside a product frame
8. A closing call to action with two buttons
9. A footer of seven link columns under the logo

**Feature landing**
1. Top bar on the band surface (logo, four links, sign-in and the primary button)
2. Hero: an announcement badge, one headline, a lead paragraph, the primary and a secondary button, a trust line
3. Features: an eyebrow, an H2 and four numbered cards in a row
4. How it works: three steps beside a product picture in a card
5. A full-width customer quote with name and role
6. A band of four big numbers with labels
7. A row of customer names
8. Spotlight: tabs over three cards that show the product (people, money, messages)
9. What is included: a checklist grid and a money-back badge
10. One pricing card: plan name, price, what it includes and the button
11. FAQ: topic chips over an accordion with the first answer open
12. A closing card: "Still have questions?" and a contact button
13. Footer: logo and tagline, then link columns

**Editorial**
1. A slim top bar (logo, links, sign-in, ink button)
2. Hero: a large display headline and lede on the left, one big result figure with a mono label on the right
3. A hairline rule, an H2 and four numbered steps (01 / CONNECT …)
4. A band with three big numbers (the middle one may take the secondary brand colour) and a pull quote
5. Numbered argument sections: a mono label, an H3, body copy, a list of uses, and a media panel
6. A trust section: certificates and a row of customer names
7. A centred closing headline with the primary and secondary buttons
8. A footer of five link columns under the logo

### Application screens
**Shell.** A fixed top bar (menu button on small screens, logo, search, notifications, avatar); a side navigation with icons, grouped destinations, counts and the current page marked; a scrolling main area at the `wrap` width with a page header (greeting or title, a short line, a date-range button). Below 1024px the side navigation becomes a drawer behind the menu button.

**Dashboard (the default screen).** A main card with four KPIs and an area chart (this year against last); three cards in a row (a big number with a split bar, leads by day, today's tasks with checkboxes); two cards (a line chart, a donut with legend); two more (a stacked bar, a report card with sparklines and Export); then a data table with search, actions, filters, row selection, status dots, ratings and pagination. Charts use the primary, then the secondary or declared data colours.

**Screen kinds.** Each app area is built from these:
- **Dashboard**: page title and date range; a row of KPI tiles (label, value, change badge); a main chart card; two or three supporting cards (chart, list, tasks); a data table.
- **List**: title with count and the primary action; search, filter chips and a filter button; a table with checkbox column, status badges, row actions and pagination; empty, loading and no-results states.
- **Detail**: breadcrumb; title with status badge and actions; summary fields in a structured list; tabs (details, activity, files); an activity timeline; a side card with key facts.
- **Form**: title and helper text; labelled fields in groups with helper and error text; one primary and one secondary button at the foot; inline validation and a success toast.
- **Kanban**: columns by status with counts; cards with title, owner avatar and tags; an add button per column; drag handles with a keyboard alternative.
- **Calendar**: month or week grid with today marked; events as coloured chips (colour is never the only cue); a side list of upcoming items; previous, next and today controls.
- **Inbox**: a three-pane layout: folders, a message list with unread dots and badges, and the open thread with a reply box.
- **Todo**: tasks with checkboxes, tags, due dates and priority; filter tabs (all, today, upcoming, done); an add-task field.
- **Auth**: a centred card on the band surface: logo, title, fields, the primary button, a secondary link; errors written in words beside the field.
- **Error**: a centred status code, a plain-language headline and explanation, and buttons to go back or home.

### Journeys
Whole flows composed from the components in order. Each step names the screen and the core parts it uses.

**User journey**
1. **Discover**: Landing page with one headline and one primary action (marketing hero)
2. **Sign up**: Auth card: email, password, one social option (auth card)
3. **Onboard**: Welcome choice → 4-step checklist (onboarding)
4. **First task**: The core screen with a guided empty state (dashboard · empty state)
5. **Success**: Toast + next-step suggestion (feedback)

**Customer journey**
1. **Browse**: Product grid with filters (list + filters)
2. **Product**: Detail with gallery, price and add to cart (detail)
3. **Cart**: Line items, totals, promo field (table + totals)
4. **Checkout**: Address and payment in one column (form)
5. **Confirmed**: Order number, status badge, what happens next (confirmation)

**Workflow journey**
1. **Inbox**: New item arrives with a needs-attention badge (inbox)
2. **Triage**: Assign, label, set priority (form + chips)
3. **Approve**: AI-drafted action with an approval step (AI approval)
4. **Run**: Progress with live status (progress)
5. **Report**: Outcome logged, exportable (table + export)

### Screens: starter code
The same tokens as code for each platform.

- **Web**: A starter you can drop into any web project: `tokens.css` carries every colour, font, radius and shadow as CSS variables plus base components; `index.html` is a minimal page wired to it; `tailwind.config.js` maps the same tokens for Tailwind. Files: `templates/screens/web/tokens.css`, `templates/screens/web/index.html`, `templates/screens/web/tailwind.config.js`.

- **Mobile web**: Mobile-first responsive web: the same `tokens.css`, plus a one-column page with a sticky header, full-width primary action, safe-area padding and a bottom tab bar that grows to two columns at 720px. Files: `templates/screens/mobile/tokens.css`, `templates/screens/mobile/mobile.html`.

- **iOS**: SwiftUI: `Theme.swift` exposes the palette and semantic roles as `Color` extensions, the type roles as `Font` helpers, the radii, and a `PrimaryButtonStyle`; `ContentView.swift` shows a NavigationStack + List + TabView screen using them. Add the font files to the target and Info.plist. Files: `templates/screens/ios/NovaTheme.swift`, `templates/screens/ios/ContentView.swift`.

- **Android**: Jetpack Compose / Material 3: `Color.kt` holds the palette, `Theme.kt` maps it to a `lightColorScheme`, typography and shapes, and `HomeScreen.kt` is a Scaffold with a top app bar, extended FAB and navigation bar. Register the fonts under `res/font`. Files: `templates/screens/android/Color.kt`, `templates/screens/android/Theme.kt`, `templates/screens/android/HomeScreen.kt`.

### Documents
Print and digital documents as token-driven HTML. The site's Templates tab also builds each one as a real .docx or .pptx.

- **Article** (Web, Print · A4): Long-form article: eyebrow, balanced headline, dek, byline, drop cap, pull-quote, stat callout and a data table at a 65ch measure. The print variant is A4 with two columns and `@page` margins; the .docx keeps the same hierarchy in Word styles. Files: `templates/documents/article-digital.html`, `templates/documents/article-print.html`.

- **Whitepaper** (Print · A4, Print · US Letter): Whitepaper: accent-banded cover with a hero stat, contents with dot leaders, running heads and folios, two-column body, key-finding callouts and a results table. A4 or US Letter; the .docx carries headers, footers and page numbers. Files: `templates/documents/whitepaper-a4.html`, `templates/documents/whitepaper-letter.html`.

- **Presentation** (16:9): 16:9 deck, seven slide types: title, section divider, statement with one accent phrase, bullets on hairlines, before/after two-column, data table, and an accent closing slide. The .pptx is built with the same tokens and fonts. Files: `templates/documents/presentation-16x9.html`.

- **Poster** (Print · A3, Social · 1080×1350): One big typographic statement in the display face with the last word in the accent, an accent edge band, and the brand lockup at the foot. A3 portrait for print, 1080×1350 for social; the .pptx is a single custom-size slide you can export to PDF or PNG. Files: `templates/documents/poster-a3.html`, `templates/documents/poster-1080x1350.html`.

- **Banner** (Digital ad sizes, Print · roll-up 850×2000): Digital ad set (728×90 leaderboard, 300×250 rectangle, 1080×1080 square, 1200×628 landscape) or an 850×2000 mm roll-up, each with logo, headline and button from the tokens. The .pptx has one custom-size slide per format. Files: `templates/documents/banners-digital.html`, `templates/documents/banners-print.html`.

## Accessibility (core v1.0, WCAG 2.2 AA)
Every Nova screen, document and graphic must meet Celestial's accessibility core; this file is checked against it, your product still needs testing. Automated result for this palette: **Palette passes automated WCAG 2.2 AA checks**. Automated checks cover only part of WCAG 2.2 AA; keyboard, screen-reader and 200% zoom checks still need a person.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

### Rules this design layer owns
- **A11Y-C1** Text contrast at least 4.5:1; large text, icons and field borders at least 3:1 (WCAG 1.4.3, 1.4.11)
- **A11Y-C2** Meaning is never carried by colour, shape, position or sound alone — pair it with text (WCAG 1.4.1, 1.3.3)
- **A11Y-F1** A visible focus indicator on every interactive element, never hidden behind sticky bars (WCAG 2.4.7, 2.4.11)
- **A11Y-T1** Targets at least 24×24px; 44×44px on touch screens (WCAG 2.5.8)
- **A11Y-R1** Text works at 200% zoom, at 320px width, with increased text spacing and in either orientation (WCAG 1.4.4, 1.4.10, 1.4.12, 1.3.4)
- **A11Y-M1** Motion respects the reduced-motion setting; anything moving for over 5 seconds can be paused; nothing flashes more than 3 times a second (WCAG 2.2.2, 2.3.1, 2.3.3 (AAA, advised))
- **A11Y-O1** Tooltips and pop-overs shown on hover or focus can be dismissed, hovered and stay until dismissed (WCAG 1.4.13)
- **A11Y-I1** Images, icons and charts have text alternatives (empty for decoration); text is never an image (WCAG 1.1.1, 1.4.5)

### How to use Nova's colours accessibly
- Body and small text: only colours marked Pass at 4.5:1 below. A colour that passes only at 3:1 is for large text (24px, or 18.7px bold), icons and graphics.
- Field borders and focus rings need 3:1 against the page; hairline dividers are decorative and exempt.
- Status colours always come with a word or an icon, never colour alone (A11Y-C2).
- Disabled controls are exempt from contrast but must still say they are unavailable (`aria-disabled`).

### Checks
| Check | Colours | Ratio | Needs | Result |
|---|---|---|---|---|
| ink text | `#0a0908` on `#fafcfe` | 19.35:1 | 4.5:1 | Pass |
| ink text | `#0a0908` on `#ffffff` | 19.90:1 | 4.5:1 | Pass |
| ink text | `#0a0908` on `#f5f5f5` | 18.25:1 | 4.5:1 | Pass |
| secondary text | `#66666e` on `#fafcfe` | 5.53:1 | 4.5:1 | Pass |
| secondary text | `#66666e` on `#ffffff` | 5.69:1 | 4.5:1 | Pass |
| secondary text | `#66666e` on `#f5f5f5` | 5.22:1 | 4.5:1 | Pass |
| placeholder and helper | `#6b6b71` on `#fafcfe` | 5.15:1 | 4.5:1 | Pass |
| placeholder and helper | `#6b6b71` on `#ffffff` | 5.29:1 | 4.5:1 | Pass |
| placeholder and helper | `#6b6b71` on `#f5f5f5` | 4.86:1 | 4.5:1 | Pass |
| brand accent | `#3c4eee` on `#fafcfe` | 5.81:1 | 4.5:1 | Pass |
| brand accent | `#3c4eee` on `#ffffff` | 5.97:1 | 4.5:1 | Pass |
| brand accent | `#3c4eee` on `#f5f5f5` | 5.48:1 | 4.5:1 | Pass |
| pressed and label on sky blue · on secondary brand colour | `#232c8c` on `#7ee3ff` | 7.91:1 | 4.5:1 | Pass |
| dark surface and input border · field border | `#181d21` on `#fafcfe` | 16.51:1 | 3:1 | Pass |
| success · as an icon | `#06824c` on `#fafcfe` | 4.74:1 | 3:1 | Pass |
| success · as text | `#06824c` on `#fafcfe` | 4.74:1 | 4.5:1 | Pass |
| warning amber · as an icon | `#a66100` on `#fafcfe` | 4.71:1 | 3:1 | Pass |
| warning amber · as text | `#a66100` on `#fafcfe` | 4.71:1 | 4.5:1 | Pass |
| error · as an icon | `#cc3c1d` on `#fafcfe` | 4.83:1 | 3:1 | Pass |
| error · as text | `#cc3c1d` on `#fafcfe` | 4.83:1 | 4.5:1 | Pass |
| body text | `#4a4a68` on `#fafcfe` | 8.27:1 | 4.5:1 | Pass |
| body text | `#4a4a68` on `#ffffff` | 8.50:1 | 4.5:1 | Pass |
| body text | `#4a4a68` on `#f5f5f5` | 7.80:1 | 4.5:1 | Pass |
| SKILL.md: pressed; label on sky-blue and outline buttons | `#232c8c` on `#fafcfe` | 11.28:1 | 4.5:1 | Pass |
| SKILL.md: pressed; label on sky-blue and outline buttons | `#232c8c` on `#ffffff` | 11.60:1 | 4.5:1 | Pass |
| SKILL.md: pressed; label on sky-blue and outline buttons | `#232c8c` on `#f5f5f5` | 10.64:1 | 4.5:1 | Pass |
| Primary button label | `#ffffff` on `#3c4eee` | 5.97:1 | 4.5:1 | Pass |
| Primary button label · hover | `#ffffff` on `#303cbd` | 8.38:1 | 4.5:1 | Pass |
| Focus ring | `#3c4eee` on `#fafcfe` | 5.81:1 | 3:1 | Pass |
| Name on the accent lockup (large text) | `#ffffff` on `#3c4eee` | 5.97:1 | 3:1 | Pass |
| Muted text | `#6a6b6a` on `#fafcfe` | 5.20:1 | 4.5:1 | Pass |
| Control height | 44px | — | ≥ 24px (WCAG 2.5.8); hit area padded to 44px on touch (core) | Pass — Pad the hit area to 44 × 44px on touch screens. |
| Smallest component text | 14px | — | ≥ 12px | Pass |


## Celestial core foundations (included)
This brand sits on Celestial core v1.6. The shared rules are included here so this file works on its own.

Shared by every Celestial design skill. Locked values live here once; a brand SKILL.md documents only its deltas and never restates core.

### Spacing
Base unit 4px. Scale: 0, 4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96, 128, 160px. Components use only scale values.

### Grid and layout
| Breakpoint | Min width | Columns | Gutter | Page margin |
|---|---|---|---|---|
| Mobile | 0px | 4 | 16px | 16–20px |
| Tablet | 640px | 8 | 24px | 32px |
| Desktop | 1024px | 12 | 24px | 32–40px |
| Wide | 1440px | 12 | 32px | auto · max 1120 / 1200 / 1280px |

What's new in v1.6 (additive — no v1.0 value changed): Component size ladder: SM / MD / LG / XL around the brand control height, plus selection, icon, avatar and overlay sizes; Opacity scale for scrims, tints and disabled states; Tonal step names 50–950 for colour ramps; Paragraph spacing; Borders drawn inside the element; Colour roles: info, link, visited link, scrim, inverse; States: selected, read-only, expanded, visited, dragging and drop target; Component specs for every core component, including date picker, rating, avatar, list, link and header; v1.2: AI interaction components for the HAI framework — AI label, mode indicator, decision card, activity and undo, standing rules, AI states and handover, receipt; v1.3: search, multiselect, tags, inline loading, toast notification, popover, progress indicator, side navigation, tree view, structured list, selectable tile and code snippet; checkbox ticks, indeterminate dashes and radio dots specified; v1.4: patterns for common actions, dialogs, disclosures, empty states, filtering, global header, loading, sign-in, notifications, disabled and read-only states, and the text toolbar; v1.5: semantic foundation roles for every brand, resolved to primitives in tokens.json, Tailwind and SKILL.md — text roles (display to code, with mobile sizes), spacing roles (inset, stack, inline, section, by density), radius, border, elevation and motion roles (with reduced-motion fallbacks), layout roles and breakpoints, tonal ramps 50–950 and state colours; v1.6: dark mode — every design skill carries the same colour roles in a second mode (its own dark palette, or one generated from its light colours), in tokens.json, a dark tokens file, the Tailwind theme and SKILL.md, with one set of rules for dark surfaces, text, brand colours, focus and logos.

### Ladders (brands pick a step, never invent a value)
- Control height: 32 / 36 / 40 / 44px — inputs, buttons and selects share one height per size.
- Control radius: 2 / 4 / 6 / 8 / full. Card radius: 8 / 12 / 14 / 16 / 24px. Rule: card radius ≥ control radius; nested radius = outer radius − padding.
- Type scale ratio: 1.2 / 1.25 / 1.333 from a 16px base (14px in dense apps): caption, body, body-lg, h6 → h1. Line height 1.4–1.5 body, 1.0–1.2 display.
- Density: Compact / Default / Comfortable. Border width: 0.5 / 1 / 1.5px, drawn inside the element so a border never changes its size.

### Component sizes
- Controls (buttons, inputs, selects, tabs, menus): SM = control height − 8px · MD = the control height · LG = + 8px · XL = 56px for touch-first and hero actions. Anything under 44px keeps a 44px hit area on touch screens.
- Checkbox, radio and switch: 16 / 20 / 24px. Icons: 12 / 16 / 20 / 24 / 32 / 48px. Avatars: 24 / 32 / 40 / 48 / 64 / 96px.
- Modal widths: 320 / 480 / 600 / 800 / 1024px or full screen. Drawer widths: 280 / 400 / 600 / 800px or full.

### Opacity, tones and paragraphs
- Opacity: hairline 0.04 · subtle 0.08 · soft 0.12 · muted 0.16 · strong 0.24 · bold 0.32 · scrim 0.48 · heavy 0.64 · dense 0.8. Scrims use 0.48 on light themes and 0.64 on dark; disabled controls use 0.45.
- Tonal steps: every colour ramp is named 50–950 (50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950); 500 is the base tone.
- Paragraph spacing: tight 4px · compact 8px · default 12px · reading 16px · long-form 24px. Body copy uses default; long reading uses reading.
- Smallest text is 12px; body text is 16px on mobile.

### Semantic roles (v1.5)
Every brand names the same roles, so a design or an agent asks for the job, not the value. Each role resolves to a primitive; both are in the brand's `tokens.json`, its Tailwind theme and its SKILL.md.
- Text: display, heading-xl, heading-lg, heading-md, heading-sm, body-lg, body-md, body-sm, label, caption, code — each with size, mobile size, line height, weight and tracking.
- Spacing: inset (padding inside a component), stack (vertical gaps), inline (horizontal gaps) at xs–xl, and section; values follow the density dial (Compact / Default / Comfortable).
- Radius: control, field, badge, box, surface, overlay, popover, nested, round. An inner corner is never larger than its parent.
- Border: divider and surface (decorative); field, selected, error and focus (functional, 3:1).
- Elevation: surface, card, raised, overlay, modal, toast — a shadow by the depth dial and a z-index each.
- Motion: feedback, transition, enter, exit, loading — with what remains under reduced motion.
- Layout: breakpoints mobile, tablet, desktop, wide; container, reading, columns, gutter, margin.
- Colour: tonal ramps 50–950 behind the colour roles (500 is the brand's own value) and states (hover, pressed, selected, focus, disabled).

### Dark mode (v1.6)
Every design skill has two colour modes, light and dark. The roles are the same in both; only colour values change. Type, spacing, radius, borders' widths, motion and layout are shared.
- Source: a skill carries its own dark palette (`modes.dark`, with the same role wording as its light colours) or one is generated from its light palette by the rules below.
- Page and surfaces: the page is a dark grey in the brand's own neutral hue, never pure black. Cards step lighter than the page and bands lighter again — on dark, depth is a lighter surface, not a darker shadow.
- Text: off-white, never pure white, at three levels (headings, body, muted). The minimums are the same as in light: text 4.5:1, UI parts, field borders and focus 3:1, measured on the page, the card and the band.
- Brand, secondary and status colours keep their hue and their role; they are lighter and a little less saturated so they read on dark. A filled button always carries a label at 4.5:1; status is never colour alone.
- Focus is a ring in the focus colour. A highlight fill is a light-page pattern and is not used on dark.
- Logo and images: use the brand's dark-background logo, or its one-colour version where its own colour falls below 3:1. Never invert a photo or a full-colour logo.
- Choosing the mode: follow the person's system setting unless they choose a mode, and remember their choice.
- Where it lives: `modes.dark` in `tokens.json`, the whole file in dark as `assets/tokens.dark.json`, a `.dark` / `[data-theme="dark"]` block in the Tailwind theme, and the *Dark mode* section of the skill's SKILL.md.

### Elevation
- Level 0 · flat — page
- Level 1 · card — cards, tiles
- Level 2 · raised — hover, dragged
- Level 3 · popover — menus, tooltips
- Level 4 · modal — dialogs, sheets
The brand's depth dial decides whether a level renders as a hairline, a background step or a shadow.

### Motion
- 120ms · micro — hover, toggle, focus
- 200ms · standard — expand, reveal, tab change
- 320ms · enter / exit — dialogs, drawers, page
Respects prefers-reduced-motion. Brands choose the easing curve only.

### Accessibility
- 4.5:1 contrast for body text, 3:1 for large text and UI parts
- Visible focus on every interactive element (ring colour is the brand's only choice)
- 44px touch targets on mobile
- No meaning carried by colour alone — pair with a label, icon or shape
- Respects prefers-reduced-motion

### Brand colours
Every brand declares two brand colours. The **primary** (the accent) carries the primary action, outline buttons, the logo and the key figure. The **secondary** balances it: the secondary button, secondary badges, the second data series and secondary highlights, about one part to four. A brand with no secondary of its own takes the primary's complement, made legible at 4.5:1. Never give the two equal weight side by side.

### Colour roles (added in v1.1)
Besides surfaces, ink, the two brand colours and status, every brand fills: **info** (informational state, 4.5:1), **link** and **visited link**, **scrim** behind modals and drawers, and an **inverse** surface and ink for tooltips and toasts. Without values of its own a brand gets them from its tokens.

### Component states
Every component specifies the states that apply to it: default, hover, focus-visible, active, disabled, loading, error (inputs), success (inputs), selected, read-only (inputs), expanded / open, visited (links), dragging / drop target. One name for each: *default* (not enabled), *active* (not pressed). Core defines which token each state reads; brands only supply the token values.

### Button types and states
Five types — primary, secondary, dark, outline and ghost — share one state model, each from its own colour: hover one step deeper, active one step further with a 1px nudge (outline and ghost tint their own colour instead), focus-visible a 2px ring offset 2px, disabled 45% opacity with `aria-disabled`, loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state. A brand whose secondary button is an outline says so (`secondaryButton: outline`); its secondary colour then becomes an accent button.

### Logo
The mark keeps its own colour only where it reaches 3:1 against the background; otherwise it is one solid colour. A brand's own dark-background logo, or the colour its guidelines give for dark, is used on ink and dark screens. Without a supplied logo a brand uses a placeholder (an initial tile) and says so.

### Z-index
base 0 · sticky 100 · dropdown 200 · overlay 300 · modal 400 · toast 500

### Token classification
| Token / decision | Class | Who sets it | Brand may change |
|---|---|---|---|
| Spacing unit (4px) and scale | Locked | Core | Nothing |
| 12-column grid, gutters, breakpoints | Locked | Core | Nothing (may pick max width 1120 / 1200 / 1280px) |
| Touch target minimum (44px) | Locked | Core | Nothing |
| Contrast minimums (4.5:1 text, 3:1 UI) | Locked | Core | Nothing |
| Focus ring presence and offset | Locked | Core | Colour only |
| Component anatomy and states | Locked | Core | Nothing |
| Component size ladder (SM / MD / LG / XL; selection 16 / 20 / 24px) | Locked | Core | Nothing — follows the control height |
| Opacity scale and tonal step names | Locked | Core | Nothing |
| Borders drawn inside the element | Locked | Core | Nothing |
| Button state model (every type: hover, active, focus, disabled, loading) | Locked | Core | Colours only |
| Two brand colours (primary + secondary; outline buttons take the primary) | Locked | Core | The two values |
| Logo legibility (3:1 on every background; dark-background version) | Locked | Core | Logo files and colours |
| Motion durations (120 / 200 / 320ms) | Locked | Core | Easing curve choice |
| Z-index scale | Locked | Core | Nothing |
| Control height | Tunable | Brand picks step | 32 / 36 / 40 / 44px |
| Control radius | Tunable | Brand picks step | 2 / 4 / 6 / 8px / full |
| Card radius | Tunable | Brand picks step | 8 / 12 / 14 / 16 / 24px |
| Type scale ratio | Tunable | Brand picks step | 1.200 / 1.250 / 1.333 |
| Density (padding step) | Tunable | Brand picks step | Compact / Default / Comfortable |
| Border width | Tunable | Brand picks step | 0.5 / 1 / 1.5px |
| Colour palette | Free | Brand | Any, mapped to semantic roles, with a primary and a secondary brand colour |
| Typefaces and weights | Free | Brand | Any, mapped to display / body / mono |
| Heading tracking and case | Free | Brand | Any |
| Rule style (solid / dashed) | Free | Brand | Any |
| Icon set and stroke | Free | Brand | Phosphor / Lucide / Core Line / custom |
| Logo, voice, imagery | Free | Brand | Any |
| Signature patterns | Free (extension) | Brand | New components built from core primitives |

A value outside its class is an override: allowed only with a written reason in the brand's SKILL.md and a conformance flag in Celestial.


## Tailwind CSS v4
The same tokens as a Tailwind v4 theme (also in `assets/tailwind.css`): classes such as `bg-primary text-on-primary rounded-control`, `bg-page text-ink` and `border-line` then follow Nova.

```css
@import "tailwindcss";

/* Nova — Tailwind CSS v4 theme, generated by Celestial from the same tokens as tokens.json.
   Use it as e.g. bg-primary text-on-primary rounded-control, bg-page text-ink, border-line,
   text-heading-lg, text-body-sm, p-inset-md, gap-stack-md. */
@theme {
  --color-brand: #3c4eee;
  --color-primary: #3c4eee;
  --color-primary-hover: #303cbd;
  --color-primary-active: #2a35a6;
  --color-on-primary: #ffffff;
  --color-secondary: #7ee3ff;
  --color-on-secondary: #111111;
  --color-page: #fafcfe;
  --color-surface: #ffffff;
  --color-band: #f5f5f5;
  --color-ink: #0a0908;
  --color-ink-2: #4a4a68;
  --color-muted: #6a6b6a;
  --color-line: #e6e6e9;
  --color-line-strong: #181d21;
  --color-focus: #3c4eee;
  --color-success: #06824c;
  --color-warning: #a66100;
  --color-error: #cc3c1d;
  --color-page-background: #fafcfe;
  --color-card-surface: #ffffff;
  --color-section-band: #f5f5f5;
  --color-ink-text: #0a0908;
  --color-secondary-brand-colour: #7ee3ff;
  --color-secondary-text: #66666e;
  --color-placeholder-and-helper: #6b6b71;
  --color-border-hairline: #e6e6e9;
  --color-brand-accent: #3c4eee;
  --color-button-hover: #303cbd;
  --color-pressed-and-label-on-sky-blue: #232c8c;
  --color-secondary-light-green-highlight: #8fffb1;
  --color-dark-surface-and-input-border: #181d21;
  --color-chip-blue: #d9e8ff;
  --color-warning-amber: #a66100;
  --color-body-text: #4a4a68;
  --font-display: 'Poppins', system-ui, sans-serif;
  --font-sans: 'Poppins', system-ui, sans-serif;
  --font-mono: 'monospace', ui-monospace, monospace;
  --text-display: 64px;
  --text-display--line-height: 1.063;
  --text-display--font-weight: 500;
  --text-display--letter-spacing: -0.02em;
  --text-heading-xl: 48px;
  --text-heading-xl--line-height: 1.083;
  --text-heading-xl--font-weight: 500;
  --text-heading-xl--letter-spacing: -0.02em;
  --text-heading-lg: 40px;
  --text-heading-lg--line-height: 1.1;
  --text-heading-lg--font-weight: 500;
  --text-heading-lg--letter-spacing: -0.02em;
  --text-heading-md: 32px;
  --text-heading-md--line-height: 1.125;
  --text-heading-md--font-weight: 500;
  --text-heading-md--letter-spacing: -0.02em;
  --text-heading-sm: 24px;
  --text-heading-sm--line-height: 1.25;
  --text-heading-sm--font-weight: 500;
  --text-heading-sm--letter-spacing: -0.02em;
  --text-body-lg: 18px;
  --text-body-lg--line-height: 1.333;
  --text-body-lg--font-weight: 400;
  --text-body-lg--letter-spacing: 0.02em;
  --text-body-md: 16px;
  --text-body-md--line-height: 1.375;
  --text-body-md--font-weight: 400;
  --text-body-md--letter-spacing: 0.02em;
  --text-body-sm: 14px;
  --text-body-sm--line-height: 1.286;
  --text-body-sm--font-weight: 400;
  --text-body-sm--letter-spacing: 0.0714em;
  --text-label: 14px;
  --text-label--line-height: 1.286;
  --text-label--font-weight: 600;
  --text-caption: 12px;
  --text-caption--line-height: 1.333;
  --text-caption--font-weight: 400;
  --text-caption--letter-spacing: 0.0833em;
  --text-code: 15px;
  --text-code--line-height: 1.5;
  --text-code--font-weight: 400;
  --text-heading-xs: 20px;
  --text-heading-xs--line-height: 1.2;
  --text-heading-xs--font-weight: 500;
  --text-heading-xs--letter-spacing: -0.02em;
  --text-pre-title: 12px;
  --text-pre-title--line-height: 1.5;
  --text-pre-title--font-weight: 600;
  --text-button-caps: 16px;
  --text-button-caps--line-height: 1.25;
  --text-button-caps--font-weight: 600;
  --text-body-xs: 10px;
  --text-body-xs--line-height: 1.4;
  --text-body-xs--font-weight: 400;
  --text-body-xs--letter-spacing: 0.1em;
  --spacing: 4px;
  --spacing-inset-xs: 4px;
  --spacing-inset-sm: 8px;
  --spacing-inset-md: 24px;
  --spacing-inset-lg: 20px;
  --spacing-inset-xl: 32px;
  --spacing-stack-xs: 4px;
  --spacing-stack-sm: 8px;
  --spacing-stack-md: 16px;
  --spacing-stack-lg: 24px;
  --spacing-stack-xl: 40px;
  --spacing-inline-xs: 4px;
  --spacing-inline-sm: 8px;
  --spacing-inline-md: 12px;
  --spacing-inline-lg: 16px;
  --spacing-section: 80px;
  --radius-control: 8px;
  --radius-card: 8px;
  --radius-box: 8px;
  --radius-field: 8px;
  --radius-badge: 6px;
  --radius-surface: 8px;
  --radius-overlay: 8px;
  --radius-popover: 8px;
  --radius-nested: 2px;
  --shadow-card: 0 0 #0000;
  --shadow-raised: 0 0 #0000;
  --shadow-overlay: 0 8px 24px -6px rgba(0,0,0,.18);
  --shadow-modal: 0 12px 32px -8px rgba(0,0,0,.22);
  --shadow-toast: 0 8px 24px -6px rgba(0,0,0,.18);
  --ease-standard: cubic-bezier(0.2, 0, 0, 1);
  --ease-enter: cubic-bezier(0, 0, 0.2, 1);
  --ease-exit: cubic-bezier(0.4, 0, 1, 1);
  --ease-linear: cubic-bezier(0, 0, 1, 1);
  --duration-feedback: 120ms;
  --duration-transition: 200ms;
  --duration-enter: 320ms;
  --duration-exit: 200ms;
  --duration-loading: 800ms;
  --border-width-divider: 1px;
  --border-width-surface: 0px;
  --border-width-field: 1px;
  --border-width-selected: 2px;
  --border-width-error: 2px;
  --border-width-focus: 2px;
  --color-brand-50: #eff1fe;
  --color-brand-100: #e0e3fc;
  --color-brand-200: #c1c6fa;
  --color-brand-300: #9aa3f6;
  --color-brand-400: #6b78f2;
  --color-brand-500: #3c4eee;
  --color-brand-600: #3443cd;
  --color-brand-700: #2a37a7;
  --color-brand-800: #202a81;
  --color-brand-900: #171e5a;
  --color-brand-950: #0e1339;
  --color-secondary-50: #f5fdff;
  --color-secondary-100: #eafbff;
  --color-secondary-200: #d6f6ff;
  --color-secondary-300: #bcf0ff;
  --color-secondary-400: #9deaff;
  --color-secondary-500: #7ee3ff;
  --color-secondary-600: #6cc3db;
  --color-secondary-700: #589fb3;
  --color-secondary-800: #447b8a;
  --color-secondary-900: #305661;
  --color-secondary-950: #1e363d;
  --color-neutral-50: #f5f5f5;
  --color-neutral-100: #ebebeb;
  --color-neutral-200: #d7d7d7;
  --color-neutral-300: #bebfbf;
  --color-neutral-400: #a0a1a1;
  --color-neutral-500: #828383;
  --color-neutral-600: #707171;
  --color-neutral-700: #5b5c5c;
  --color-neutral-800: #464747;
  --color-neutral-900: #313232;
  --color-neutral-950: #1f1f1f;
  --color-state-hover: #ecedef;
  --color-state-pressed: #e2e4e5;
  --color-state-selected: #dfe4fc;
  --color-state-on-selected: #3c4eee;
  --color-state-focus: #3c4eee;
  --color-state-focus-soft: #d0d6fa;
  --opacity-disabled: 0.45;
  --breakpoint-tablet: 640px;
  --breakpoint-desktop: 1024px;
  --breakpoint-wide: 1440px;
  --container-page: 1280px;
  --container-reading: 68ch;
  --ease-brand: cubic-bezier(0.2, 0, 0, 1);
}

/* text roles on small screens */
@media (max-width: 639px) {
  :root {
    --text-display: 44px; --text-display--line-height: 1.063;
    --text-heading-xl: 33px; --text-heading-xl--line-height: 1.083;
    --text-heading-lg: 27px; --text-heading-lg--line-height: 1.1;
    --text-heading-md: 26px; --text-heading-md--line-height: 1.125;
  }
}

/* dark mode: add class="dark" or data-theme="dark", or follow the system setting */
@custom-variant dark (&:where(.dark, .dark *, [data-theme="dark"], [data-theme="dark"] *));
.dark, [data-theme="dark"] { --color-brand: #8793ff; --color-primary: #4f60f5; --color-primary-hover: #5968de; --color-primary-active: #4e5cc3; --color-on-primary: #ffffff; --color-secondary: #7ee3ff; --color-on-secondary: #111111; --color-page: #0d0f14; --color-surface: #161920; --color-band: #1e222b; --color-ink: #f2f4f8; --color-ink-2: #d5d8e2; --color-muted: #a2a6b4; --color-line: #2a2e3a; --color-line-strong: #6c7182; --color-focus: #8793ff; --color-success: #45c98b; --color-warning: #e8a94a; --color-error: #f27a5e; --color-state-hover: #24262b; --color-state-pressed: #323438; --color-state-selected: #2f3456; --color-state-on-selected: #8d98ff; }
@media (prefers-color-scheme: dark) { :root:not(.light):not([data-theme="light"]) { --color-brand: #8793ff; --color-primary: #4f60f5; --color-primary-hover: #5968de; --color-primary-active: #4e5cc3; --color-on-primary: #ffffff; --color-secondary: #7ee3ff; --color-on-secondary: #111111; --color-page: #0d0f14; --color-surface: #161920; --color-band: #1e222b; --color-ink: #f2f4f8; --color-ink-2: #d5d8e2; --color-muted: #a2a6b4; --color-line: #2a2e3a; --color-line-strong: #6c7182; --color-focus: #8793ff; --color-success: #45c98b; --color-warning: #e8a94a; --color-error: #f27a5e; --color-state-hover: #24262b; --color-state-pressed: #323438; --color-state-selected: #2f3456; --color-state-on-selected: #8d98ff; } }

/* reduced motion: movement off, status animation kept */
@media (prefers-reduced-motion: reduce) {
  :root {
    --duration-feedback: 0ms; --duration-transition: 0ms; --duration-enter: 120ms; --duration-exit: 0ms;
  }
}
```

## Design tokens (W3C format)

```json
{
  "$schema": "https://design-tokens.github.io/community-group/format/",
  "$name": "Nova",
  "core": "1.6",
  "dials": {
    "density": "Default",
    "shape": "Soft",
    "depth": "Flat",
    "contrast": "Standard"
  },
  "accent-scope": "primary actions, links and selected states",
  "surface": {
    "ground": {
      "$type": "color",
      "$value": "#fafcfe"
    },
    "raised": {
      "$type": "color",
      "$value": "#ffffff"
    },
    "card": {
      "$type": "color",
      "$value": "#ffffff"
    },
    "muted": {
      "$type": "color",
      "$value": "#f5f5f5"
    }
  },
  "ink": {
    "primary": {
      "$type": "color",
      "$value": "#0a0908"
    },
    "body": {
      "$type": "color",
      "$value": "#4a4a68"
    },
    "muted": {
      "$type": "color",
      "$value": "#6a6b6a"
    }
  },
  "line": {
    "default": {
      "$type": "color",
      "$value": "#e6e6e9"
    },
    "input": {
      "$type": "color",
      "$value": "#181d21"
    },
    "width": {
      "$type": "dimension",
      "$value": "1px"
    },
    "style": {
      "$type": "string",
      "$value": "solid 1px"
    }
  },
  "accent": {
    "$type": "color",
    "$value": "#3c4eee"
  },
  "secondary": {
    "$type": "color",
    "$value": "#7ee3ff"
  },
  "action": {
    "primary-bg": {
      "$type": "color",
      "$value": "#3c4eee"
    },
    "primary-hover": {
      "$type": "color",
      "$value": "#303cbd"
    },
    "primary-active": {
      "$type": "color",
      "$value": "#2a35a6"
    },
    "secondary-bg": {
      "$type": "color",
      "$value": "#7ee3ff"
    },
    "secondary-hover": {
      "$type": "color",
      "$value": "#6cc3db"
    },
    "secondary-active": {
      "$type": "color",
      "$value": "#60adc2"
    },
    "outline-hover": {
      "$type": "color",
      "$value": "#e7ebfc"
    },
    "ghost-hover": {
      "$type": "color",
      "$value": "#ecedef"
    },
    "focus-ring": {
      "$type": "color",
      "$value": "#3c4eee"
    }
  },
  "status": {
    "success": {
      "$type": "color",
      "$value": "#06824c"
    },
    "warning": {
      "$type": "color",
      "$value": "#a66100"
    },
    "error": {
      "$type": "color",
      "$value": "#cc3c1d"
    },
    "info": {
      "$type": "color",
      "$value": "#2f62d0"
    }
  },
  "link": {
    "default": {
      "$type": "color",
      "$value": "#3c4eee"
    },
    "visited": {
      "$type": "color",
      "$value": "#3f7280"
    }
  },
  "overlay": {
    "scrim": {
      "$type": "color",
      "$value": "rgba(10,9,8,0.48)"
    }
  },
  "inverse": {
    "surface": {
      "$type": "color",
      "$value": "#0a0908"
    },
    "ink": {
      "$type": "color",
      "$value": "#fafcfe"
    }
  },
  "size": {
    "control-sm": {
      "$type": "dimension",
      "$value": "36px"
    },
    "control-md": {
      "$type": "dimension",
      "$value": "44px"
    },
    "control-lg": {
      "$type": "dimension",
      "$value": "52px"
    },
    "control-xl": {
      "$type": "dimension",
      "$value": "60px"
    },
    "selection-sm": {
      "$type": "dimension",
      "$value": "16px"
    },
    "selection-md": {
      "$type": "dimension",
      "$value": "20px"
    },
    "selection-lg": {
      "$type": "dimension",
      "$value": "24px"
    },
    "icon-12": {
      "$type": "dimension",
      "$value": "12px"
    },
    "icon-16": {
      "$type": "dimension",
      "$value": "16px"
    },
    "icon-20": {
      "$type": "dimension",
      "$value": "20px"
    },
    "icon-24": {
      "$type": "dimension",
      "$value": "24px"
    },
    "icon-32": {
      "$type": "dimension",
      "$value": "32px"
    },
    "icon-48": {
      "$type": "dimension",
      "$value": "48px"
    },
    "avatar-24": {
      "$type": "dimension",
      "$value": "24px"
    },
    "avatar-32": {
      "$type": "dimension",
      "$value": "32px"
    },
    "avatar-40": {
      "$type": "dimension",
      "$value": "40px"
    },
    "avatar-48": {
      "$type": "dimension",
      "$value": "48px"
    },
    "avatar-64": {
      "$type": "dimension",
      "$value": "64px"
    },
    "avatar-96": {
      "$type": "dimension",
      "$value": "96px"
    }
  },
  "opacity": {
    "hairline": {
      "$type": "number",
      "$value": 0.04
    },
    "subtle": {
      "$type": "number",
      "$value": 0.08
    },
    "soft": {
      "$type": "number",
      "$value": 0.12
    },
    "muted": {
      "$type": "number",
      "$value": 0.16
    },
    "strong": {
      "$type": "number",
      "$value": 0.24
    },
    "bold": {
      "$type": "number",
      "$value": 0.32
    },
    "scrim": {
      "$type": "number",
      "$value": 0.48
    },
    "heavy": {
      "$type": "number",
      "$value": 0.64
    },
    "dense": {
      "$type": "number",
      "$value": 0.8
    }
  },
  "paragraph": {
    "tight": {
      "$type": "dimension",
      "$value": "4px"
    },
    "compact": {
      "$type": "dimension",
      "$value": "8px"
    },
    "default": {
      "$type": "dimension",
      "$value": "12px"
    },
    "reading": {
      "$type": "dimension",
      "$value": "16px"
    },
    "long-form": {
      "$type": "dimension",
      "$value": "24px"
    }
  },
  "type": {
    "family": {
      "display": {
        "$type": "fontFamily",
        "$value": [
          "Poppins"
        ]
      },
      "body": {
        "$type": "fontFamily",
        "$value": [
          "Poppins"
        ]
      },
      "mono": {
        "$type": "fontFamily",
        "$value": [
          "monospace"
        ]
      }
    },
    "weight": {
      "regular": {
        "$type": "fontWeight",
        "$value": 400
      },
      "medium": {
        "$type": "fontWeight",
        "$value": 500
      },
      "semibold": {
        "$type": "fontWeight",
        "$value": 600
      }
    },
    "size": {
      "100": {
        "$type": "dimension",
        "$value": "10px"
      },
      "200": {
        "$type": "dimension",
        "$value": "12px"
      },
      "300": {
        "$type": "dimension",
        "$value": "14px"
      },
      "400": {
        "$type": "dimension",
        "$value": "15px"
      },
      "500": {
        "$type": "dimension",
        "$value": "16px"
      },
      "600": {
        "$type": "dimension",
        "$value": "18px"
      },
      "700": {
        "$type": "dimension",
        "$value": "20px"
      },
      "800": {
        "$type": "dimension",
        "$value": "24px"
      },
      "900": {
        "$type": "dimension",
        "$value": "26px"
      },
      "1000": {
        "$type": "dimension",
        "$value": "27px"
      },
      "1100": {
        "$type": "dimension",
        "$value": "32px"
      },
      "1200": {
        "$type": "dimension",
        "$value": "33px"
      },
      "1300": {
        "$type": "dimension",
        "$value": "40px"
      },
      "1400": {
        "$type": "dimension",
        "$value": "44px"
      },
      "1500": {
        "$type": "dimension",
        "$value": "48px"
      },
      "1600": {
        "$type": "dimension",
        "$value": "64px"
      }
    },
    "line-height": {
      "100": {
        "$type": "number",
        "$value": 1.063
      },
      "200": {
        "$type": "number",
        "$value": 1.083
      },
      "300": {
        "$type": "number",
        "$value": 1.1
      },
      "400": {
        "$type": "number",
        "$value": 1.125
      },
      "500": {
        "$type": "number",
        "$value": 1.2
      },
      "600": {
        "$type": "number",
        "$value": 1.25
      },
      "700": {
        "$type": "number",
        "$value": 1.286
      },
      "800": {
        "$type": "number",
        "$value": 1.333
      },
      "900": {
        "$type": "number",
        "$value": 1.375
      },
      "1000": {
        "$type": "number",
        "$value": 1.4
      },
      "1100": {
        "$type": "number",
        "$value": 1.5
      }
    },
    "letter-spacing": {
      "normal": {
        "$type": "dimension",
        "$value": "0em"
      },
      "tight": {
        "$type": "dimension",
        "$value": "-0.02em"
      },
      "wide": {
        "$type": "dimension",
        "$value": "0.02em"
      },
      "wider": {
        "$type": "dimension",
        "$value": "0.0714em"
      },
      "widest": {
        "$type": "dimension",
        "$value": "0.0833em"
      },
      "wide-4": {
        "$type": "dimension",
        "$value": "0.1em"
      }
    },
    "role": {
      "display": {
        "$type": "typography",
        "$description": "Hero and campaign headlines, one per page",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "64px",
          "fontWeight": 500,
          "lineHeight": 1.063,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.1600",
              "fontWeight": "type.weight.medium",
              "lineHeight": "type.line-height.100",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "44px",
              "lineHeight": 1.063,
              "refs": {
                "fontSize": "type.size.1400",
                "lineHeight": "type.line-height.100"
              }
            },
            "source": "skill"
          }
        }
      },
      "heading-xl": {
        "$type": "typography",
        "$description": "Page title (h1)",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "48px",
          "fontWeight": 500,
          "lineHeight": 1.083,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.1500",
              "fontWeight": "type.weight.medium",
              "lineHeight": "type.line-height.200",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "33px",
              "lineHeight": 1.083,
              "refs": {
                "fontSize": "type.size.1200",
                "lineHeight": "type.line-height.200"
              }
            },
            "source": "skill"
          }
        }
      },
      "heading-lg": {
        "$type": "typography",
        "$description": "Section heading (h2)",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "40px",
          "fontWeight": 500,
          "lineHeight": 1.1,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.1300",
              "fontWeight": "type.weight.medium",
              "lineHeight": "type.line-height.300",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "27px",
              "lineHeight": 1.1,
              "refs": {
                "fontSize": "type.size.1000",
                "lineHeight": "type.line-height.300"
              }
            },
            "source": "skill"
          }
        }
      },
      "heading-md": {
        "$type": "typography",
        "$description": "Sub-section and card-group heading (h3)",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "32px",
          "fontWeight": 500,
          "lineHeight": 1.125,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.1100",
              "fontWeight": "type.weight.medium",
              "lineHeight": "type.line-height.400",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "26px",
              "lineHeight": 1.125,
              "refs": {
                "fontSize": "type.size.900",
                "lineHeight": "type.line-height.400"
              }
            },
            "source": "skill"
          }
        }
      },
      "heading-sm": {
        "$type": "typography",
        "$description": "Card title and small heading (h4)",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "24px",
          "fontWeight": 500,
          "lineHeight": 1.25,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.800",
              "fontWeight": "type.weight.medium",
              "lineHeight": "type.line-height.600",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "24px",
              "lineHeight": 1.25,
              "refs": {
                "fontSize": "type.size.800",
                "lineHeight": "type.line-height.600"
              }
            },
            "source": "skill"
          }
        }
      },
      "body-lg": {
        "$type": "typography",
        "$description": "Lead paragraph and intro text",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "18px",
          "fontWeight": 400,
          "lineHeight": 1.333,
          "letterSpacing": "0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.600",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.800",
              "letterSpacing": "type.letter-spacing.wide"
            },
            "mobile": {
              "fontSize": "18px",
              "lineHeight": 1.333,
              "refs": {
                "fontSize": "type.size.600",
                "lineHeight": "type.line-height.800"
              }
            },
            "source": "skill"
          }
        }
      },
      "body-md": {
        "$type": "typography",
        "$description": "Default body text and form values",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "16px",
          "fontWeight": 400,
          "lineHeight": 1.375,
          "letterSpacing": "0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.500",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.900",
              "letterSpacing": "type.letter-spacing.wide"
            },
            "mobile": {
              "fontSize": "16px",
              "lineHeight": 1.375,
              "refs": {
                "fontSize": "type.size.500",
                "lineHeight": "type.line-height.900"
              }
            },
            "source": "skill"
          }
        }
      },
      "body-sm": {
        "$type": "typography",
        "$description": "Supporting body text, table cells, help text",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "14px",
          "fontWeight": 400,
          "lineHeight": 1.286,
          "letterSpacing": "0.0714em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.300",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.700",
              "letterSpacing": "type.letter-spacing.wider"
            },
            "mobile": {
              "fontSize": "14px",
              "lineHeight": 1.286,
              "refs": {
                "fontSize": "type.size.300",
                "lineHeight": "type.line-height.700"
              }
            },
            "source": "skill"
          }
        }
      },
      "label": {
        "$type": "typography",
        "$description": "Buttons, field labels, tabs and chips",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "14px",
          "fontWeight": 600,
          "lineHeight": 1.286,
          "letterSpacing": "0em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.300",
              "fontWeight": "type.weight.semibold",
              "lineHeight": "type.line-height.700",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "14px",
              "lineHeight": 1.286,
              "refs": {
                "fontSize": "type.size.300",
                "lineHeight": "type.line-height.700"
              }
            },
            "source": "skill"
          }
        }
      },
      "caption": {
        "$type": "typography",
        "$description": "Captions, meta and timestamps",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "12px",
          "fontWeight": 400,
          "lineHeight": 1.333,
          "letterSpacing": "0.0833em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.200",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.800",
              "letterSpacing": "type.letter-spacing.widest"
            },
            "mobile": {
              "fontSize": "12px",
              "lineHeight": 1.333,
              "refs": {
                "fontSize": "type.size.200",
                "lineHeight": "type.line-height.800"
              }
            },
            "source": "skill"
          }
        }
      },
      "code": {
        "$type": "typography",
        "$description": "Code, IDs and tabular figures",
        "$value": {
          "fontFamily": [
            "monospace"
          ],
          "fontSize": "15px",
          "fontWeight": 400,
          "lineHeight": 1.5,
          "letterSpacing": "0em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.mono",
              "fontSize": "type.size.400",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.1100",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "15px",
              "lineHeight": 1.5,
              "refs": {
                "fontSize": "type.size.400",
                "lineHeight": "type.line-height.1100"
              }
            },
            "source": "derived"
          }
        }
      },
      "heading-xs": {
        "$type": "typography",
        "$description": "Smallest heading (h6)",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "20px",
          "fontWeight": 500,
          "lineHeight": 1.2,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.700",
              "fontWeight": "type.weight.medium",
              "lineHeight": "type.line-height.500",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "20px",
              "lineHeight": 1.2,
              "refs": {
                "fontSize": "type.size.700",
                "lineHeight": "type.line-height.500"
              }
            },
            "source": "skill"
          }
        }
      },
      "pre-title": {
        "$type": "typography",
        "$description": "Eyebrow above a heading",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "12px",
          "fontWeight": 600,
          "lineHeight": 1.5,
          "letterSpacing": "0em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.200",
              "fontWeight": "type.weight.semibold",
              "lineHeight": "type.line-height.1100",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "12px",
              "lineHeight": 1.5,
              "refs": {
                "fontSize": "type.size.200",
                "lineHeight": "type.line-height.1100"
              }
            },
            "textTransform": "uppercase",
            "source": "skill"
          }
        }
      },
      "button-caps": {
        "$type": "typography",
        "$description": "Uppercase button label",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "16px",
          "fontWeight": 600,
          "lineHeight": 1.25,
          "letterSpacing": "0em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.500",
              "fontWeight": "type.weight.semibold",
              "lineHeight": "type.line-height.600",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "16px",
              "lineHeight": 1.25,
              "refs": {
                "fontSize": "type.size.500",
                "lineHeight": "type.line-height.600"
              }
            },
            "textTransform": "uppercase",
            "source": "skill"
          }
        }
      },
      "body-xs": {
        "$type": "typography",
        "$description": "Tiny legal and meta text",
        "$value": {
          "fontFamily": [
            "Poppins"
          ],
          "fontSize": "10px",
          "fontWeight": 400,
          "lineHeight": 1.4,
          "letterSpacing": "0.1em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.100",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.1000",
              "letterSpacing": "type.letter-spacing.wide-4"
            },
            "mobile": {
              "fontSize": "10px",
              "lineHeight": 1.4,
              "refs": {
                "fontSize": "type.size.100",
                "lineHeight": "type.line-height.1000"
              }
            },
            "source": "skill"
          }
        }
      }
    }
  },
  "space": {
    "0": {
      "$type": "dimension",
      "$value": "0px"
    },
    "1": {
      "$type": "dimension",
      "$value": "4px"
    },
    "2": {
      "$type": "dimension",
      "$value": "8px"
    },
    "3": {
      "$type": "dimension",
      "$value": "12px"
    },
    "4": {
      "$type": "dimension",
      "$value": "16px"
    },
    "5": {
      "$type": "dimension",
      "$value": "20px"
    },
    "6": {
      "$type": "dimension",
      "$value": "24px"
    },
    "8": {
      "$type": "dimension",
      "$value": "32px"
    },
    "10": {
      "$type": "dimension",
      "$value": "40px"
    },
    "12": {
      "$type": "dimension",
      "$value": "48px"
    },
    "16": {
      "$type": "dimension",
      "$value": "64px"
    },
    "20": {
      "$type": "dimension",
      "$value": "80px"
    },
    "24": {
      "$type": "dimension",
      "$value": "96px"
    },
    "32": {
      "$type": "dimension",
      "$value": "128px"
    },
    "40": {
      "$type": "dimension",
      "$value": "160px"
    },
    "inset": {
      "xs": {
        "$type": "dimension",
        "$value": "4px",
        "$description": "Inside chips, tags and tight controls",
        "$extensions": {
          "celestial": {
            "ref": "space.1",
            "density": {
              "compact": "4px",
              "default": "4px",
              "comfortable": "4px"
            }
          }
        }
      },
      "sm": {
        "$type": "dimension",
        "$value": "8px",
        "$description": "Inside buttons and inputs (vertical), list rows",
        "$extensions": {
          "celestial": {
            "ref": "space.2",
            "density": {
              "compact": "8px",
              "default": "8px",
              "comfortable": "12px"
            }
          }
        }
      },
      "md": {
        "$type": "dimension",
        "$value": "24px",
        "$description": "Inside buttons and inputs (horizontal), small cards",
        "$extensions": {
          "celestial": {
            "ref": "space.6",
            "density": {
              "compact": "12px",
              "default": "24px",
              "comfortable": "16px"
            }
          }
        }
      },
      "lg": {
        "$type": "dimension",
        "$value": "20px",
        "$description": "Inside cards and panels",
        "$extensions": {
          "celestial": {
            "ref": "space.5",
            "density": {
              "compact": "16px",
              "default": "20px",
              "comfortable": "24px"
            }
          }
        }
      },
      "xl": {
        "$type": "dimension",
        "$value": "32px",
        "$description": "Inside dialogs, sheets and hero panels",
        "$extensions": {
          "celestial": {
            "ref": "space.8",
            "density": {
              "compact": "24px",
              "default": "32px",
              "comfortable": "32px"
            }
          }
        }
      }
    },
    "stack": {
      "xs": {
        "$type": "dimension",
        "$value": "4px",
        "$description": "Label to its field, icon to its caption",
        "$extensions": {
          "celestial": {
            "ref": "space.1",
            "density": {
              "compact": "4px",
              "default": "4px",
              "comfortable": "8px"
            }
          }
        }
      },
      "sm": {
        "$type": "dimension",
        "$value": "8px",
        "$description": "Between related lines and list items",
        "$extensions": {
          "celestial": {
            "ref": "space.2",
            "density": {
              "compact": "8px",
              "default": "8px",
              "comfortable": "12px"
            }
          }
        }
      },
      "md": {
        "$type": "dimension",
        "$value": "16px",
        "$description": "Between form fields and paragraphs",
        "$extensions": {
          "celestial": {
            "ref": "space.4",
            "density": {
              "compact": "12px",
              "default": "16px",
              "comfortable": "16px"
            }
          }
        }
      },
      "lg": {
        "$type": "dimension",
        "$value": "24px",
        "$description": "Between groups inside a section",
        "$extensions": {
          "celestial": {
            "ref": "space.6",
            "density": {
              "compact": "20px",
              "default": "24px",
              "comfortable": "32px"
            }
          }
        }
      },
      "xl": {
        "$type": "dimension",
        "$value": "40px",
        "$description": "Between a heading block and its content",
        "$extensions": {
          "celestial": {
            "ref": "space.10",
            "density": {
              "compact": "32px",
              "default": "40px",
              "comfortable": "48px"
            }
          }
        }
      }
    },
    "inline": {
      "xs": {
        "$type": "dimension",
        "$value": "4px",
        "$description": "Icon to its label",
        "$extensions": {
          "celestial": {
            "ref": "space.1",
            "density": {
              "compact": "4px",
              "default": "4px",
              "comfortable": "4px"
            }
          }
        }
      },
      "sm": {
        "$type": "dimension",
        "$value": "8px",
        "$description": "Between chips, tags and inline actions",
        "$extensions": {
          "celestial": {
            "ref": "space.2",
            "density": {
              "compact": "8px",
              "default": "8px",
              "comfortable": "8px"
            }
          }
        }
      },
      "md": {
        "$type": "dimension",
        "$value": "12px",
        "$description": "Between buttons in a group",
        "$extensions": {
          "celestial": {
            "ref": "space.3",
            "density": {
              "compact": "12px",
              "default": "12px",
              "comfortable": "16px"
            }
          }
        }
      },
      "lg": {
        "$type": "dimension",
        "$value": "16px",
        "$description": "Between columns of a toolbar or header",
        "$extensions": {
          "celestial": {
            "ref": "space.4",
            "density": {
              "compact": "16px",
              "default": "16px",
              "comfortable": "24px"
            }
          }
        }
      }
    },
    "section": {
      "$type": "dimension",
      "$value": "80px",
      "$description": "Between page sections",
      "$extensions": {
        "celestial": {
          "ref": "space.20",
          "density": {
            "compact": "64px",
            "default": "80px",
            "comfortable": "96px"
          }
        }
      }
    }
  },
  "radius": {
    "0": {
      "$type": "dimension",
      "$value": "0px"
    },
    "2": {
      "$type": "dimension",
      "$value": "2px"
    },
    "4": {
      "$type": "dimension",
      "$value": "4px"
    },
    "6": {
      "$type": "dimension",
      "$value": "6px"
    },
    "7": {
      "$type": "dimension",
      "$value": "7px"
    },
    "8": {
      "$type": "dimension",
      "$value": "8px"
    },
    "12": {
      "$type": "dimension",
      "$value": "12px"
    },
    "14": {
      "$type": "dimension",
      "$value": "14px"
    },
    "16": {
      "$type": "dimension",
      "$value": "16px"
    },
    "24": {
      "$type": "dimension",
      "$value": "24px"
    },
    "full": {
      "$type": "dimension",
      "$value": "9999px"
    },
    "control": {
      "$type": "dimension",
      "$value": "7px",
      "$description": "Buttons, toggles and other pressable controls",
      "$extensions": {
        "celestial": {
          "ref": "radius.7"
        }
      }
    },
    "field": {
      "$type": "dimension",
      "$value": "8px",
      "$description": "Inputs, selects and text areas",
      "$extensions": {
        "celestial": {
          "ref": "radius.8"
        }
      }
    },
    "badge": {
      "$type": "dimension",
      "$value": "6px",
      "$description": "Badges, tags and chips",
      "$extensions": {
        "celestial": {
          "ref": "radius.6"
        }
      }
    },
    "box": {
      "$type": "dimension",
      "$value": "8px",
      "$description": "Alerts, toasts, tooltips and other small boxes of text",
      "$extensions": {
        "celestial": {
          "ref": "radius.8"
        }
      }
    },
    "surface": {
      "$type": "dimension",
      "$value": "8px",
      "$description": "Cards, panels and tiles",
      "$extensions": {
        "celestial": {
          "ref": "radius.8"
        }
      }
    },
    "overlay": {
      "$type": "dimension",
      "$value": "8px",
      "$description": "Dialogs, sheets and drawers",
      "$extensions": {
        "celestial": {
          "ref": "radius.8"
        }
      }
    },
    "popover": {
      "$type": "dimension",
      "$value": "8px",
      "$description": "Menus, popovers and dropdown lists",
      "$extensions": {
        "celestial": {
          "ref": "radius.8"
        }
      }
    },
    "nested": {
      "$type": "dimension",
      "$value": "2px",
      "$description": "An element inside a surface: the surface radius minus its padding step, never larger than its parent",
      "$extensions": {
        "celestial": {
          "ref": "radius.2"
        }
      }
    },
    "round": {
      "$type": "dimension",
      "$value": "9999px",
      "$description": "Avatars, pills and round icon buttons",
      "$extensions": {
        "celestial": {
          "ref": "radius.full"
        }
      }
    }
  },
  "border": {
    "width": {
      "0": {
        "$type": "dimension",
        "$value": "0px"
      },
      "1": {
        "$type": "dimension",
        "$value": "1px"
      },
      "2": {
        "$type": "dimension",
        "$value": "2px"
      },
      "0-5": {
        "$type": "dimension",
        "$value": "0.5px"
      },
      "1-5": {
        "$type": "dimension",
        "$value": "1.5px"
      }
    },
    "divider": {
      "$type": "border",
      "$description": "Decorative: rules between rows and sections",
      "$value": {
        "color": "#e6e6e9",
        "width": "1px",
        "style": "solid"
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "width": "border.width.1"
          }
        }
      }
    },
    "surface": {
      "$type": "border",
      "$description": "Decorative: the edge of cards and panels",
      "$value": {
        "color": "#e6e6e9",
        "width": "0px",
        "style": "solid"
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "width": "border.width.0"
          }
        }
      }
    },
    "field": {
      "$type": "border",
      "$description": "Functional: inputs, checkboxes and radios (3:1 against the page)",
      "$value": {
        "color": "#181d21",
        "width": "1px",
        "style": "solid"
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "width": "border.width.1"
          }
        }
      }
    },
    "selected": {
      "$type": "border",
      "$description": "Functional: the selected item, tab or tile",
      "$value": {
        "color": "#3c4eee",
        "width": "2px",
        "style": "solid"
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "width": "border.width.2"
          }
        }
      }
    },
    "error": {
      "$type": "border",
      "$description": "Functional: a field with an error, always with a message",
      "$value": {
        "color": "#cc3c1d",
        "width": "2px",
        "style": "solid"
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "width": "border.width.2"
          }
        }
      }
    },
    "focus": {
      "$type": "border",
      "$description": "Functional: the focus ring, offset 2px, on every interactive element",
      "$value": {
        "color": "#3c4eee",
        "width": "2px",
        "style": "solid"
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "width": "border.width.2"
          }
        }
      }
    }
  },
  "shadow": {
    "0": {
      "$type": "shadow",
      "$value": "none"
    },
    "1": {
      "$type": "shadow",
      "$value": "0 8px 24px -6px rgba(0,0,0,.18)"
    },
    "2": {
      "$type": "shadow",
      "$value": "0 12px 32px -8px rgba(0,0,0,.22)"
    }
  },
  "z": {
    "base": {
      "$type": "number",
      "$value": 0
    },
    "sticky": {
      "$type": "number",
      "$value": 100
    },
    "dropdown": {
      "$type": "number",
      "$value": 200
    },
    "overlay": {
      "$type": "number",
      "$value": 300
    },
    "modal": {
      "$type": "number",
      "$value": 400
    },
    "toast": {
      "$type": "number",
      "$value": 500
    }
  },
  "motion": {
    "duration": {
      "micro": {
        "$type": "duration",
        "$value": "120ms"
      },
      "standard": {
        "$type": "duration",
        "$value": "200ms"
      },
      "enter": {
        "$type": "duration",
        "$value": "320ms"
      },
      "loading": {
        "$type": "duration",
        "$value": "800ms"
      }
    },
    "easing": {
      "standard": {
        "$type": "cubicBezier",
        "$value": [
          0.2,
          0,
          0,
          1
        ]
      },
      "enter": {
        "$type": "cubicBezier",
        "$value": [
          0,
          0,
          0.2,
          1
        ]
      },
      "exit": {
        "$type": "cubicBezier",
        "$value": [
          0.4,
          0,
          1,
          1
        ]
      },
      "linear": {
        "$type": "cubicBezier",
        "$value": [
          0,
          0,
          1,
          1
        ]
      }
    },
    "feedback": {
      "$type": "transition",
      "$description": "Hover, press, toggle and focus changes",
      "$value": {
        "duration": "120ms",
        "delay": "0ms",
        "timingFunction": [
          0.2,
          0,
          0,
          1
        ]
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "duration": "motion.duration.micro",
            "timingFunction": "motion.easing.standard"
          },
          "reducedMotion": "instant"
        }
      }
    },
    "transition": {
      "$type": "transition",
      "$description": "Expanding, revealing, switching tabs and moving within a page",
      "$value": {
        "duration": "200ms",
        "delay": "0ms",
        "timingFunction": [
          0.2,
          0,
          0,
          1
        ]
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "duration": "motion.duration.standard",
            "timingFunction": "motion.easing.standard"
          },
          "reducedMotion": "instant"
        }
      }
    },
    "enter": {
      "$type": "transition",
      "$description": "Dialogs, drawers, toasts and pages arriving",
      "$value": {
        "duration": "320ms",
        "delay": "0ms",
        "timingFunction": [
          0,
          0,
          0.2,
          1
        ]
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "duration": "motion.duration.enter",
            "timingFunction": "motion.easing.enter"
          },
          "reducedMotion": "a short fade, no movement"
        }
      }
    },
    "exit": {
      "$type": "transition",
      "$description": "Dialogs, drawers and toasts leaving",
      "$value": {
        "duration": "200ms",
        "delay": "0ms",
        "timingFunction": [
          0.4,
          0,
          1,
          1
        ]
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "duration": "motion.duration.standard",
            "timingFunction": "motion.easing.exit"
          },
          "reducedMotion": "instant"
        }
      }
    },
    "loading": {
      "$type": "transition",
      "$description": "Spinners and progress that loop while work is under way",
      "$value": {
        "duration": "800ms",
        "delay": "0ms",
        "timingFunction": [
          0,
          0,
          1,
          1
        ]
      },
      "$extensions": {
        "celestial": {
          "refs": {
            "duration": "motion.duration.loading",
            "timingFunction": "motion.easing.linear"
          },
          "reducedMotion": "kept, as it reports status"
        }
      }
    }
  },
  "color": {
    "brand": {
      "50": {
        "$type": "color",
        "$value": "#eff1fe"
      },
      "100": {
        "$type": "color",
        "$value": "#e0e3fc"
      },
      "200": {
        "$type": "color",
        "$value": "#c1c6fa"
      },
      "300": {
        "$type": "color",
        "$value": "#9aa3f6"
      },
      "400": {
        "$type": "color",
        "$value": "#6b78f2"
      },
      "500": {
        "$type": "color",
        "$value": "#3c4eee"
      },
      "600": {
        "$type": "color",
        "$value": "#3443cd"
      },
      "700": {
        "$type": "color",
        "$value": "#2a37a7"
      },
      "800": {
        "$type": "color",
        "$value": "#202a81"
      },
      "900": {
        "$type": "color",
        "$value": "#171e5a"
      },
      "950": {
        "$type": "color",
        "$value": "#0e1339"
      }
    },
    "secondary": {
      "50": {
        "$type": "color",
        "$value": "#f5fdff"
      },
      "100": {
        "$type": "color",
        "$value": "#eafbff"
      },
      "200": {
        "$type": "color",
        "$value": "#d6f6ff"
      },
      "300": {
        "$type": "color",
        "$value": "#bcf0ff"
      },
      "400": {
        "$type": "color",
        "$value": "#9deaff"
      },
      "500": {
        "$type": "color",
        "$value": "#7ee3ff"
      },
      "600": {
        "$type": "color",
        "$value": "#6cc3db"
      },
      "700": {
        "$type": "color",
        "$value": "#589fb3"
      },
      "800": {
        "$type": "color",
        "$value": "#447b8a"
      },
      "900": {
        "$type": "color",
        "$value": "#305661"
      },
      "950": {
        "$type": "color",
        "$value": "#1e363d"
      }
    },
    "neutral": {
      "50": {
        "$type": "color",
        "$value": "#f5f5f5"
      },
      "100": {
        "$type": "color",
        "$value": "#ebebeb"
      },
      "200": {
        "$type": "color",
        "$value": "#d7d7d7"
      },
      "300": {
        "$type": "color",
        "$value": "#bebfbf"
      },
      "400": {
        "$type": "color",
        "$value": "#a0a1a1"
      },
      "500": {
        "$type": "color",
        "$value": "#828383"
      },
      "600": {
        "$type": "color",
        "$value": "#707171"
      },
      "700": {
        "$type": "color",
        "$value": "#5b5c5c"
      },
      "800": {
        "$type": "color",
        "$value": "#464747"
      },
      "900": {
        "$type": "color",
        "$value": "#313232"
      },
      "950": {
        "$type": "color",
        "$value": "#1f1f1f"
      }
    },
    "success": {
      "50": {
        "$type": "color",
        "$value": "#ebf5f1"
      },
      "100": {
        "$type": "color",
        "$value": "#d7ebe2"
      },
      "200": {
        "$type": "color",
        "$value": "#afd7c6"
      },
      "300": {
        "$type": "color",
        "$value": "#7ebea2"
      },
      "400": {
        "$type": "color",
        "$value": "#42a077"
      },
      "500": {
        "$type": "color",
        "$value": "#06824c"
      },
      "600": {
        "$type": "color",
        "$value": "#057041"
      },
      "700": {
        "$type": "color",
        "$value": "#045b35"
      },
      "800": {
        "$type": "color",
        "$value": "#034629"
      },
      "900": {
        "$type": "color",
        "$value": "#02311d"
      },
      "950": {
        "$type": "color",
        "$value": "#011f12"
      }
    },
    "warning": {
      "50": {
        "$type": "color",
        "$value": "#f8f2eb"
      },
      "100": {
        "$type": "color",
        "$value": "#f1e6d6"
      },
      "200": {
        "$type": "color",
        "$value": "#e3ccad"
      },
      "300": {
        "$type": "color",
        "$value": "#d1ad7a"
      },
      "400": {
        "$type": "color",
        "$value": "#bb873d"
      },
      "500": {
        "$type": "color",
        "$value": "#a66100"
      },
      "600": {
        "$type": "color",
        "$value": "#8f5300"
      },
      "700": {
        "$type": "color",
        "$value": "#744400"
      },
      "800": {
        "$type": "color",
        "$value": "#5a3400"
      },
      "900": {
        "$type": "color",
        "$value": "#3f2500"
      },
      "950": {
        "$type": "color",
        "$value": "#281700"
      }
    },
    "error": {
      "50": {
        "$type": "color",
        "$value": "#fbefed"
      },
      "100": {
        "$type": "color",
        "$value": "#f7e0db"
      },
      "200": {
        "$type": "color",
        "$value": "#efc1b7"
      },
      "300": {
        "$type": "color",
        "$value": "#e49a89"
      },
      "400": {
        "$type": "color",
        "$value": "#d86b53"
      },
      "500": {
        "$type": "color",
        "$value": "#cc3c1d"
      },
      "600": {
        "$type": "color",
        "$value": "#af3419"
      },
      "700": {
        "$type": "color",
        "$value": "#8f2a14"
      },
      "800": {
        "$type": "color",
        "$value": "#6e2010"
      },
      "900": {
        "$type": "color",
        "$value": "#4e170b"
      },
      "950": {
        "$type": "color",
        "$value": "#310e07"
      }
    }
  },
  "state": {
    "hover": {
      "$type": "color",
      "$value": "#ecedef",
      "$description": "Fill behind a hovered row, ghost button or menu item"
    },
    "pressed": {
      "$type": "color",
      "$value": "#e2e4e5",
      "$description": "Fill behind a pressed row, ghost button or menu item"
    },
    "selected": {
      "$type": "color",
      "$value": "#dfe4fc",
      "$description": "Fill behind the selected row, tab, chip or tile"
    },
    "on-selected": {
      "$type": "color",
      "$value": "#3c4eee",
      "$description": "Text and icons on the selected fill"
    },
    "focus": {
      "$type": "color",
      "$value": "#3c4eee",
      "$description": "The focus ring"
    },
    "focus-soft": {
      "$type": "color",
      "$value": "#d0d6fa",
      "$description": "A soft halo around focused fields"
    },
    "disabled-opacity": {
      "$type": "number",
      "$value": 0.45,
      "$description": "Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast"
    }
  },
  "breakpoint": {
    "mobile": {
      "$type": "dimension",
      "$value": "0px"
    },
    "tablet": {
      "$type": "dimension",
      "$value": "640px"
    },
    "desktop": {
      "$type": "dimension",
      "$value": "1024px"
    },
    "wide": {
      "$type": "dimension",
      "$value": "1440px"
    }
  },
  "layout": {
    "container": {
      "$type": "dimension",
      "$value": "1280px",
      "$description": "The widest the page content grows; centred, with the margin either side"
    },
    "reading": {
      "$type": "dimension",
      "$value": "68ch",
      "$description": "The widest a column of running text grows"
    },
    "columns": {
      "$type": "number",
      "$value": 12,
      "$description": "Columns in the page grid",
      "$extensions": {
        "celestial": {
          "breakpoints": {
            "mobile": 4,
            "tablet": 8,
            "desktop": 12,
            "wide": 12
          }
        }
      }
    },
    "gutter": {
      "$type": "dimension",
      "$value": "24px",
      "$description": "Space between grid columns",
      "$extensions": {
        "celestial": {
          "breakpoints": {
            "mobile": "16px",
            "tablet": "24px",
            "desktop": "24px",
            "wide": "32px"
          }
        }
      }
    },
    "margin": {
      "$type": "dimension",
      "$value": "32px",
      "$description": "Space between the content and the screen edge",
      "$extensions": {
        "celestial": {
          "breakpoints": {
            "mobile": "16px",
            "tablet": "32px",
            "desktop": "32px",
            "wide": "32px"
          }
        }
      }
    }
  },
  "font": {
    "display": {
      "$type": "fontFamily",
      "$value": [
        "Poppins"
      ]
    },
    "body": {
      "$type": "fontFamily",
      "$value": [
        "Poppins"
      ]
    },
    "mono": {
      "$type": "fontFamily",
      "$value": [
        "monospace"
      ]
    },
    "weight-display": {
      "$type": "fontWeight",
      "$value": 500
    },
    "tracking-display": {
      "$type": "dimension",
      "$value": "-.01em"
    },
    "case-label": {
      "$type": "string",
      "$value": "Sentence case"
    }
  },
  "control": {
    "height": {
      "$type": "dimension",
      "$value": "44px",
      "$extensions": {
        "celestial": {
          "core-step": "control.44"
        }
      }
    },
    "radius": {
      "$type": "dimension",
      "$value": "8px",
      "$extensions": {
        "celestial": {
          "core-step": "radius.8"
        }
      }
    }
  },
  "card": {
    "radius": {
      "$type": "dimension",
      "$value": "8px",
      "$extensions": {
        "celestial": {
          "core-step": "radius.8"
        }
      }
    },
    "padding": {
      "$type": "dimension",
      "$value": "20px"
    },
    "shadow": {
      "$type": "shadow",
      "$value": "none"
    }
  },
  "elevation": {
    "mode": {
      "$type": "string",
      "$value": "Background step"
    },
    "surface": {
      "$type": "shadow",
      "$description": "The page and flat sections",
      "$value": "none",
      "$extensions": {
        "celestial": {
          "ref": "shadow.0",
          "zIndex": 0
        }
      }
    },
    "card": {
      "$type": "shadow",
      "$description": "Cards and tiles; separated by a 1px #e6e6e9 border or a tone step",
      "$value": "none",
      "$extensions": {
        "celestial": {
          "ref": "shadow.0",
          "zIndex": 0
        }
      }
    },
    "raised": {
      "$type": "shadow",
      "$description": "Hovered or dragged cards, sticky headers; separated by a 1px #e6e6e9 border or a tone step",
      "$value": "none",
      "$extensions": {
        "celestial": {
          "ref": "shadow.0",
          "zIndex": 100
        }
      }
    },
    "overlay": {
      "$type": "shadow",
      "$description": "Menus, popovers and tooltips",
      "$value": "0 8px 24px -6px rgba(0,0,0,.18)",
      "$extensions": {
        "celestial": {
          "ref": "shadow.1",
          "zIndex": 200
        }
      }
    },
    "modal": {
      "$type": "shadow",
      "$description": "Dialogs, sheets and drawers, above a scrim",
      "$value": "0 12px 32px -8px rgba(0,0,0,.22)",
      "$extensions": {
        "celestial": {
          "ref": "shadow.2",
          "zIndex": 400
        }
      }
    },
    "toast": {
      "$type": "shadow",
      "$description": "Toasts and snackbars, above everything",
      "$value": "0 8px 24px -6px rgba(0,0,0,.18)",
      "$extensions": {
        "celestial": {
          "ref": "shadow.1",
          "zIndex": 500
        }
      }
    }
  },
  "icons": {
    "set": {
      "$type": "string",
      "$value": "lucide"
    }
  },
  "modes": {
    "dark": {
      "source": {
        "$type": "string",
        "$value": "drafted"
      },
      "surface": {
        "ground": {
          "$type": "color",
          "$value": "#0d0f14"
        },
        "card": {
          "$type": "color",
          "$value": "#161920"
        },
        "muted": {
          "$type": "color",
          "$value": "#1e222b"
        }
      },
      "ink": {
        "primary": {
          "$type": "color",
          "$value": "#f2f4f8"
        },
        "body": {
          "$type": "color",
          "$value": "#d5d8e2"
        },
        "muted": {
          "$type": "color",
          "$value": "#a2a6b4"
        }
      },
      "line": {
        "default": {
          "$type": "color",
          "$value": "#2a2e3a"
        },
        "input": {
          "$type": "color",
          "$value": "#6c7182"
        }
      },
      "accent": {
        "$type": "color",
        "$value": "#8793ff"
      },
      "secondary": {
        "$type": "color",
        "$value": "#7ee3ff"
      },
      "action": {
        "primary-bg": {
          "$type": "color",
          "$value": "#4f60f5"
        },
        "primary-hover": {
          "$type": "color",
          "$value": "#5968de"
        },
        "primary-active": {
          "$type": "color",
          "$value": "#4e5cc3"
        },
        "primary-label": {
          "$type": "color",
          "$value": "#ffffff"
        },
        "outline-hover": {
          "$type": "color",
          "$value": "#191c2c"
        },
        "ghost-hover": {
          "$type": "color",
          "$value": "#24262b"
        },
        "focus-ring": {
          "$type": "color",
          "$value": "#8793ff"
        }
      },
      "status": {
        "success": {
          "$type": "color",
          "$value": "#45c98b"
        },
        "warning": {
          "$type": "color",
          "$value": "#e8a94a"
        },
        "error": {
          "$type": "color",
          "$value": "#f27a5e"
        }
      },
      "link": {
        "default": {
          "$type": "color",
          "$value": "#8d98ff"
        }
      },
      "state": {
        "hover": {
          "$type": "color",
          "$value": "#24262b"
        },
        "pressed": {
          "$type": "color",
          "$value": "#323438"
        },
        "selected": {
          "$type": "color",
          "$value": "#2f3456"
        },
        "on-selected": {
          "$type": "color",
          "$value": "#8d98ff"
        }
      },
      "elevation": {
        "$type": "string",
        "$value": "On dark, lift with a lighter surface step, not a darker shadow"
      },
      "$extensions": {
        "celestial": {
          "contrastFailures": 0
        }
      }
    }
  },
  "overrides": [
    {
      "token": "radius-control",
      "value": "7px",
      "reason": "Nova buttons use a 7px corner between the 6px and 8px core steps; inputs and cards use 8px"
    },
    {
      "token": "letter-spacing-body",
      "value": "0.02em–0.07em",
      "reason": "Body and small text are tracked open (+1–2px), headings tight (−2px)"
    },
    {
      "token": "control-height",
      "value": "48px inputs, 52px large buttons",
      "reason": "From the Nova design file: touch-first forms use 48px fields and 52px large buttons; 32 / 44px stay on the ladder"
    }
  ]
}
```

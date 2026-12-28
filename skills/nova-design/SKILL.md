---
name: nova-design
description: "Design-system skill for Nova, the HAI Automation Platform: Poppins everywhere (headings 500 with −2% tracking, body 400 tracked open), a near-white #FAFCFE canvas with white cards, Nova Primary Blue #3C4EEE for primary actions and links, Secondary Sky Blue #7EE3FF for secondary actions, #0A0908 ink, #E6E6E9 hairlines, 7px buttons, 8px inputs and cards, Lucide-style line icons, and a white asterisk-star wordmark on black. Use for any Nova-branded product UI, marketing page, doc, deck or graphic. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  core: "2.2"
  dials: "{ density: default, shape: soft, depth: flat, contrast: standard }"
  accent-scope: "primary actions, links and selected states"
  icons: "lucide"
  overrides: "radius-control = 7px — Nova buttons use a 7px corner between the 6px and 8px core steps; inputs and cards use 8px; letter-spacing-body = 0.02em–0.07em — Body and small text are tracked open (+1–2px), headings tight (−2%, −0.02em); control-height = 48px inputs, 52px large buttons — From the Nova design file: touch-first forms use 48px fields and 52px large buttons; 32 / 44px stay on the ladder; control-sm = 32px — Nova small buttons and icon buttons are 32px, below the 36px core step; they keep a 44px hit area; disabled-opacity = 0.4 — Nova disables controls at 40% opacity, a step lighter than the core 45%; radius-button = 7px — Matches the reference: buttons use 7px corners; control-height-field = 48px — Matches the reference: fields are 48px tall; type-tiny = 10px — Nova’s type ladder ends at a 10px Tiny style for chart labels and legends only; body text, labels and controls stay at 12px and above"
---

# Nova — Design System Skill

Nova is the visual language of the HAI Automation Platform: a calm, technical product where people set up and supervise automations and AI agents. The look is clean and confident — a near-white canvas, white cards, black type set in Poppins, and one saturated blue that marks every primary action. A bright sky blue is the secondary colour, used for secondary buttons, chips and highlights, never for body text.

The values in this skill are read from the Nova Figma design system (Logo, Color Scheme, Typography and Components frames) and checked against Nova’s published website, stateofaidesign.com, the reference listed below. Where a value was in neither it is marked as derived.

---

## Where these values come from
- **From the references:** exact colours, fonts, corner radii, sizes and the main button are taken from the website https://stateofaidesign.com/.
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v2.2:** spacing, grid, motion and the accessibility minimums.
- **Off the core ladders:** 8 values (listed under `overrides` in the frontmatter, each with its reason).

## Brand Personality

| Trait | Expression |
|---|---|
| **Precise** | Poppins Medium headings tracked −2% (−0.02em), tight 1.1 line height, a strict type ladder from 64px to 10px. |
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
  --nova-medium-grey:         #6B6B71;  /* placeholder and helper text — 5.3:1 on white, readable at every size */
  --nova-text-body:           #4A4A68;  /* long-form body copy */

  /* Brand */
  --nova-primary-blue:        #3C4EEE;  /* primary buttons, links, selected states */
  --nova-primary-blue-200:    #303CBD;  /* hover */
  --nova-primary-blue-400:    #232C8C;  /* pressed; label on sky-blue and outline buttons */
  --nova-sky-blue:            #7EE3FF;  /* secondary button fill, highlights */
  --nova-sky-blue-200:        #5AC8FA;
  --nova-sky-blue-400:        #3D9AC5;
  --nova-light-green:         #8FFFB1;  /* positive highlight */
  --nova-light-green-200:     #6FE392;
  --nova-light-green-400:     #42A260;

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

Everything else follows Celestial core v2.2.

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

### Stepper
A progress stepper for multi-step flows such as setting up an automation (Trigger → Conditions → Actions → Review). Two forms: a horizontal bar across a full-width card, and a compact vertical list (about 280px) for side panels.
- **Steps:** a 28px circle (24px compact) with the step number, a label in weight 600 and an optional one-line description in muted text. Steps sit in an ordered list with an `aria-label` naming the flow.
- **Completed:** brand-filled circle with a check mark and `aria-label="Completed"`; the connector after it fills in the brand colour.
- **Current:** brand-soft fill with a 2px brand ring, the label in brand text, and `aria-current="step"` on the step; a "Step 3 of 4" badge repeats the position in words.
- **Upcoming:** surface fill, 1px strong border, muted number and label; connectors stay the hairline colour.
- **Error:** a 2px error ring with "!", the label and a short fix ("Add at least one rule") in the error colour, `aria-label="Error"` — never colour alone.
- **Hover:** a completed step can be revisited; it takes the hover fill behind its label.
- **Actions:** Back (ghost) and Next (primary) below a hairline divider; Next is disabled (opacity .45) until the current step is valid.

## Layout

Product-led: a near-white canvas, white cards on a `#F5F5F5` band for grouped content, a 12-column grid with 24px gutters, and generous 48–64px section spacing. Marketing pages open with a black hero carrying the white wordmark and a single Heading 1, then light sections with cards. Keep one primary blue action per view.

---

## Signature patterns

- **Automation card** — 24px line icon, Heading 6 title, two-line description, outline "Button label →", icon button and link: the standard way to present an automation or capability.
- **Black hero with star** — `#0A0908` panel, white wordmark, thin grey rules radiating from the asterisk star, Heading 1 in white.
- **Chip categories** — pastel chip colours tag automations by type (blue, cyan, pink, orange, teal, purple, cool grey).
- **Labelled form field** — Body Medium Bold label, 48px field with inner shadow, helper text below; error and success swap only the border and helper colour.
- **Step-by-step setup** — the Stepper above one card per step (step count, a question, fields with inline errors) and a "So far" panel listing finished steps with Edit links; Back, Save draft and Next in the footer. Next names the following step; an error keeps you on the step and says what to fix.

---

## Do / Don't

- Do use `#3C4EEE` for one primary action per view. Don't put white text on sky blue.
- Do track headings −2% (−0.02em) and body +1–2px. Don't set body copy in Work Sans except the bold and subtitle styles.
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
Two brand colours balance every Nova output. **Primary** `#3c4eee` — the primary action, outline buttons (border `#3c4eee`, label `#232c8c`), the logo and the key figure. **Secondary** `#7ee3ff` — the secondary button (`#7ee3ff` fill, `#232c8c` label), secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#3f7280` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#3c4eee` → hover `#303cbd` → active `#232c8c`; secondary `#7ee3ff` → `#6cc3db` → `#60adc2`; outline fill → `#e7ebfc` → `#dce0fb`; ghost → `#ecedef` → `#e2e4e5`. Focus-visible is a 2px `#3c4eee` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

## Named colours
Nova's colours beyond the role palette, by group. Use each only for its job: a **fill** carries ink text, **text** reads at 4.5:1, **graphic** and **chart** colours reach 3:1 against the page, **decorative** colours never carry meaning. In code use the variable (`var(--mk-named-<name>)`, Tailwind `bg-<name>`) or the token (`named.<name>` in `tokens.json`), never the hex, so dark mode follows.

### Table and hover
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `nova-extra-light-grey` | `#f8f8f8` | `#484a50` | fill | table stripe and hover fill |

### Sky blue ramp
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `nova-sky-blue-200` | `#5ac8fa` | `#30627b` | decorative | sky blue ramp — illustrations only, not for data |
| `nova-sky-blue-400` | `#3d9ac5` | `#3d9ac5` | chart | sky blue ramp — chart series (3:1 on the page) |

### Green ramp
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `nova-light-green-200` | `#6fe392` | `#396e4d` | decorative | green ramp — illustrations only, not for data |
| `nova-light-green-400` | `#42a260` | `#42a260` | chart | green ramp — chart series (3:1 on the page) |

### Chip fills
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `nova-chip-cyan` | `#c5eef9` | `#3d4850` | fill | chip fill — with ink text |
| `nova-chip-pink` | `#fad8f3` | `#48434e` | fill | chip fill — with ink text |
| `nova-chip-orange` | `#f8e3ca` | `#484545` | fill | chip fill — with ink text |
| `nova-chip-teal` | `#9ef0f0` | `#34484e` | fill | chip fill — with ink text |
| `nova-chip-purple` | `#e8daff` | `#444351` | fill | chip fill — with ink text |
| `nova-chip-cool` | `#dde1e6` | `#42454c` | fill | chip fill — neutral status, with ink text |
| `nova-chip-blue` | `#d9e8ff` | `#414751` | fill | chip fill — with ink text |

### Highlights
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `nova-light-green-highlight` | `#8fffb1` | `#314c40` | fill | highlight fill — with ink text |

## Dark mode
Nova's dark palette was designed for this skill and checked against the same contrast rules as the light one. The roles are the same in both modes; only these values change (`modes.dark` in `tokens.json`, the whole file as `assets/tokens.dark.json`, and the `.dark` block in the Tailwind theme). Type, spacing, radius and motion are shared.

| Role | Light | Dark |
|---|---|---|
| Page | `#fafcfe` | `#0d0f14` |
| Card surface | `#ffffff` | `#161920` |
| Section band | `#f5f5f5` | `#1e222b` |
| Ink | `#0a0908` | `#f2f4f8` |
| Body text | `#4a4a68` | `#d5d8e2` |
| Muted text | `#66666e` | `#a2a6b4` |
| Border | `#e6e6e9` | `#2a2e3a` |
| Field border | `#181d21` | `#6c7182` |
| Brand | `#3c4eee` | `#8793ff` |
| Primary button | `#3c4eee` | `#4f60f5` |
| Button label | `#ffffff` | `#ffffff` |
| Secondary | `#7ee3ff` | `#7ee3ff` |
| Focus | `#3c4eee` | `#8793ff` |
| Success (fills and icons) | `#06824c` | `#45c98b` |
| Success text | `#056f41` | `#45c98b` |
| Warning (fills and icons) | `#a66100` | `#e8a94a` |
| Warning text | `#955700` | `#e8a94a` |
| Error (fills and icons) | `#cc3c1d` | `#f27a5e` |
| Error text | `#ad3319` | `#f27a5e` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
No imagery rules came with the references, so these Celestial defaults apply until the brand's own are added:
- **Photography:** real people and products in natural light, one clear subject, no stock clichés; crop to the card corner (8px).
- **Illustration:** flat shapes in the palette — the primary `#3c4eee`, the secondary `#7ee3ff` and the neutrals — with no gradients unless the brand uses them.
- **Icons:** Lucide icons at 16–24px in `currentColor`, never as the only label for an action.
- **Text on images:** only over a scrim or a calm area, and still at 4.5:1.

### Photos
Chosen from the photo library to fit the brand (search: “operations team monitoring screens”). Show each from its link and keep its credit beside it; never copy the file into the product.

- **Hero** — a room with many computer screens. Photo by [Gregg Tavares](https://unsplash.com/@greggman?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1648611648035-805e9ae87437?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8NXx8b3BlcmF0aW9ucyUyMHRlYW0lMjBtb25pdG9yaW5nJTIwc2NyZWVuc3xlbnwxfDB8fGJsdWV8MTc5NjY5NzcxMHww&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **Feature** — a woman points to a chart on a large screen. Photo by [Spencer Davis](https://unsplash.com/@spencerdavis?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1698306642516-9841228dcff3?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8Mnx8b3BlcmF0aW9ucyUyMHRlYW0lMjBtb25pdG9yaW5nJTIwc2NyZWVuc3xlbnwxfDB8fGJsdWV8MTc5NjY5NzcxMHww&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **People** — three men facing computer monitors. Photo by [Alvaro Reyes](https://unsplash.com/@alvarordesign?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1528820624198-03cf9845bec0?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8OXx8b3BlcmF0aW9ucyUyMHRlYW1zJTIwYnVpbGRpbmclMjBzdXBlcnZpc2luZyUyMGF1dG9tYXRpb25zJTIwYWdlbnRzfGVufDF8MHx8fDE3OTY2OTc2OTh8MA&ixlib=rb-4.1.0&w=1600&auto=format&q=80

### Illustration files
Original illustrations drawn from this skill's tokens in its isometric line drawing style — the accent only where it marks the one thing that matters, corners from the shape dial. Use them as they are or as the model for new ones.

- **Hero** — [`assets/illustrations/hero.svg`](assets/illustrations/hero.svg) · dark: [`assets/illustrations/hero-dark.svg`](assets/illustrations/hero-dark.svg)
- **Feature** — [`assets/illustrations/feature.svg`](assets/illustrations/feature.svg) · dark: [`assets/illustrations/feature-dark.svg`](assets/illustrations/feature-dark.svg)
- **Spot** — [`assets/illustrations/spot.svg`](assets/illustrations/spot.svg) · dark: [`assets/illustrations/spot-dark.svg`](assets/illustrations/spot-dark.svg)

## Agent prompt guide
How an AI agent should build anything with Nova:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them. Inside a component use its component tokens (`button.primary.background.default`, `input.border.focus`); elsewhere use semantic roles (`color.text.primary`, `color.background.canvas`); never a palette step such as `color.brand.600`.
2. **Actions.** One primary action per view: `#3c4eee` with a `#ffffff` label, 7px corners, 44px tall, 24px side padding, 14px at weight 600. Next most important: the secondary button (`#7ee3ff` fill, `#232c8c` label). Everything else: outline or ghost.
3. **Type.** Headings in Poppins at weight 500; body in Poppins at 16px; labels in Sentence case.
4. **Surfaces.** Page `#fafcfe`, cards `#ffffff` with 8px corners, hairlines `#e6e6e9`, field borders `#181d21`.
5. **Brand colour scope.** `#3c4eee` is for primary actions, links and selected states; success `#06824c`, warning `#a66100` and error `#cc3c1d` mean state only, always with words or an icon; as text use their text colours (`#056f41`, `#955700`, `#ad3319`), which read 4.5:1 on the page, the cards and their own tints.
6. **States.** Hover `#303cbd`, pressed `#232c8c`, focus a 2px `#3c4eee` ring, disabled at 40%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the Nova style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in Nova.”
- “Write a launch email in Nova's voice with one call to action.”

## Choosing a template
Nova ships ready-made templates. When someone asks for a deck, a document, a poster, a banner, a page or a screen, pick one here before you start building.

| Template | Kind | Use it for | File |
|---|---|---|---|
| **Presentation · 16:9** (`presentation-16x9`) | Presentation | a slide deck or pitch: title, section, statement, bullets, two-column, table and closing slides (16:9) | `templates/documents/presentation-16x9.html` |
| **Article · Web** (`article-digital`) | Document | a blog post, article or long read on the web | `templates/documents/article-digital.html` |
| **Article · Print · A4** (`article-print`) | Document | an article or report to print or send as a PDF (A4, two columns) | `templates/documents/article-print.html` |
| **Whitepaper · Print · A4** (`whitepaper-a4`) | Document | a whitepaper or long report with a cover, contents and findings (A4) | `templates/documents/whitepaper-a4.html` |
| **Whitepaper · Print · US Letter** (`whitepaper-letter`) | Document | the same whitepaper on US Letter paper | `templates/documents/whitepaper-letter.html` |
| **Poster · Print · A3** (`poster-a3`) | Poster | a printed poster or one-page announcement (A3 portrait) | `templates/documents/poster-a3.html` |
| **Poster · Social · 1080×1350** (`poster-1080x1350`) | Social post | a social media post or graphic (1080×1350) | `templates/documents/poster-1080x1350.html` |
| **Banner · Digital ad sizes** (`banners-digital`) | Banner | web display ads (728×90, 300×250, 1080×1080, 1200×628) | `templates/documents/banners-digital.html` |
| **Banner · Print · roll-up 850×2000** (`banners-print`) | Banner | a printed roll-up banner (850×2000 mm) | `templates/documents/banners-print.html` |
| **Web page** (`screen-web`) | Screen starter | a website, landing page or web app screen (with tokens.css and tailwind.config.js) | `templates/screens/web/index.html` |
| **Mobile web screen** (`screen-mobile`) | Screen starter | a phone-sized web screen with a bottom tab bar | `templates/screens/mobile/mobile.html` |
| **iOS screen** (`screen-ios`) | Screen starter | an iPhone or iPad app in SwiftUI | `templates/screens/ios/ContentView.swift` |
| **Android screen** (`screen-android`) | Screen starter | an Android app in Jetpack Compose | `templates/screens/android/HomeScreen.kt` |
| **Annual report landing** (`annual-report-landing`) | Marketing page (custom) | A long-form annual report page. It runs from a black hero with star through a contributor row, statement, quote band, numbered chapters, team stories, a feature | `templates/custom/annual-report-landing.html` |

**How to choose**
1. **They named one.** If the request names a template by its name, id or file (“use presentation-16x9”), use it without asking.
2. **One fits.** If exactly one template matches the kind of thing asked for (“create a presentation” → a Presentation), use it and say which one in a short line.
3. **Several fit.** If more than one matches — two presentations, a print and a digital version, a standard and a custom template — and the request doesn't settle it (“for Instagram” settles the social post), ask before you build. Give each option's name and what it is for, plus “none, build from scratch”. Use your tool's question or choice feature if it has one; otherwise ask with a numbered list and wait for the answer. Ask once, then go.
4. **None fits.** Build from the tokens and the rules in this skill (`references/outputs.md` for decks, documents and print; `references/templates.md` for pages and screens) and say that no template was used.

**Using the template you chose.** Open its file and keep its structure, sections and order; replace the sample copy and data with the person's content; take every colour, font and size from the tokens. For PowerPoint, Keynote, Google Slides, Word or Google Docs, rebuild the same layout in that format. If a listed file isn't beside this skill, use the nearest variant of the same kind (the digital version of a print template, for example).

## AI generation rules
These apply at every level: tokens, components, patterns and templates. Celestial AI follows the same list when it drafts for Nova.

1. **Resolve the brand and the core first.** This is Nova, on Celestial core v2.2. Read `tokens.json` and this file before you build, and don't mix in another brand's values.
2. **Reuse before you add.** Core components (66, in `references/components.md`) come first. This skill's own components: `component:stepper`, `component:stat-tile`, `component:chart-block`, `component:pull-quote`, `component:media-frame`, `component:contributor-row`, `component:case-card`, `component:quote-band`, `component:chapter-section`, `component:case-carousel`, `component:signup-band`, `component:wordmark-footer`. Patterns: `pattern:black-hero-with-star`, `pattern:automation-card`, `pattern:labelled-form-field`, `pattern:chip-categories`, `pattern:step-by-step-setup`, `pattern:quote-band`, `pattern:chapter-section`, `pattern:case-carousel`, `pattern:signup-band`, `pattern:wordmark-footer`. Templates: `template:annual-report-landing`, plus the starter screens and documents. Place a component with `<div data-component="<file stem>">` instead of copying its markup; `references/registry.json` says what uses what.
3. **Semantic tokens only.** Inside a component use its component tokens (`button.primary.background.default`); elsewhere semantic roles (`color.text.primary`). Never type a colour, size or font, and never use a palette-only step (listed under *Colour tokens*) for an interface role.
4. **Respect locked values and overrides.** 14 values are locked by core (spacing grid, motion, accessibility, the size ladders). Documented overrides: `radius-control` = 7px (Nova buttons use a 7px corner between the 6px and 8px core steps; inputs and cards use 8px); `letter-spacing-body` = 0.02em–0.07em (Body and small text are tracked open (+1–2px), headings tight (−2%, −0.02em)); `control-height` = 48px inputs, 52px large buttons (From the Nova design file: touch-first forms use 48px fields and 52px large buttons; 32 / 44px stay on the ladder); `control-sm` = 32px (Nova small buttons and icon buttons are 32px, below the 36px core step; they keep a 44px hit area); `disabled-opacity` = 0.4 (Nova disables controls at 40% opacity, a step lighter than the core 45%); `radius-button` = 7px (Matches the reference: buttons use 7px corners); `control-height-field` = 48px (Matches the reference: fields are 48px tall); `type-tiny` = 10px (Nova’s type ladder ends at a 10px Tiny style for chart labels and legends only; body text, labels and controls stay at 12px and above). Don't change them; if one seems wrong, say so.
5. **Compose from components and patterns.** A pattern is made of components and lists every one it uses (content components such as `core:heading`, `core:text` and `core:image` included). A template is made of components and patterns: mark each section that is a pattern with `data-pattern="<pattern id>"` (this skill's patterns above, or the core ones in `references/patterns.md`, such as `pattern:core-hero`), place a component with `data-component`, and mark any other heading, text, image or logo with `data-content="core:<component>"`. Leave no loose piece: the validator refuses a pattern with no components and a template piece that is neither.
6. **Flag what is missing.** If you need a token, component, pattern or template Nova doesn't have, say so and propose it as an extension (a new component with its atomic level and dependencies, a named colour with its job, or an override with a reason). Don't invent it inline.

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
| Poppins | Display, Body | 400, 500, 600, 700 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Poppins |
| monospace | Mono | 400 | The system font stack; nothing to install. |
| Work Sans | Alternate | 500, 600, 700 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Work+Sans |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make Nova work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.

## Reference files
This file holds what every Nova task needs. The detail is in files beside it — open one when a task calls for it:
- [`references/components.md`](references/components.md) — building or reviewing a component: the ten categories and thirteen families, data visualisation and content components, anatomy, sizes, variants, every state, and this skill's own custom components with their family and what they are built from
- [`references/patterns.md`](references/patterns.md) — a section or flow: this skill's signature patterns and what each is built from, and the 28 core patterns with their ids (common actions, dialogs, forms, empty and loading states, filtering, navigation, notifications, sign-in and page sections such as hero, feature grid and footer)
- [`references/templates.md`](references/templates.md) — a whole page, app screen, journey or starter project: the composition to follow and the starter files
- [`references/outputs.md`](references/outputs.md) — decks, documents, PDFs, emails, social posts, charts and print
- [`references/foundations.md`](references/foundations.md) — exact text, spacing, radius, border, elevation, motion and layout roles, tonal ramps and state colours, the size, padding and type of the button, input, badge and card, and the colour token layers (semantic roles and component tokens)
- [`references/accessibility.md`](references/accessibility.md) — checking or writing for accessibility: the WCAG 2.2 AA requirements this skill must meet
- [`references/tailwind.md`](references/tailwind.md) — working in Tailwind: the theme, how the roles map to utilities, and dark mode
- [`references/core.md`](references/core.md) — anything structural the sections above do not settle: the shared ladders, grid, breakpoints, motion and token contract
- [`references/registry.json`](references/registry.json) — the dependency registry: what each component, pattern and template is built from (ids, levels, links) and the checks on those links
- [`tokens.json`](tokens.json) — every token as W3C design tokens; [`assets/tokens.dark.json`](assets/tokens.dark.json) for dark mode and [`assets/tailwind.css`](assets/tailwind.css) as a Tailwind v4 theme

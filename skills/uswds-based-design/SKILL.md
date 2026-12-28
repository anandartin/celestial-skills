---
name: uswds-based-design
description: "Design-system skill for USWDS-based (designsystem.digital.gov). Use whenever creating any UI, landing page, dashboard, app screen, document, deck, report, prototype, or graphic that should look like USWDS-based — A clear, plain public-service UI language adapted from the U.S. Web Design System 3.14: a strong blue primary, a red secondary, Source Sans at 17px, bold Merriweather headings, square fields and a bright focus ring — for forms, services and information sites. Fonts: Merriweather, Source Sans 3, Roboto Mono. Icons: Lucide. Triggers on 'USWDS-based style', 'USWDS-based look', or any request to design something for a USWDS-based-branded product. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  core: "2.2"
  dials: "{ density: comfortable, shape: soft, depth: hairline, contrast: bold }"
  accent-scope: "primary actions, links and selected states"
  icons: "lucide"
  overrides: "radius-field = 0px — Matches the reference: USWDS fields are square while buttons have 4px corners; card-border = 2px — Matches the reference: USWDS cards use a 2px light border; focus-ring = 4px solid #0076d6, no offset — Accessibility: the USWDS focus outline is 4px with no offset in #2491ff, which is 2.81:1 on the #f0f0f0 band; blue-50v #0076d6 from the USWDS palette reaches 3:1 on every background; muted-text = #565c65 — Accessibility: the USWDS hint colour #71767a is 4.03:1 on the #f0f0f0 band; base-dark #565c65 reaches 4.5:1 on every background; border-error = 4px — Matches the reference: a USWDS field in error takes a 4px dark red border, so the error never relies on colour alone"
---

# USWDS-based — Design System Skill

> **Source and licence.** Based on the U.S. Web Design System (USWDS) 3.14.0 (https://github.com/uswds/uswds), licensed under [CC0 1.0 for GSA's modifications; Source Sans, Merriweather and Public Sans under the SIL Open Font License 1.1](https://github.com/uswds/uswds/blob/develop/LICENSE.md). Colour, type, spacing and component values read from USWDS 3.14.0 dist/css/uswds.css and mapped onto Celestial core tokens and ladders; muted text uses base-dark and the focus outline blue-50v so both pass on the base-lightest band. All wording is original. USWDS is maintained by the U.S. General Services Administration. This skill is not made or endorsed by GSA or the U.S. government, and a product built with it must not suggest that it is.

A public-service interface language adapted from the U.S. Web Design System: a strong blue primary (#005ea2) for actions and links, a red secondary (#d83933) used sparingly, near-black ink (#1b1b1b) on white, and a gray-5 band (#f0f0f0) for alerts and alternating sections. Body text is Source Sans at 17px with 1.5 line height; headings are bold Merriweather from 39px down.

Controls are 40px tall. Buttons have 4px corners and bold labels; fields are square with a dark gray border; cards have 8px corners and a 2px light border. Focus is a 4px blue outline with no offset. It suits forms, step-by-step services, eligibility checkers and information sites that must work for everyone.

Values are USWDS 3.14.0's, read from its compiled CSS. USWDS ships its own builds of Source Sans Pro, Merriweather and Public Sans under the OFL; this skill loads Source Sans 3 (the current Google Fonts release of Source Sans), Merriweather and Roboto Mono from Google Fonts. Muted text is base-dark rather than the hint colour, and the focus outline is blue-50v rather than #2491ff, so both read on the gray band. USWDS has no dark mode; the dark palette here is generated from the light one.

---

## Where these values come from
- **From the references:** exact colours, fonts, corner radii, sizes and the main button are taken from the website https://designsystem.digital.gov/ (U.S. Web Design System (USWDS) 3.14.0, CC0 1.0 for GSA's modifications; Source Sans, Merriweather and Public Sans under the SIL Open Font License 1.1).
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v2.2:** spacing, grid, motion and the accessibility minimums.
- **Off the core ladders:** 5 values (listed under `overrides` in the frontmatter, each with its reason).

## Brand Personality

| Trait | Expression |
|---|---|
| **Clear** | Plain words, one idea per screen and large, readable type. |
| **Trustworthy** | A steady blue, bold serif headings and nothing decorative. |
| **Inclusive** | Big targets, strong contrast and a focus ring nobody can miss. |
| **Practical** | Forms and step-by-step services come first; everything else supports them. |

Tone of voice: Plain language: short sentences, everyday words, the reader addressed as "you", instructions before explanations, no jargon and no exclamation marks.

**Logo** — a placeholder — an initial tile on the accent (`#005ea2`) — until the brand's own logo is added followed by the wordmark **USWDS-based** set in the display face (Merriweather). Keep clear space equal to the mark's width; never stretch, outline or recolour the mark.

Sample copy in the brand voice: eyebrow `Apply online` · headline "Check if you can apply" · body "Answer five short questions. It takes about 3 minutes and you can stop at any time." · CTA "Start now" · stat "3 min average time to finish".

---

## Color Tokens

```css
:root {
  /* Palette */
  --uswds-page-background: #ffffff;   /* page background */
  --uswds-card-surface: #ffffff;   /* card surface — cards, fields and menus */
  --uswds-section-band: #f0f0f0;   /* section band — base-lightest: alternating sections, alerts and wells */
  --uswds-ink-text: #1b1b1b;   /* ink text — headings */
  --uswds-body-text: #1b1b1b;   /* body text */
  --uswds-muted-text: #565c65;   /* muted text — base-dark: hints, captions and secondary text */
  --uswds-border: #dfe1e2;   /* border — base-lighter: hairlines, card borders and dividers */
  --uswds-input-border: #565c65;   /* input border — base-dark: fields, selects, checkboxes and radios (3:1) */
  --uswds-brand-accent: #005ea2;   /* brand accent — primary: primary buttons, links and selected states */
  --uswds-primary-button-hover: #1a4480;   /* primary button hover — primary-dark */
  --uswds-primary-button-pressed: #162e51;   /* primary button pressed — primary-darker */
  --uswds-primary-tint: #d9e8f6;   /* primary tint — primary-lighter: selected rows and highlighted panels (fill only) */
  --uswds-secondary-brand-colour: #d83933;   /* secondary brand colour — secondary: chart series, highlight shapes and the accent button fill with a white label (graphics; never text). The secondary button is the blue outline */
  --uswds-secondary-hover: #b50909;   /* secondary hover — the accent button, hovered (secondary-dark) */
  --uswds-visited-link: #54278f;   /* visited link */
  --uswds-focus-ring: #0076d6;   /* focus ring — 4px outline, no offset */
  --uswds-success: #216e1f;   /* success — success-darker: text and icons */
  --uswds-success-accent: #00a91c;   /* success accent — the success border on alerts and fields (graphics) */
  --uswds-warning: #936f38;   /* warning — warning-darker: text and icons */
  --uswds-warning-accent: #ffbe2e;   /* warning accent — the warning border on alerts (graphics) */
  --uswds-error: #b50909;   /* error — error-dark: error messages, text and icons */
  --uswds-error-accent: #d54309;   /* error accent — the error border on alerts (graphics) */
  --uswds-info: #2e6276;   /* info — info-darker: text and icons */
  --uswds-info-accent: #00bde3;   /* info accent — the info border on alerts (graphics) */

  /* Semantic roles (derived from the palette above) */
  --uswds-bg:        #ffffff;
  --uswds-surface:   #ffffff;
  --uswds-band:      #f0f0f0;
  --uswds-ink:       #1b1b1b;
  --uswds-ink-2:     #1b1b1b;
  --uswds-muted:     #565c65;
  --uswds-line:      #dfe1e2;
  --uswds-accent:    #005ea2;
  --uswds-on-accent: #ffffff;
  --uswds-secondary: #d83933;
  --uswds-button:    #005ea2;
  --uswds-on-button: #ffffff;
  --uswds-ok:        #216e1f;
  --uswds-warn:      #936f38;
  --uswds-bad:       #b50909;
}
```

**Palette rules**

- Page is `#ffffff`; cards and panels sit on `#ffffff`; use `#f0f0f0` for alternating bands and wells. Never drift the neutrals warmer or cooler than these.
- Text is `#1b1b1b` for headings, `#1b1b1b` for body and `#565c65` for captions and placeholders. Hairlines are `#dfe1e2`.
- The primary brand colour `#005ea2` fills the primary action; it appears only in these roles: primary actions, links and selected states. One primary action per screen; the secondary `#d83933` balances it.
- Status colours (`#216e1f` success, `#936f38` warning, `#b50909` danger) mean state, never decoration.
- Flat: no shadows. Cards use a 2px light border; alerts use a thick left border in their status colour on the gray band.

---

## Typography

| Role | Font | Weight | Notes |
|---|---|---|---|
| **Display / H1–H3** | Merriweather | 700 | letter-spacing 0em, line-height 1.05–1.1 |
| **Body / UI / H4–H6** | Source Sans 3 | 400 (500 for emphasis) | 15–16px, line-height 1.5 |
| **Labels / eyebrows / code** | Roboto Mono | 400–500 | 11–12px, +0.06em tracking, uppercase eyebrows |

```css
--font-display: 'Merriweather', system-ui, sans-serif;
--font-body:    'Source Sans 3', system-ui, sans-serif;
--font-mono:    'Roboto Mono', ui-monospace, monospace;
```

Load from Google Fonts: `https://fonts.googleapis.com/css2?family=Merriweather:wght@400;700&family=Source+Sans+3:wght@400;500;600;700&family=Roboto+Mono:wght@400&display=swap`

### Type scale

| Token | Size | Line-height | Letter-spacing |
|---|---|---|---|
| display | 56–72px | 1.02 | 0em |
| h1 | 44px | 1.05 | 0em |
| h2 | 32–36px | 1.1 | 0em |
| h3 | 22–28px | 1.15 | 0em |
| title | 18–20px | 1.3 | 0 |
| body | 15–16px | 1.5 | 0 |
| small | 13–14px | 1.45 | 0 |
| label | 11–12px | 1 | +0.06em, uppercase |

---

## Shape and density — dials on the core ladders

Everything structural follows **Celestial core v2.2** (`references/core.md`): the 4px spacing scale, the 12-column grid and breakpoints, control and radius ladders, elevation levels, motion durations, accessibility minimums, component anatomy and states. This file never restates core; it records only where USWDS-based sits on each ladder.

| Dial | USWDS-based | Sets |
|---|---|---|
| Density | Comfortable | control height 40px, padding step, base font size, table row height |
| Shape | Soft | control radius 4px, card radius 8px, chip radius |
| Depth | Hairline | elevation mode: Hairline only, border width 1px |
| Contrast | Bold | ink steps, display weight 700, accent intensity |

```css
--control-height: {core.control.40};
--radius-control: {core.radius.4};
--radius-card:    {core.radius.8};
--rule-style:     solid 1px;
```

- Accent scope: **primary actions, links and selected states** — the accent appears in this role and nowhere else.
- 4px corners on buttons, square fields, 8px cards with a 2px border, 2px corners on tags. Max content width 1200px.
- One bold blue primary button per page; outline buttons for other actions and the red secondary only when a second strong action is needed. Fields are square, white, with a dark gray border and the label and hint above.

**Overrides** (off-ladder values, each with a reason):
- `radius-field` = 0px — Matches the reference: USWDS fields are square while buttons have 4px corners
- `card-border` = 2px — Matches the reference: USWDS cards use a 2px light border
- `focus-ring` = 4px solid #0076d6, no offset — Accessibility: the USWDS focus outline is 4px with no offset in #2491ff, which is 2.81:1 on the #f0f0f0 band; blue-50v #0076d6 from the USWDS palette reaches 3:1 on every background
- `muted-text` = #565c65 — Accessibility: the USWDS hint colour #71767a is 4.03:1 on the #f0f0f0 band; base-dark #565c65 reaches 4.5:1 on every background
- `border-error` = 4px — Matches the reference: a USWDS field in error takes a 4px dark red border, so the error never relies on colour alone

---

## Marketing page layout

Layout family: **feature landing — hero, feature grid, stats, pricing, FAQ**.

1. **Nav** on the band colour — mark + wordmark, four links, a ghost log-in and a filled CTA.
2. **Hero, centred** — a badge, a balanced display headline, a lead, a filled and a secondary CTA, a mono trust line.
3. **Features** — eyebrow, H2, intro, then four cards with numbered icon tiles.
4. **How it works** — three numbered steps beside an inset UI card; **Testimonial**; **Stats band** on the band colour; **Logo wall**.
5. **Feature spotlight** with tabs and three cards; **Everything included** six-item list; single-plan **pricing** card with a billing-cycle segmented control.
6. **FAQ** — category chips and an accordion; **CTA** card; **Footer** — four columns on the band colour.

---

## Components

*As the reference shows it — In USWDS: a 40px blue button with 4px corners, a bold 17px label and 20px side padding; hover and press step to darker blues.*

**Primary button** — bg `#005ea2`, text `#ffffff`, height 40px, padding 0 20px, radius 4px, 17px Source Sans 3 700; hover `#1a4480`; focus-visible 2px `#0076d6` ring; disabled at 45% opacity.

**States** (core anatomy, brand values) — hover `#1a4480` (label 9.6:1), active `#162e51` + 1px nudge, focus-visible 2px `#0076d6` ring offset 2px (4.6:1 on the page, never removed), disabled at 45% opacity with `aria-disabled`, loading keeps the label with `aria-busy`. Secondary (the outline in `#005ea2`) hovers to `#e6eff6` and presses to `#d1e2ee`; outline hovers to `#e6eff6` and presses to `#d1e2ee` with its border unchanged; dark hovers to `#494949`; ghost hovers to `#f1f1f1` and presses to `#e8e8e8`. Focus, disabled and loading are the same for every type. Fields: hover border `#1b1b1b`, focus border + 3px soft ring in the focus colour, error `#b50909` border plus icon and written fix, success `#216e1f`, disabled on `#f0f0f0`. Transitions 120ms; none under prefers-reduced-motion; 44px touch targets on mobile.

**Secondary button** — outline: bg `#ffffff`, 1px `#005ea2` border, text `#005ea2`, same geometry; hover `#e6eff6`. **Accent button** — bg `#d83933`, text `#ffffff`. **Outline** — transparent, 1px `#005ea2` border, text `#005ea2`; hover `#e6eff6`. **Ghost** — no border, hover bg `#f1f1f1`.

*As the reference shows it — In USWDS: a square white 40px field with a 1px dark gray border, the label and hint above it; errors add a 4px dark red border.*

**Input** — height 40px, padding 0 12px, bg `#ffffff`, 1px `#565c65`, radius 0px, 17px, placeholder `#565c65`; focus border `#005ea2` + 3px soft ring; error border `#b50909`; helper text 12px `#565c65` below, never in a tooltip.

**Select / menu** — same shell as input with a trailing chevron; menu on `#ffffff` with 4px corners and the overlay shadow; selected row on `#f0f0f0` with a check.

**Checkbox / radio / toggle** — 16px box with 4px corners (radio round), filled `#005ea2` when on; toggle 36×20 pill, knob white, on = `#005ea2`.

**Chip / badge** — 28px chip and 24px badge, padding 0 10px, radius 2px, 15px uppercase 400, soft tint of the semantic colour with its text colour; a dot before the label for live states.

*As the reference shows it — In USWDS: a white card with 8px corners, a 2px light gray border and no shadow, with a bold serif heading.*

**Card** — bg `#ffffff`, 2px `#dfe1e2`, radius 8px, padding 24px, shadow `none`; a heading, body copy, and at most one action.

**Table** — header row 12px uppercase mono in `#565c65`, rows separated by `#dfe1e2`, numerals tabular, status as badges, row actions in a trailing ⋯ menu.

**Alert** — 1px border and soft tint of its semantic colour, 18px icon, bold first sentence, dismiss × at the end; lives in the flow, unlike a toast (dark `#1b1b1b` pill, bottom-centre, one undo action).

**Modal / drawer** — `#ffffff`, radius 8px, overlay shadow, 24px padding; destructive confirm uses a `#b50909` filled button; both close on Escape or a click outside.

**Navigation** — breadcrumbs with chevron separators and the current page in `#1b1b1b`; tabs with a 2px `#005ea2` underline; pagination as 30px square buttons with the current page filled `#1b1b1b`.

**App shell** — 52px top bar on `#ffffff` with a pill search, primary action and avatar; a 40px icon rail and a 200px sidebar with 12.5px items, the active item tinted `#dbe8f2`; the body scrolls beneath a sticky chrome.

---

## Icons — Lucide

Use **[Lucide](https://lucide.dev/)** (Lucide contributors). ISC — free for commercial use, no attribution required. Style: 24-unit grid, 2px round-capped stroke; the shadcn/ui default set.

- **Size:** 14px in small buttons, 16px in base buttons, inputs and nav, 18px in large buttons and alerts, 24px in feature lists. Icons take `currentColor`, never the accent on their own.
- **Placement:** a leading icon names the action, a trailing arrow or chevron says where it goes; icon buttons are square with one glyph and no label.
- **Core set:** search, plus, minus, check, close, arrow-right, chevron-down/left/right, bell, gear, user, users, chat, mail, calendar, clock, home, folder, file, download, upload, edit, trash, filter, star, heart, lock, globe, info, warning.

```html
npm i lucide-react
import { LayoutDashboard } from "lucide-react"
<LayoutDashboard size={16} />
```

---

## Best for

Application forms, step-by-step services, eligibility checkers, account areas and information sites.

---

## Do / Don't

| Do | Don't |
|---|---|
| Ask one question per page in forms, with a clear label and a hint above the field when it helps. | Do not use a U.S. flag banner, government seals, the .gov banner or any wording that suggests the site is run by the U.S. government unless it is. |
| Use one blue primary button per page; use outline buttons for other actions. | Do not use the red secondary button next to the blue primary as an equal choice. |
| Write in plain language: short sentences, everyday words, and instructions before explanations. | Do not round field corners or remove field borders. |
| Show errors above the field with a bold message that says how to fix it, and a summary at the top of the page. | Do not use the bright status accents for text; they are below 4.5:1. |
| Keep the 4px blue focus outline on every control and link. | Do not use colour alone to show an error, a status or a required field. |
| Use the red secondary only as a button fill or a shape; set red text in error-dark #b50909. | Do not hide the label inside the field as placeholder text. |
| Use the status colours' darker shades for text and the brighter accents only for borders and icons. |  |

**Do** — keep the primary for the one main action and the secondary for balance; set headings in Merriweather at weight 700 with 0em tracking; use 4px controls and 8px panels everywhere; separate surfaces with tone and hairlines; let status colours mean state.

**Don't** — introduce a third brand colour or a second display face; mix corner radii; add drop shadows or glows; use colour for decoration; centre what the layout family sets left (or vice versa).

---

## Quick-start CSS

```css
:root{--bg:#ffffff;--surface:#ffffff;--band:#f0f0f0;--ink:#1b1b1b;--ink-2:#1b1b1b;--muted:#565c65;--line:#dfe1e2;--line-strong:#565c65;--field-border:#565c65;--accent:#005ea2;--on-accent:#ffffff;--accent-text:#005ea2;--accent-soft:#dbe8f2;--secondary:#d83933;--on-secondary:#ffffff;--secondary-text:#b8302b;--button:#005ea2;--on-button:#ffffff;--button-hover:#1a4480;--button-active:#162e51;--secondary-bg:#ffffff;--secondary-label:#005ea2;--secondary-border:#005ea2;--secondary-hover:#e6eff6;--secondary-active:#d1e2ee;--outline-border:#005ea2;--outline-label:#005ea2;--outline-hover:#e6eff6;--outline-active:#d1e2ee;--field-bg:#ffffff;--focus:#0076d6;--focus-ink:#0076d6;--focus-width:4px;--focus-offset:0px;--ok:#216e1f;--warn:#936f38;--bad:#b50909;--ok-text:#216e1f;--warn-text:#7d5e30;--bad-text:#b50909;--on-bad:#ffffff;--font-display:'Merriweather', system-ui, sans-serif;--font-body:'Source Sans 3', system-ui, sans-serif;--font-mono:'Roboto Mono', ui-monospace, monospace;--display:var(--font-display);--body:var(--font-body);--mono:var(--font-mono);--heading-weight:700;--radius:4px;--r:var(--radius);--radius-card:8px;--rc:var(--radius-card);--shadow:none;--control-height:40px;--button-padding:20px;--button-radius:4px;--button-font:700 17px/1 var(--font-body);--button-tracking:0;--button-case:none;--input-height:40px;--input-padding:12px;--input-radius:0px;--input-border-width:1px;--input-font:400 17px/1.5 var(--font-body);--card-padding:24px;--card-border-width:2px;--badge-height:24px;--badge-padding:10px;--badge-radius:2px;--badge-font:400 15px/1 var(--font-body);--badge-case:uppercase;--body-font:400 17px/1.5 var(--font-body);--nav-height:64px;--border-width:1px;--rule-style:solid 1px}
body { margin:0; background:var(--bg); color:var(--ink); font:var(--body-font); -webkit-font-smoothing:antialiased; }
h1,h2,h3 { font-family:var(--font-display); font-weight:var(--heading-weight); letter-spacing:0em; line-height:1.2; margin:0; }
p { color:var(--ink-2); margin:0; }
/* focus: the skill's own ring, on every interactive element */
:focus-visible { outline:var(--focus-width) solid var(--focus); outline-offset:var(--focus-offset); }
/* components: every size, corner, padding and type value is the component's own token */
.btn { display:inline-flex; align-items:center; justify-content:center; height:var(--control-height); padding:0 var(--button-padding); border-radius:var(--button-radius); background:var(--button); color:var(--on-button); font:var(--button-font); letter-spacing:var(--button-tracking); text-transform:var(--button-case); border:var(--border-width) solid transparent; cursor:pointer; text-decoration:none; }
.btn:hover { background:var(--button-hover); } .btn:active { background:var(--button-active); }
.btn.secondary { background:var(--secondary-bg); color:var(--secondary-label); border-color:var(--secondary-border); }
.btn.secondary:hover { background:var(--secondary-hover); } .btn.secondary:active { background:var(--secondary-active); }
.btn.outline { background:transparent; color:var(--outline-label); border-color:var(--outline-border); }
.btn.outline:hover { background:var(--outline-hover); } .btn.outline:active { background:var(--outline-active); }
.card { background:var(--surface); border:var(--card-border-width) solid var(--line); border-radius:var(--radius-card); padding:var(--card-padding); box-shadow:var(--shadow); }
.input { height:var(--input-height); border:solid var(--field-border); border-width:var(--input-border-width); border-radius:var(--input-radius); background:var(--field-bg); padding:0 var(--input-padding); font:var(--input-font); color:var(--ink); }   /* the input border reads 3:1 on the page */
.input::placeholder { color:var(--muted); }
.eyebrow { font:500 12px/1 var(--font-mono); letter-spacing:.08em; text-transform:uppercase; color:var(--muted); }
.badge { display:inline-flex; align-items:center; height:var(--badge-height); padding:0 var(--badge-padding); border-radius:var(--badge-radius); font:var(--badge-font); text-transform:var(--badge-case); background:var(--accent-soft); color:var(--accent-text); }
.input:focus-visible { outline:var(--focus-width) solid var(--focus); outline-offset:var(--focus-offset); }
h1{font-size:39px} h2{font-size:39px} h3{font-size:21px}
.logo{display:inline-flex;align-items:center;gap:8px;font:700 19px/1 var(--display)}
```

When building for USWDS-based: start from this CSS, keep every surface on these tokens, and let the primary carry the eye, with the secondary for balance.

## Brand colours
Two brand colours balance every USWDS-based output. **Primary** `#005ea2` — the primary action, outline buttons (border `#005ea2`, label `#005ea2`, which is also the secondary button), the logo and the key figure. **Secondary** `#d83933` — accent buttons (`#d83933` fill, `#ffffff` label), secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#b8302b` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#005ea2` → hover `#1a4480` → active `#162e51`; secondary (the outline) → `#e6eff6` → `#d1e2ee`; accent `#d83933` → `#b50909` → `#a42b27`; outline fill → `#e6eff6` → `#d1e2ee`; ghost → `#f1f1f1` → `#e8e8e8`. Focus-visible is a 2px `#0076d6` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

## Dark mode
USWDS-based's dark palette is built from its light colours to dark-mode practice: a dark grey page in the brand's neutral (never pure black), lighter surfaces for depth, off-white text, and brand and status colours at a lighter, slightly less saturated tone that reaches the contrast minimums. The roles are the same in both modes; only these values change (`modes.dark` in `tokens.json`, the whole file as `assets/tokens.dark.json`, and the `.dark` block in the Tailwind theme). Type, spacing, radius and motion are shared.

| Role | Light | Dark |
|---|---|---|
| Page | `#ffffff` | `#121314` |
| Card surface | `#ffffff` | `#1c1e1f` |
| Section band | `#f0f0f0` | `#242729` |
| Ink | `#1b1b1b` | `#e8eaeb` |
| Body text | `#1b1b1b` | `#d4d7d9` |
| Muted text | `#565c65` | `#a3a9ae` |
| Border | `#dfe1e2` | `#303336` |
| Field border | `#565c65` | `#6d7379` |
| Brand | `#005ea2` | `#49a6e9` |
| Primary button | `#005ea2` | `#49a6e9` |
| Button label | `#ffffff` | `#111111` |
| Secondary | `#d83933` | `#e26965` |
| Focus | `#0076d6` | `#49a1e9` |
| Success (fills and icons) | `#216e1f` | `#63d260` |
| Success text | `#216e1f` | `#63d260` |
| Warning (fills and icons) | `#936f38` | `#c7a36b` |
| Warning text | `#7d5e30` | `#c7a36b` |
| Error (fills and icons) | `#b50909` | `#ee6363` |
| Error text | `#b50909` | `#ee6363` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
- **Photography:** real people and places, plainly lit; always with alt text that says what matters in the image.
- **Illustration:** rare and simple; never decoration that pushes content down.
- **Icons:** line icons in the text colour, beside a text label, never alone for an action.
- **Text over images:** avoid; if needed, on a dark overlay that keeps text at 4.5:1.

### Photos
Chosen from the photo library to fit the brand (search: “people at a public library”). Show each from its link and keep its credit beside it; never copy the file into the product.

- **Hero** — Two people working on laptops at a long table in a sunlit library. Photo by [Yanhao Fang](https://unsplash.com/@alamanga?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1789630734528-dbb79433a2eb?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8N3x8cGVvcGxlJTIwYXQlMjBhJTIwcHVibGljJTIwbGlicmFyeSUyMGRlc2t8ZW58MXwwfHx8MTc5NjY5Nzk5M3ww&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **Feature** — People studying at tables in a modern library. Photo by [Fer Troulik](https://unsplash.com/@fertroulik?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1767102060241-130cb9260718?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8M3x8cGVvcGxlJTIwYXQlMjBhJTIwcHVibGljJTIwbGlicmFyeSUyMGRlc2t8ZW58MXwwfHx8MTc5NjY5Nzk5M3ww&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **People** — A young woman and an older woman talking at a table during an art class. Photo by [Centre for Ageing Better](https://unsplash.com/@ageing_better?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1791298043001-d6488112d8da?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8Mnx8bmVpZ2hib3JzJTIwdGFsa2luZyUyMGluJTIwYSUyMGNvbW11bml0eSUyMGNlbnRlcnxlbnwxfDB8fHwxNzk2Njk3OTkzfDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80

### Illustration files
Original illustrations drawn from this skill's tokens in its flat two-tone shapes style — the accent only where it marks the one thing that matters, corners from the shape dial. Use them as they are or as the model for new ones.

- **Hero** — [`assets/illustrations/hero.svg`](assets/illustrations/hero.svg) · dark: [`assets/illustrations/hero-dark.svg`](assets/illustrations/hero-dark.svg)
- **Feature** — [`assets/illustrations/feature.svg`](assets/illustrations/feature.svg) · dark: [`assets/illustrations/feature-dark.svg`](assets/illustrations/feature-dark.svg)
- **Spot** — [`assets/illustrations/spot.svg`](assets/illustrations/spot.svg) · dark: [`assets/illustrations/spot-dark.svg`](assets/illustrations/spot-dark.svg)

## Agent prompt guide
How an AI agent should build anything with USWDS-based:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them. Inside a component use its component tokens (`button.primary.background.default`, `input.border.focus`); elsewhere use semantic roles (`color.text.primary`, `color.background.canvas`); never a palette step such as `color.brand.600`.
2. **Actions.** One primary action per view: `#005ea2` with a `#ffffff` label, 4px corners, 40px tall, 20px side padding, 17px at weight 700. Next most important: an outline button (`#005ea2` border, `#005ea2` label). Everything else: outline or ghost.
3. **Type.** Headings in Merriweather at weight 700; body in Source Sans 3 at 17px; labels in Sentence case.
4. **Surfaces.** Page `#ffffff`, cards `#ffffff` with 8px corners, hairlines `#dfe1e2`, field borders `#565c65`.
5. **Brand colour scope.** `#005ea2` is for primary actions, links and selected states; success `#216e1f`, warning `#936f38` and error `#b50909` mean state only, always with words or an icon; as text use their text colours (`#216e1f`, `#7d5e30`, `#b50909`), which read 4.5:1 on the page, the cards and their own tints.
6. **States.** Hover `#1a4480`, pressed `#162e51`, focus a 2px `#0076d6` ring, disabled at 45%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the USWDS-based style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in USWDS-based.”
- “Write a launch email in USWDS-based's voice with one call to action.”

## Choosing a template
USWDS-based ships ready-made templates. When someone asks for a deck, a document, a poster, a banner, a page or a screen, pick one here before you start building.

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

**How to choose**
1. **They named one.** If the request names a template by its name, id or file (“use presentation-16x9”), use it without asking.
2. **One fits.** If exactly one template matches the kind of thing asked for (“create a presentation” → a Presentation), use it and say which one in a short line.
3. **Several fit.** If more than one matches — two presentations, a print and a digital version, a standard and a custom template — and the request doesn't settle it (“for Instagram” settles the social post), ask before you build. Give each option's name and what it is for, plus “none, build from scratch”. Use your tool's question or choice feature if it has one; otherwise ask with a numbered list and wait for the answer. Ask once, then go.
4. **None fits.** Build from the tokens and the rules in this skill (`references/outputs.md` for decks, documents and print; `references/templates.md` for pages and screens) and say that no template was used.

**Using the template you chose.** Open its file and keep its structure, sections and order; replace the sample copy and data with the person's content; take every colour, font and size from the tokens. For PowerPoint, Keynote, Google Slides, Word or Google Docs, rebuild the same layout in that format. If a listed file isn't beside this skill, use the nearest variant of the same kind (the digital version of a print template, for example).

## AI generation rules
These apply at every level: tokens, components, patterns and templates. Celestial AI follows the same list when it drafts for USWDS-based.

1. **Resolve the brand and the core first.** This is USWDS-based, on Celestial core v2.2. Read `tokens.json` and this file before you build, and don't mix in another brand's values.
2. **Reuse before you add.** Core components (66, in `references/components.md`) come first. This skill's own components: none yet. Patterns: `pattern:official-site-banner`, `pattern:step-indicator`, `pattern:summary-box`, `pattern:alert-with-a-left-bar`. Templates: none yet, plus the starter screens and documents. Place a component with `<div data-component="<file stem>">` instead of copying its markup; `references/registry.json` says what uses what.
3. **Semantic tokens only.** Inside a component use its component tokens (`button.primary.background.default`); elsewhere semantic roles (`color.text.primary`). Never type a colour, size or font, and never use a palette-only step (listed under *Colour tokens*) for an interface role.
4. **Respect locked values and overrides.** 14 values are locked by core (spacing grid, motion, accessibility, the size ladders). Documented overrides: `radius-field` = 0px (Matches the reference: USWDS fields are square while buttons have 4px corners); `card-border` = 2px (Matches the reference: USWDS cards use a 2px light border); `focus-ring` = 4px solid #0076d6, no offset (Accessibility: the USWDS focus outline is 4px with no offset in #2491ff, which is 2.81:1 on the #f0f0f0 band; blue-50v #0076d6 from the USWDS palette reaches 3:1 on every background); `muted-text` = #565c65 (Accessibility: the USWDS hint colour #71767a is 4.03:1 on the #f0f0f0 band; base-dark #565c65 reaches 4.5:1 on every background); `border-error` = 4px (Matches the reference: a USWDS field in error takes a 4px dark red border, so the error never relies on colour alone). Don't change them; if one seems wrong, say so.
5. **Compose from components and patterns.** A pattern is made of components and lists every one it uses (content components such as `core:heading`, `core:text` and `core:image` included). A template is made of components and patterns: mark each section that is a pattern with `data-pattern="<pattern id>"` (this skill's patterns above, or the core ones in `references/patterns.md`, such as `pattern:core-hero`), place a component with `data-component`, and mark any other heading, text, image or logo with `data-content="core:<component>"`. Leave no loose piece: the validator refuses a pattern with no components and a template piece that is neither.
6. **Flag what is missing.** If you need a token, component, pattern or template USWDS-based doesn't have, say so and propose it as an extension (a new component with its atomic level and dependencies, a named colour with its job, or an override with a reason). Don't invent it inline.

## Brand assets
### Logo
**Placeholder.** No logo was supplied, so this skill uses an initial tile on the accent and the brand name in the display face. Don’t invent a symbol; replace the placeholder with the brand’s logo files (including its dark-background version) when you have them. The placeholder is `assets/logo-placeholder.svg`.

### Fonts
| Family | Used for | Weights | Source and licence |
|---|---|---|---|
| Merriweather | Display | 400, 700 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Merriweather |
| Source Sans 3 | Body | 400, 500, 600, 700 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Source+Sans+3 |
| Roboto Mono | Mono | 400 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Roboto+Mono |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make USWDS-based work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.

## Reference files
This file holds what every USWDS-based task needs. The detail is in files beside it — open one when a task calls for it:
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

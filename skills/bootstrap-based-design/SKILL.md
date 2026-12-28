---
name: bootstrap-based-design
description: "Design-system skill for Bootstrap-based (getbootstrap.com). Use whenever creating any UI, landing page, dashboard, app screen, document, deck, report, prototype, or graphic that should look like Bootstrap-based — A familiar, neutral web UI language adapted from Bootstrap 5.3: one confident blue, gray neutrals, the system font, 6px corners and 38px controls — for admin screens, internal tools, documentation and quick product sites. Fonts: system-ui, ui-monospace. Icons: Lucide. Triggers on 'Bootstrap-based style', 'Bootstrap-based look', or any request to design something for a Bootstrap-based-branded product. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  core: "2.2"
  dials: "{ density: default, shape: soft, depth: hairline, contrast: standard }"
  accent-scope: "primary actions, links, active and selected states"
  icons: "lucide"
  overrides: "control-height = 38px — Matches the reference: Bootstrap buttons and fields are 38px (16px text at 1.5 line height, 6px padding, 1px border); input-border = #6c757d — Accessibility: Bootstrap's default field border #dee2e6 is 1.3:1 on white; gray-600 #6c757d reaches 3:1 (WCAG 1.4.11); link-color = #0a58ca — Accessibility: Bootstrap's link blue #0d6efd is 4.27:1 on its #f8f9fa section background; its own link-hover blue #0a58ca reaches 4.5:1 everywhere; focus-ring = 2px solid #0d6efd, 2px outside — Accessibility: Bootstrap's default focus glow is the primary at 25% opacity (about 1.4:1); a solid primary ring reaches 3:1 (WCAG 2.4.13); radius-control-sm = 4px — Matches the reference: Bootstrap small buttons and fields step down to 4px corners; radius-control-lg = 8px — Matches the reference: Bootstrap large buttons and fields step up to 8px corners"
---

# Bootstrap-based — Design System Skill

> **Source and licence.** Based on the Bootstrap 5.3.9 (https://github.com/twbs/bootstrap), licensed under [MIT License](https://github.com/twbs/bootstrap/blob/main/LICENSE). Colour, type, spacing and component values read from Bootstrap 5.3.9 dist/css/bootstrap.css and mapped onto Celestial core tokens and ladders. Field borders and the focus ring are changed to meet WCAG 2.2 AA (see overrides). All wording is original. Bootstrap is a project of The Bootstrap Authors. This skill is not made or endorsed by the Bootstrap team.

A neutral web interface language adapted from Bootstrap 5.3: a single confident blue (#0d6efd) for primary actions and links, a gray secondary (#6c757d), status colours for success, warning, danger and info, and gray neutrals on a white page. Text is set in the visitor's system font at 16px with 1.5 line height; headings are weight 500 from 40px down to 16px, with light display sizes for heroes.

Shapes are quiet: 6px corners on buttons, fields, cards and menus, 1px hairlines, and shadows only on menus and dialogs. It suits admin screens, internal tools, documentation sites and simple product pages where familiarity matters more than a distinctive brand.

Values are Bootstrap 5.3.9's, read from its published CSS. The field border and focus ring are deliberately stronger than Bootstrap's defaults so the skill meets WCAG 2.2 AA. Fonts are the visitor's system font stack. Bootstrap Icons (MIT) suit this skill; Lucide is the Celestial default and has the same line style.

---

## Where these values come from
- **From the references:** exact colours, fonts, corner radii, sizes and the main button are taken from the website https://getbootstrap.com/ (Bootstrap 5.3.9, MIT License).
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v2.2:** spacing, grid, motion and the accessibility minimums.
- **Off the core ladders:** 6 values (listed under `overrides` in the frontmatter, each with its reason).

## Brand Personality

| Trait | Expression |
|---|---|
| **Familiar** | Patterns people already know how to use: a blue primary, gray secondary, outlined fields and plain cards. |
| **Neutral** | The system font and gray neutrals, so the product content leads. |
| **Practical** | Dense enough for admin screens and tables, readable enough for documentation. |
| **Plain-spoken** | Short sentence-case labels and direct help text. |

Tone of voice: Plain and practical: sentence-case labels, verbs on buttons, one short sentence of help under a field, no exclamation marks.

**Logo** — a placeholder — an initial tile on the accent (`#0d6efd`) — until the brand's own logo is added followed by the wordmark **Bootstrap-based** set in a bold grotesk (Inter 700, −0.03em tracking). Keep clear space equal to the mark's width; never stretch, outline or recolour the mark.

Sample copy in the brand voice: eyebrow `Getting started` · headline "Ship the admin screen today" · body "Start from familiar parts — forms, tables, cards and alerts — and change only what your product needs." · CTA "Create project" · stat "38px standard control height".

---

## Color Tokens

```css
:root {
  /* Palette */
  --bootstrap-page-background: #ffffff;   /* page background */
  --bootstrap-card-surface: #ffffff;   /* card surface — cards, inputs and menus (outlined, not filled) */
  --bootstrap-section-band: #f8f9fa;   /* section band — tertiary background: alternating sections, table stripes */
  --bootstrap-secondary-surface: #e9ecef;   /* secondary surface — wells, disabled fields, progress tracks */
  --bootstrap-ink-text: #212529;   /* ink text — headings */
  --bootstrap-body-text: #212529;   /* body text */
  --bootstrap-muted-text: #595c5f;   /* muted text — secondary text, help text and captions (the body colour at 75%) */
  --bootstrap-border: #dee2e6;   /* border — hairlines, card, table and divider borders */
  --bootstrap-input-border: #6c757d;   /* input border — fields, selects, checkboxes and radios (3:1) */
  --bootstrap-brand-accent: #0d6efd;   /* brand accent — primary buttons, active and selected fills, the logo tile */
  --bootstrap-primary-button: #0d6efd;   /* primary button — the main action, with a white label */
  --bootstrap-link: #0a58ca;   /* link — text links and selected text (Bootstrap's link-hover blue, 4.5:1 on every background) */
  --bootstrap-primary-button-hover: #0b5ed7;   /* primary button hover */
  --bootstrap-primary-button-pressed: #0a58ca;   /* primary button pressed — and link hover */
  --bootstrap-secondary-brand-colour: #6c757d;   /* secondary brand colour — secondary buttons and quieter actions */
  --bootstrap-focus-ring: #0d6efd;   /* focus ring — solid, 2px outside the control */
  --bootstrap-success: #198754;   /* success — text, icons and success buttons */
  --bootstrap-warning: #664d03;   /* warning — text and icons */
  --bootstrap-warning-fill: #ffc107;   /* warning fill — warning badges and alert accents, always with dark text (graphics) */
  --bootstrap-error: #dc3545;   /* error — text, icons, field borders and destructive buttons */
  --bootstrap-info: #055160;   /* info — text and icons */

  /* Semantic roles (derived from the palette above) */
  --bootstrap-bg:        #ffffff;
  --bootstrap-surface:   #ffffff;
  --bootstrap-band:      #f8f9fa;
  --bootstrap-ink:       #212529;
  --bootstrap-ink-2:     #212529;
  --bootstrap-muted:     #595c5f;
  --bootstrap-line:      #dee2e6;
  --bootstrap-accent:    #0d6efd;
  --bootstrap-on-accent: #ffffff;
  --bootstrap-secondary: #6c757d;
  --bootstrap-button:    #0d6efd;
  --bootstrap-on-button: #ffffff;
  --bootstrap-ok:        #198754;
  --bootstrap-warn:      #664d03;
  --bootstrap-bad:       #dc3545;
}
```

**Palette rules**

- Page is `#ffffff`; cards and panels sit on `#ffffff`; use `#f8f9fa` for alternating bands and wells. Never drift the neutrals warmer or cooler than these.
- Text is `#212529` for headings, `#212529` for body and `#595c5f` for captions and placeholders. Hairlines are `#dee2e6`.
- The primary brand colour `#0d6efd` fills the primary action; it appears only in these roles: primary actions, links, active and selected states. One primary action per screen; the secondary `#6c757d` balances it.
- Status colours (`#198754` success, `#664d03` warning, `#dc3545` danger) mean state, never decoration.
- Flat with 1px hairlines. Only menus, popovers and dialogs lift, with a soft 0 8px 16px shadow at 15%.

---

## Typography

| Role | Font | Weight | Notes |
|---|---|---|---|
| **Display / H1–H3** | system-ui | 500 | letter-spacing 0em, line-height 1.05–1.1 |
| **Body / UI / H4–H6** | system-ui | 400 (500 for emphasis) | 15–16px, line-height 1.5 |
| **Labels / eyebrows / code** | ui-monospace | 400–500 | 11–12px, +0.06em tracking, uppercase eyebrows |

```css
--font-display: 'system-ui', system-ui, sans-serif;
--font-body:    'system-ui', system-ui, sans-serif;
--font-mono:    'ui-monospace', ui-monospace, monospace;
```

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

Everything structural follows **Celestial core v2.2** (`references/core.md`): the 4px spacing scale, the 12-column grid and breakpoints, control and radius ladders, elevation levels, motion durations, accessibility minimums, component anatomy and states. This file never restates core; it records only where Bootstrap-based sits on each ladder.

| Dial | Bootstrap-based | Sets |
|---|---|---|
| Density | Default | control height 38px, padding step, base font size, table row height |
| Shape | Soft | control radius 6px, card radius 6px, chip radius |
| Depth | Hairline | elevation mode: Hairline only, border width 1px |
| Contrast | Standard | ink steps, display weight 500, accent intensity |

```css
--control-height: {core.control.38};
--radius-control: {core.radius.6};
--radius-card:    {core.radius.6};
--rule-style:     solid 1px;
```

- Accent scope: **primary actions, links, active and selected states** — the accent appears in this role and nowhere else.
- 6px corners on buttons, fields, cards, menus and badges; 4px on small controls, 8px on large ones; full pills only for pill badges. Max content width 1200px.
- One filled blue primary per view, gray secondary and outlined buttons beside it. Fields are white with a gray border and 6px corners; cards are white with a hairline border and no shadow.

**Overrides** (off-ladder values, each with a reason):
- `control-height` = 38px — Matches the reference: Bootstrap buttons and fields are 38px (16px text at 1.5 line height, 6px padding, 1px border)
- `input-border` = #6c757d — Accessibility: Bootstrap's default field border #dee2e6 is 1.3:1 on white; gray-600 #6c757d reaches 3:1 (WCAG 1.4.11)
- `link-color` = #0a58ca — Accessibility: Bootstrap's link blue #0d6efd is 4.27:1 on its #f8f9fa section background; its own link-hover blue #0a58ca reaches 4.5:1 everywhere
- `focus-ring` = 2px solid #0d6efd, 2px outside — Accessibility: Bootstrap's default focus glow is the primary at 25% opacity (about 1.4:1); a solid primary ring reaches 3:1 (WCAG 2.4.13)
- `radius-control-sm` = 4px — Matches the reference: Bootstrap small buttons and fields step down to 4px corners
- `radius-control-lg` = 8px — Matches the reference: Bootstrap large buttons and fields step up to 8px corners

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

*As the reference shows it — In Bootstrap: a 38px button with 6px corners, a 16px regular-weight label and 12px side padding; small and large sizes step to 4px and 8px corners.*

**Primary button** — bg `#0d6efd`, text `#ffffff`, height 38px, padding 0 12px, radius 6px, 16px system-ui 400; hover `#0b5ed7`; focus-visible 2px `#0d6efd` ring; disabled at 45% opacity.

**States** (core anatomy, brand values) — hover `#0b5ed7` (label 5.8:1), active `#0a58ca` + 1px nudge, focus-visible 2px `#0d6efd` ring offset 2px (4.5:1 on the page, never removed), disabled at 45% opacity with `aria-disabled`, loading keeps the label with `aria-busy`. Secondary (`#6c757d`) hovers to `#5d656c` and presses to `#52595f`; outline hovers to `#f0f1f2` and presses to `#e5e6e8` with its border unchanged; dark hovers to `#4d5154`; ghost hovers to `#f2f2f2` and presses to `#e9e9ea`. Focus, disabled and loading are the same for every type. Fields: hover border `#212529`, focus border + 3px soft ring in the focus colour, error `#dc3545` border plus icon and written fix, success `#198754`, disabled on `#f8f9fa`. Transitions 120ms; none under prefers-reduced-motion; 44px touch targets on mobile.

**Secondary button** — bg `#6c757d`, text `#ffffff`, same geometry; hover `#5d656c`. **Outline** — transparent, 1px `#6c757d` border, text `#212529`; hover `#f0f1f2`. **Ghost** — no border, hover bg `#f2f2f2`.

*As the reference shows it — In Bootstrap: a white 38px field with 6px corners and 12px side padding; this skill draws its border in gray #6c757d so it reaches 3:1.*

**Input** — height 38px, padding 0 12px, bg `#ffffff`, 1px `#6c757d`, radius 6px, 16px, placeholder `#595c5f`; focus border `#0d6efd` + 3px soft ring; error border `#dc3545`; helper text 12px `#595c5f` below, never in a tooltip.

**Select / menu** — same shell as input with a trailing chevron; menu on `#ffffff` with 3px corners and the overlay shadow; selected row on `#f8f9fa` with a check.

**Checkbox / radio / toggle** — 16px box with 4px corners (radio round), filled `#0d6efd` when on; toggle 36×20 pill, knob white, on = `#0d6efd`.

**Chip / badge** — 28px chip and 24px badge, padding 0 10px, radius 6px, 12px 700, soft tint of the semantic colour with its text colour; a dot before the label for live states.

*As the reference shows it — In Bootstrap: a white card with a 1px hairline border, 6px corners, 16px padding and no shadow.*

**Card** — bg `#ffffff`, 1px `#dee2e6`, radius 6px, padding 16px, shadow `none`; a heading, body copy, and at most one action.

**Table** — header row 12px uppercase mono in `#595c5f`, rows separated by `#dee2e6`, numerals tabular, status as badges, row actions in a trailing ⋯ menu.

**Alert** — 1px border and soft tint of its semantic colour, 18px icon, bold first sentence, dismiss × at the end; lives in the flow, unlike a toast (dark `#212529` pill, bottom-centre, one undo action).

**Modal / drawer** — `#ffffff`, radius 6px, overlay shadow, 24px padding; destructive confirm uses a `#dc3545` filled button; both close on Escape or a click outside.

**Navigation** — breadcrumbs with chevron separators and the current page in `#212529`; tabs with a 2px `#0d6efd` underline; pagination as 30px square buttons with the current page filled `#212529`.

**App shell** — 52px top bar on `#ffffff` with a pill search, primary action and avatar; a 40px icon rail and a 200px sidebar with 12.5px items, the active item tinted `#ddebff`; the body scrolls beneath a sticky chrome.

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

Admin and internal tools, dashboards with tables and forms, documentation sites and quick product or marketing pages.

---

## Do / Don't

| Do | Don't |
|---|---|
| Use one filled primary button per view; put secondary and cancel actions in gray or outlined buttons beside it. | Do not use Bootstrap's pale default field border; fields must reach 3:1. |
| Write labels and headings in sentence case, and start button labels with a verb. | Do not remove the focus ring or replace it with a faint glow. |
| Put a visible label above every field and one short line of help below it when needed. | Do not put white text on the warning or info fills. |
| Show errors next to the field in the error colour with an icon and a sentence that says how to fix it. | Do not use more than one primary button in a group of actions. |
| Use the warning fill only behind dark text; use the dark warning colour for warning text and icons. | Do not use colour alone to mean success, warning or error; add an icon or text. |
| Keep corners at 6px, with 4px on small controls and 8px on large ones. | Do not use the Bootstrap logo or name in a product's own branding. |
| Lift only menus, popovers and dialogs; keep cards flat with a hairline border. |  |

**Do** — keep the primary for the one main action and the secondary for balance; set headings in system-ui at weight 500 with 0em tracking; use 6px controls and 6px panels everywhere; separate surfaces with tone and hairlines; let status colours mean state.

**Don't** — introduce a third brand colour or a second display face; mix corner radii; add drop shadows or glows; use colour for decoration; centre what the layout family sets left (or vice versa).

---

## Quick-start CSS

```css
:root{--bg:#ffffff;--surface:#ffffff;--band:#f8f9fa;--ink:#212529;--ink-2:#212529;--muted:#595c5f;--line:#dee2e6;--line-strong:#6c757d;--field-border:#6c757d;--accent:#0d6efd;--on-accent:#ffffff;--accent-text:#0b5ed7;--accent-soft:#ddebff;--secondary:#6c757d;--on-secondary:#ffffff;--secondary-text:#5c636a;--button:#0d6efd;--on-button:#ffffff;--button-hover:#0b5ed7;--button-active:#0a58ca;--secondary-bg:#6c757d;--secondary-label:#ffffff;--secondary-border:#6c757d;--secondary-hover:#5d656c;--secondary-active:#52595f;--outline-border:#6c757d;--outline-label:#212529;--outline-hover:#f0f1f2;--outline-active:#e5e6e8;--field-bg:#ffffff;--focus:#0d6efd;--focus-ink:#0d6efd;--focus-width:2px;--focus-offset:2px;--ok:#198754;--warn:#664d03;--bad:#dc3545;--ok-text:#157347;--warn-text:#664d03;--bad-text:#bb2d3b;--on-bad:#ffffff;--font-display:'system-ui', system-ui, sans-serif;--font-body:'system-ui', system-ui, sans-serif;--font-mono:'ui-monospace', ui-monospace, monospace;--display:var(--font-display);--body:var(--font-body);--mono:var(--font-mono);--heading-weight:500;--radius:6px;--r:var(--radius);--radius-card:6px;--rc:var(--radius-card);--shadow:none;--control-height:38px;--button-padding:12px;--button-radius:6px;--button-font:400 16px/1 var(--font-body);--button-tracking:0;--button-case:none;--input-height:38px;--input-padding:12px;--input-radius:6px;--input-border-width:1px;--input-font:400 16px/1.5 var(--font-body);--card-padding:16px;--card-border-width:1px;--badge-height:24px;--badge-padding:10px;--badge-radius:6px;--badge-font:700 12px/1 var(--font-body);--badge-case:none;--body-font:400 16px/1.5 var(--font-body);--nav-height:64px;--border-width:1px;--rule-style:solid 1px}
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
h1{font-size:clamp(43px,6.25vw,80px)} h2{font-size:clamp(28px,3.13vw,40px)} h3{font-size:clamp(23px,2.19vw,28px)}
.logo{display:inline-flex;align-items:center;gap:8px;font:700 19px/1 var(--body);letter-spacing:-.03em}
```

When building for Bootstrap-based: start from this CSS, keep every surface on these tokens, and let the primary carry the eye, with the secondary for balance.

## Brand colours
Two brand colours balance every Bootstrap-based output. **Primary** `#0d6efd` — the primary action, outline buttons (border `#6c757d`, label `#212529`), the logo and the key figure. **Secondary** `#6c757d` — the secondary button (`#6c757d` fill, `#ffffff` label), secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#5c636a` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#0d6efd` → hover `#0b5ed7` → active `#0a58ca`; secondary `#6c757d` → `#5d656c` → `#52595f`; outline fill → `#f0f1f2` → `#e5e6e8`; ghost → `#f2f2f2` → `#e9e9ea`. Focus-visible is a 2px `#0d6efd` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

## Dark mode
Bootstrap-based's dark palette comes from its references. The roles are the same in both modes; only these values change (`modes.dark` in `tokens.json`, the whole file as `assets/tokens.dark.json`, and the `.dark` block in the Tailwind theme). Type, spacing, radius and motion are shared.

| Role | Light | Dark |
|---|---|---|
| Page | `#ffffff` | `#212529` |
| Card surface | `#ffffff` | `#2b3035` |
| Section band | `#f8f9fa` | `#303438` |
| Ink | `#212529` | `#dee2e6` |
| Body text | `#212529` | `#dee2e6` |
| Muted text | `#595c5f` | `#afb3b7` |
| Border | `#dee2e6` | `#495057` |
| Field border | `#6c757d` | `#adb5bd` |
| Brand | `#0d6efd` | `#6ea8fe` |
| Primary button | `#0d6efd` | `#0d6efd` |
| Button label | `#ffffff` | `#ffffff` |
| Secondary | `#6c757d` | `#a7acb1` |
| Focus | `#0d6efd` | `#6ea8fe` |
| Success (fills and icons) | `#198754` | `#75b798` |
| Success text | `#157347` | `#75b798` |
| Warning (fills and icons) | `#664d03` | `#ffda6a` |
| Warning text | `#664d03` | `#ffda6a` |
| Error (fills and icons) | `#dc3545` | `#ea868f` |
| Error text | `#bb2d3b` | `#ea868f` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
- **Photography:** plain product screenshots and simple, well-lit photos; no heavy filters.
- **Illustration:** sparing, flat and in the primary blue with gray.
- **Icons:** 16px line icons in the text colour, beside labels and in buttons.
- **Text over images:** only on a dark overlay that keeps text at 4.5:1.

### Photos
Chosen from the photo library to fit the brand (search: “web developer workspace laptop”). Show each from its link and keep its credit beside it; never copy the file into the product.

- **Hero** — Laptop with code, headphones, phone, and mouse on desk. Photo by [Daniil Komov](https://unsplash.com/@dkomow?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1763568258320-c954a19683e3?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8MTF8fHdlYiUyMGRldmVsb3BlciUyMHdvcmtzcGFjZSUyMGxhcHRvcHxlbnwxfDB8fHwxNzk2Njk3OTc2fDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **Feature** — black laptop computer turned on on table. Photo by [James Harrison](https://unsplash.com/@jstrippa?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1587620962725-abab7fe55159?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8NHx8d2ViJTIwZGV2ZWxvcGVyJTIwd29ya3NwYWNlJTIwbGFwdG9wfGVufDF8MHx8fDE3OTY2OTc5NzZ8MA&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **People** — man programming using laptop. Photo by [Danial Igdery](https://unsplash.com/@ricaros?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1534665482403-a909d0d97c67?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8MTB8fHdlYiUyMGRldmVsb3BlciUyMHdvcmtzcGFjZSUyMGxhcHRvcHxlbnwxfDB8fHwxNzk2Njk3OTc2fDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80

### Illustration files
Original illustrations drawn from this skill's tokens in its flat two-tone shapes style — the accent only where it marks the one thing that matters, corners from the shape dial. Use them as they are or as the model for new ones.

- **Hero** — [`assets/illustrations/hero.svg`](assets/illustrations/hero.svg) · dark: [`assets/illustrations/hero-dark.svg`](assets/illustrations/hero-dark.svg)
- **Feature** — [`assets/illustrations/feature.svg`](assets/illustrations/feature.svg) · dark: [`assets/illustrations/feature-dark.svg`](assets/illustrations/feature-dark.svg)
- **Spot** — [`assets/illustrations/spot.svg`](assets/illustrations/spot.svg) · dark: [`assets/illustrations/spot-dark.svg`](assets/illustrations/spot-dark.svg)

## Agent prompt guide
How an AI agent should build anything with Bootstrap-based:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them. Inside a component use its component tokens (`button.primary.background.default`, `input.border.focus`); elsewhere use semantic roles (`color.text.primary`, `color.background.canvas`); never a palette step such as `color.brand.600`.
2. **Actions.** One primary action per view: `#0d6efd` with a `#ffffff` label, 6px corners, 38px tall, 12px side padding, 16px at weight 400. Next most important: the secondary button (`#6c757d` fill, `#ffffff` label). Everything else: outline or ghost.
3. **Type.** Headings in system-ui at weight 500; body in system-ui at 16px; labels in Sentence case.
4. **Surfaces.** Page `#ffffff`, cards `#ffffff` with 6px corners, hairlines `#dee2e6`, field borders `#6c757d`.
5. **Brand colour scope.** `#0d6efd` is for primary actions, links, active and selected states; success `#198754`, warning `#664d03` and error `#dc3545` mean state only, always with words or an icon; as text use their text colours (`#157347`, `#664d03`, `#bb2d3b`), which read 4.5:1 on the page, the cards and their own tints.
6. **States.** Hover `#0b5ed7`, pressed `#0a58ca`, focus a 2px `#0d6efd` ring, disabled at 45%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the Bootstrap-based style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in Bootstrap-based.”
- “Write a launch email in Bootstrap-based's voice with one call to action.”

## Choosing a template
Bootstrap-based ships ready-made templates. When someone asks for a deck, a document, a poster, a banner, a page or a screen, pick one here before you start building.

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
These apply at every level: tokens, components, patterns and templates. Celestial AI follows the same list when it drafts for Bootstrap-based.

1. **Resolve the brand and the core first.** This is Bootstrap-based, on Celestial core v2.2. Read `tokens.json` and this file before you build, and don't mix in another brand's values.
2. **Reuse before you add.** Core components (66, in `references/components.md`) come first. This skill's own components: none yet. Patterns: `pattern:navbar-that-collapses`, `pattern:card-group-with-header-and-footer`, `pattern:list-group-with-counts`, `pattern:input-group-with-feedback`. Templates: none yet, plus the starter screens and documents. Place a component with `<div data-component="<file stem>">` instead of copying its markup; `references/registry.json` says what uses what.
3. **Semantic tokens only.** Inside a component use its component tokens (`button.primary.background.default`); elsewhere semantic roles (`color.text.primary`). Never type a colour, size or font, and never use a palette-only step (listed under *Colour tokens*) for an interface role.
4. **Respect locked values and overrides.** 14 values are locked by core (spacing grid, motion, accessibility, the size ladders). Documented overrides: `control-height` = 38px (Matches the reference: Bootstrap buttons and fields are 38px (16px text at 1.5 line height, 6px padding, 1px border)); `input-border` = #6c757d (Accessibility: Bootstrap's default field border #dee2e6 is 1.3:1 on white; gray-600 #6c757d reaches 3:1 (WCAG 1.4.11)); `link-color` = #0a58ca (Accessibility: Bootstrap's link blue #0d6efd is 4.27:1 on its #f8f9fa section background; its own link-hover blue #0a58ca reaches 4.5:1 everywhere); `focus-ring` = 2px solid #0d6efd, 2px outside (Accessibility: Bootstrap's default focus glow is the primary at 25% opacity (about 1.4:1); a solid primary ring reaches 3:1 (WCAG 2.4.13)); `radius-control-sm` = 4px (Matches the reference: Bootstrap small buttons and fields step down to 4px corners); `radius-control-lg` = 8px (Matches the reference: Bootstrap large buttons and fields step up to 8px corners). Don't change them; if one seems wrong, say so.
5. **Compose from components and patterns.** A pattern is made of components and lists every one it uses (content components such as `core:heading`, `core:text` and `core:image` included). A template is made of components and patterns: mark each section that is a pattern with `data-pattern="<pattern id>"` (this skill's patterns above, or the core ones in `references/patterns.md`, such as `pattern:core-hero`), place a component with `data-component`, and mark any other heading, text, image or logo with `data-content="core:<component>"`. Leave no loose piece: the validator refuses a pattern with no components and a template piece that is neither.
6. **Flag what is missing.** If you need a token, component, pattern or template Bootstrap-based doesn't have, say so and propose it as an extension (a new component with its atomic level and dependencies, a named colour with its job, or an override with a reason). Don't invent it inline.

## Brand assets
### Logo
**Placeholder.** No logo was supplied, so this skill uses an initial tile on the accent and the brand name in the display face. Don’t invent a symbol; replace the placeholder with the brand’s logo files (including its dark-background version) when you have them. The placeholder is `assets/logo-placeholder.svg`.

### Fonts
| Family | Used for | Weights | Source and licence |
|---|---|---|---|
| system-ui | Display, Body | 400, 500, 600, 700 | The system font stack; nothing to install. |
| ui-monospace | Mono | 400 | The system font stack; nothing to install. |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make Bootstrap-based work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.

## Reference files
This file holds what every Bootstrap-based task needs. The detail is in files beside it — open one when a task calls for it:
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

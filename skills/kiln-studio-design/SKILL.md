---
name: kiln-studio-design
description: "Design-system skill for Kiln Studio. Use whenever creating any UI, landing page, dashboard, app screen, document, deck, report, prototype, or graphic that should look like Kiln Studio — A paper-and-ink studio system: very large tight Space Grotesk headlines on off-white paper, hairline rules, 2px corners, mono project credits and one signal orange-red kept for the primary action, links and focus. Use it for a design studio's site, case studies, journal and pitch decks. Fonts: Space Grotesk, Inter, IBM Plex Mono. Icons: Lucide. Triggers on 'Kiln Studio style', 'Kiln Studio look', or any request to design something for a Kiln Studio-branded product. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  core: "2.2"
  dials: "{ density: comfortable, shape: sharp, depth: hairline, contrast: bold }"
  accent-scope: "links, focus and the primary action"
  icons: "lucide"
  overrides: "radius-card = 2px — Matches the reference — the brief sets sharp 2px corners on every surface, below the 8px card step"
---

# Kiln Studio — Design System Skill

Kiln Studio is a paper-and-ink system for an independent brand and digital design studio. Very large Space Grotesk headlines with negative tracking sit on off-white paper, near-black ink carries the text, warm grey mono captions credit the work, and a single signal orange-red marks the one thing to do next. Structure comes from a strict 12-column grid, wide margins and 1px hairlines rather than boxes or shadows.

It is built for marketing surfaces first — the studio site with its project index, case studies, capabilities and journal — and carries over cleanly to new-business decks and written proposals. The same tokens also hold a light client portal or brief form without changing character.

Voice is confident and plain: short sentences, first-person plural, no hype, no exclamation marks. Layout keeps to a strict 12-column grid with wide margins, generous whitespace, hairline-divided sections and full-bleed project imagery; the closing contact band is the only large colour field. The primary button and selected controls use signal orange #d63d10, a deeper shade of the brief's orange, with a white #ffffff label (4.6:1); text links and focus use #bf3b17, which reads 4.5:1 on paper. Deep green #1f3d2b, paper #f6f5f1 and ink #111111 are fixed by the brief; the warm greys, status colours, type scale and 44px control height are plausible placeholders to replace with the studio's own values. No logo was supplied, so the skill shows a placeholder initial tile with the name set in Space Grotesk 600 until the studio adds its own mark; never draw a symbol.

---

## Where these values come from
- **No reference link recorded:** the values come from this skill's own brief or design source (see the introduction), not from a linked website.
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v2.2:** spacing, grid, motion and the accessibility minimums.
- **Off the core ladders:** 1 value (listed under `overrides` in the frontmatter, each with its reason).

## Brand Personality

| Trait | Expression |
|---|---|
| **Confident** | Display headlines set very large and tight in Space Grotesk 600; one statement per screen, no hedging |
| **Restrained** | Paper and ink carry the page; signal orange appears only on the primary action, links and focus |
| **Precise** | Strict 12-column grid, 1px hairlines, 2px corners and mono metadata aligned to the column edges |
| **Work-first** | Full-bleed project imagery and a typographic project index; interface chrome stays out of the way |
| **Credited** | Every project carries mono credits — client, year, scope, team — like a colophon |

Tone of voice: Confident and plain: short declarative sentences, few words, no adjectives the work cannot prove and no exclamation marks.

**Logo** — a placeholder — an initial tile on the accent (`#d63d10`) — until the brand's own logo is added followed by the wordmark **Kiln Studio** set in the display face (Space Grotesk). Keep clear space equal to the mark's width; never stretch, outline or recolour the mark.

Sample copy in the brand voice: eyebrow `001 / STUDIO` · headline "Identities built to be used." · body "We design brands, websites and digital products for companies that would rather be clear than loud." · CTA "Start a project" · stat "140+ identities shipped since 2014".

---

## Color Tokens

```css
:root {
  /* Palette */
  --kiln-brand-accent-primary: #d63d10;   /* brand accent primary — the signal orange for graphics, the active marker, selected controls and the primary action fill */
  --kiln-primary-button: #d63d10;   /* primary button — signal orange fill with a white #ffffff label */
  --kiln-link: #bf3b17;   /* link — orange-red for inline links (4.5:1) */
  --kiln-focus-ring: #bf3b17;   /* focus ring — 2px with a 2px offset */
  --kiln-secondary-brand-colour: #1f3d2b;   /* secondary brand colour — second data series and secondary highlights */
  --kiln-ink-text: #111111;   /* ink text */
  --kiln-page-background: #f6f5f1;   /* page background */
  --kiln-card-surface: #ffffff;   /* card surface — cards, inputs, menus */
  --kiln-muted-text: #686560;   /* muted text — captions, credits, project metadata (warm grey) */
  --kiln-border: #dcd9d1;   /* border — decorative hairline rules and dividers */
  --kiln-input-border: #8c887f;   /* input border — fields, checkboxes and radios (3:1) */
  --kiln-success: #2e6b3a;   /* success — text and icons */
  --kiln-warning: #8a5a00;   /* warning — text and icons */
  --kiln-error: #a8152e;   /* error — text and icons */

  /* Semantic roles (derived from the palette above) */
  --kiln-bg:        #f6f5f1;
  --kiln-surface:   #ffffff;
  --kiln-band:      #ecebe7;
  --kiln-ink:       #111111;
  --kiln-ink-2:     #515150;
  --kiln-muted:     #686560;
  --kiln-line:      #dcd9d1;
  --kiln-accent:    #d63d10;
  --kiln-on-accent: #ffffff;
  --kiln-secondary: #1f3d2b;
  --kiln-button:    #d63d10;
  --kiln-on-button: #ffffff;
  --kiln-ok:        #2e6b3a;
  --kiln-warn:      #8a5a00;
  --kiln-bad:       #a8152e;
}
```

**Palette rules**

- Page is `#f6f5f1`; cards and panels sit on `#ffffff`; use `#ecebe7` for alternating bands and wells. Never drift the neutrals warmer or cooler than these.
- Text is `#111111` for headings, `#515150` for body and `#686560` for captions and placeholders. Hairlines are `#dcd9d1`.
- The primary brand colour `#d63d10` fills the primary action; it appears only in these roles: links, focus and the primary action. One primary action per screen; the secondary `#1f3d2b` balances it.
- Status colours (`#2e6b3a` success, `#8a5a00` warning, `#a8152e` danger) mean state, never decoration.
- Flat: depth comes from 1px hairline rules and the step between paper page and card surface, never from shadows, glows or gradients. Full-bleed photography supplies all the texture.

---

## Typography

| Role | Font | Weight | Notes |
|---|---|---|---|
| **Display / H1–H3** | Space Grotesk | 600 | letter-spacing -.03em, line-height 1.05–1.1 |
| **Body / UI / H4–H6** | Inter | 400 (500 for emphasis) | 15–16px, line-height 1.5 |
| **Labels / eyebrows / code** | IBM Plex Mono | 400–500 | 11–12px, +0.06em tracking, uppercase eyebrows |

```css
--font-display: 'Space Grotesk', system-ui, sans-serif;
--font-body:    'Inter', system-ui, sans-serif;
--font-mono:    'IBM Plex Mono', ui-monospace, monospace;
```

Load from Google Fonts: `https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;600&family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@400&display=swap`

### Type scale

| Token | Size | Line-height | Letter-spacing |
|---|---|---|---|
| display | 56–72px | 1.02 | -.03em |
| h1 | 44px | 1.05 | -.03em |
| h2 | 32–36px | 1.1 | -.03em |
| h3 | 22–28px | 1.15 | -.03em |
| title | 18–20px | 1.3 | 0 |
| body | 15–16px | 1.5 | 0 |
| small | 13–14px | 1.45 | 0 |
| label | 11–12px | 1 | +0.06em, uppercase |

---

## Shape and density — dials on the core ladders

Everything structural follows **Celestial core v2.2** (`references/core.md`): the 4px spacing scale, the 12-column grid and breakpoints, control and radius ladders, elevation levels, motion durations, accessibility minimums, component anatomy and states. This file never restates core; it records only where Kiln Studio sits on each ladder.

| Dial | Kiln Studio | Sets |
|---|---|---|
| Density | Comfortable | control height 44px, padding step, base font size, table row height |
| Shape | Sharp | control radius 2px, card radius 2px, chip radius |
| Depth | Hairline | elevation mode: Hairline only, border width 1px |
| Contrast | Bold | ink steps, display weight 600, accent intensity |

```css
--control-height: {core.control.44};
--radius-control: {core.radius.2};
--radius-card:    {core.radius.2};
--rule-style:     solid 1px;
```

- Accent scope: **links, focus and the primary action** — the accent appears in this role and nowhere else.
- Sharp 2px corners on controls and cards, solid 1px hairline rules for structure, no shadows anywhere Max content width 1440px.
- Primary action: a signal orange #d63d10 button with a white #ffffff label, 2px corners, 44px tall, one step deeper on hover. Secondary actions are outlined on paper; links are underlined in the accent. Cards are white panels with a hairline border and no shadow, an image above a title and a mono credit line. Heroes are one oversized display line, mono metadata and a full-bleed image.

**Overrides** (off-ladder values, each with a reason):
- `radius-card` = 2px — Matches the reference — the brief sets sharp 2px corners on every surface, below the 8px card step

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

*As the reference shows it — The signal orange marks the primary action only, with a white label at weight 600; corners are a sharp 2px.*

**Primary button** — bg `#d63d10`, text `#ffffff`, height 44px, padding 0 20px, radius 2px, 14px Inter 600; hover `#b8340e`; focus-visible 2px `#bf3b17` ring; disabled at 45% opacity.

**States** (core anatomy, brand values) — hover `#b8340e` (label 5.9:1), active `#a22e0c` + 1px nudge, focus-visible 2px `#bf3b17` ring offset 2px (5.0:1 on the page, never removed), disabled at 45% opacity with `aria-disabled`, loading keeps the label with `aria-busy`. Secondary (`#1f3d2b`) hovers to `#1b3425` and presses to `#182e21`; outline hovers to `#f3e3db` and presses to `#f0d4c9` with its border unchanged; dark hovers to `#414141`; ghost hovers to `#e8e7e4` and presses to `#dfdedb`. Focus, disabled and loading are the same for every type. Fields: hover border `#515150`, focus border + 3px soft ring in the focus colour, error `#a8152e` border plus icon and written fix, success `#2e6b3a`, disabled on `#ecebe7`. Transitions 120ms; none under prefers-reduced-motion; 44px touch targets on mobile.

**Secondary button** — bg `#1f3d2b`, text `#ffffff`, same geometry; hover `#1b3425`. **Outline** — transparent, 1px `#d63d10` border, text `#ab310d`; hover `#f3e3db`. **Ghost** — no border, hover bg `#e8e7e4`.

**Input** — height 44px, padding 0 12px, bg `#ffffff`, 1px `#8c887f`, radius 2px, 16px, placeholder `#686560`; focus border `#d63d10` + 3px soft ring; error border `#a8152e`; helper text 12px `#686560` below, never in a tooltip.

**Select / menu** — same shell as input with a trailing chevron; menu on `#ffffff` with 1px corners and the overlay shadow; selected row on `#ecebe7` with a check.

**Checkbox / radio / toggle** — 16px box with 4px corners (radio round), filled `#d63d10` when on; toggle 36×20 pill, knob white, on = `#d63d10`.

**Chip / badge** — 28px chip and 24px badge, padding 0 10px, radius 2px, 12px uppercase 400, soft tint of the semantic colour with its text colour; a dot before the label for live states.

*As the reference shows it — In the brief: 1px hairline rules instead of shadows, sharp 2px corners, imagery carries the colour.*

**Card** — bg `#ffffff`, 1px `#dcd9d1`, radius 2px, padding 24px, shadow `none`; a heading, body copy, and at most one action.

**Table** — header row 12px uppercase mono in `#686560`, rows separated by `#dcd9d1`, numerals tabular, status as badges, row actions in a trailing ⋯ menu.

**Alert** — 1px border and soft tint of its semantic colour, 18px icon, bold first sentence, dismiss × at the end; lives in the flow, unlike a toast (dark `#111111` pill, bottom-centre, one undo action).

**Modal / drawer** — `#ffffff`, radius 2px, overlay shadow, 24px padding; destructive confirm uses a `#a8152e` filled button; both close on Escape or a click outside.

**Navigation** — breadcrumbs with chevron separators and the current page in `#111111`; tabs with a 2px `#d63d10` underline; pagination as 30px square buttons with the current page filled `#111111`.

**App shell** — 52px top bar on `#ffffff` with a pill search, primary action and avatar; a 40px icon rail and a 200px sidebar with 12.5px items, the active item tinted `#f2dbd2`; the body scrolls beneath a sticky chrome.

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

Design and branding studios that need a portfolio site, case studies and pitch material where the work is the colour and the type does the talking.

---

## Do / Don't

| Do | Don't |
|---|---|
| The primary action must be the signal orange #d63d10 button with a white #ffffff label (4.6:1), 2px corners and 44px height, one step deeper on hover — one per screen. | Never set text or links in the fill orange #d63d10; use the darker link orange #bf3b17, which reads 4.5:1 on paper, card and band. |
| The orange must be reserved for the primary action fill, selected controls, the active marker and graphics; links and the focus ring use the darker #bf3b17, and links stay underlined. | Never use shadows, glows or gradients; structure comes from hairlines and the page-to-card step. |
| Display headlines must be Space Grotesk 600 with negative tracking, set in sentence case and never in capitals. | Never round corners beyond 2px or use pill buttons. |
| Captions, credits and project metadata must be IBM Plex Mono, uppercase for eyebrows and tracked at +0.06em. | Never use the deep green #1f3d2b or the success green #2e6b3a interchangeably — green brand panels are not status messages. |
| Sections must be separated by solid 1px hairlines in #dcd9d1 and aligned to the 12-column grid. | Never tint project photography with the accent or place body text over images. |
| Errors must read as a plain sentence in #a8152e saying how to fix it, with the input border switching to the same colour and an icon, not colour alone. | Never draw a symbol for the logo; use the placeholder initial tile until the studio supplies its mark. |
| Every control must show a visible 3:1 focus ring, have a target of at least 24px (44px on touch) and respect reduced motion; text must reach 4.5:1. | Never fill the page with orange blocks or use more than one orange button per screen. |
| Loading states must use a 1px hairline progress line and empty states one plain sentence with a single action; disabled controls sit at 45% opacity. |  |

**Do** — keep the primary for the one main action and the secondary for balance; set headings in Space Grotesk at weight 600 with -.03em tracking; use 2px controls and 2px panels everywhere; separate surfaces with tone and hairlines; let status colours mean state.

**Don't** — introduce a third brand colour or a second display face; mix corner radii; add drop shadows or glows; use colour for decoration; centre what the layout family sets left (or vice versa).

---

## Quick-start CSS

```css
:root{--bg:#f6f5f1;--surface:#ffffff;--band:#ecebe7;--ink:#111111;--ink-2:#515150;--muted:#686560;--line:#dcd9d1;--line-strong:#8c887f;--field-border:#8c887f;--accent:#d63d10;--on-accent:#ffffff;--accent-text:#ab310d;--accent-soft:#f2dbd2;--secondary:#1f3d2b;--on-secondary:#ffffff;--secondary-text:#1f3d2b;--button:#d63d10;--on-button:#ffffff;--button-hover:#b8340e;--button-active:#a22e0c;--secondary-bg:#1f3d2b;--secondary-label:#ffffff;--secondary-border:#1f3d2b;--secondary-hover:#1b3425;--secondary-active:#182e21;--outline-border:#d63d10;--outline-label:#ab310d;--outline-hover:#f3e3db;--outline-active:#f0d4c9;--field-bg:#ffffff;--focus:#bf3b17;--focus-ink:#bf3b17;--focus-width:2px;--focus-offset:2px;--ok:#2e6b3a;--warn:#8a5a00;--bad:#a8152e;--ok-text:#2e6b3a;--warn-text:#835600;--bad-text:#a8152e;--on-bad:#ffffff;--font-display:'Space Grotesk', system-ui, sans-serif;--font-body:'Inter', system-ui, sans-serif;--font-mono:'IBM Plex Mono', ui-monospace, monospace;--display:var(--font-display);--body:var(--font-body);--mono:var(--font-mono);--heading-weight:600;--radius:2px;--r:var(--radius);--radius-card:2px;--rc:var(--radius-card);--shadow:none;--control-height:44px;--button-padding:20px;--button-radius:2px;--button-font:600 14px/1 var(--font-body);--button-tracking:0;--button-case:none;--input-height:44px;--input-padding:12px;--input-radius:2px;--input-border-width:1px;--input-font:400 16px/1.55 var(--font-body);--card-padding:24px;--card-border-width:1px;--badge-height:24px;--badge-padding:10px;--badge-radius:2px;--badge-font:400 12px/1 var(--font-body);--badge-case:uppercase;--body-font:400 16px/1.55 var(--font-body);--nav-height:64px;--border-width:1px;--rule-style:solid 1px}
body { margin:0; background:var(--bg); color:var(--ink); font:var(--body-font); -webkit-font-smoothing:antialiased; }
h1,h2,h3 { font-family:var(--font-display); font-weight:var(--heading-weight); letter-spacing:-.03em; line-height:1; margin:0; }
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
h1{font-size:clamp(56px,10vw,128px)} h2{font-size:clamp(44px,6.88vw,88px)} h3{font-size:clamp(26px,2.81vw,36px)}
.logo{display:inline-flex;align-items:center;gap:8px;font:600 19px/1 var(--display)}
```

When building for Kiln Studio: start from this CSS, keep every surface on these tokens, and let the primary carry the eye, with the secondary for balance.

## Brand colours
Two brand colours balance every Kiln Studio output. **Primary** `#d63d10` — the primary action, outline buttons (border `#d63d10`, label `#ab310d`), the logo and the key figure. **Secondary** `#1f3d2b` — the secondary button (`#1f3d2b` fill, `#ffffff` label), secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#1f3d2b` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#d63d10` → hover `#b8340e` → active `#a22e0c`; secondary `#1f3d2b` → `#1b3425` → `#182e21`; outline fill → `#f3e3db` → `#f0d4c9`; ghost → `#e8e7e4` → `#dfdedb`. Focus-visible is a 2px `#bf3b17` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

## Dark mode
Kiln Studio's dark palette was designed for this skill and checked against the same contrast rules as the light one. The roles are the same in both modes; only these values change (`modes.dark` in `tokens.json`, the whole file as `assets/tokens.dark.json`, and the `.dark` block in the Tailwind theme). Type, spacing, radius and motion are shared.

| Role | Light | Dark |
|---|---|---|
| Page | `#f6f5f1` | `#141212` |
| Card surface | `#ffffff` | `#1f1c1c` |
| Section band | `#ecebe7` | `#292524` |
| Ink | `#111111` | `#ebe9e8` |
| Body text | `#515150` | `#d9d5d4` |
| Muted text | `#686560` | `#aea5a3` |
| Border | `#dcd9d1` | `#363130` |
| Field border | `#8c887f` | `#79706d` |
| Brand | `#d63d10` | `#d63d10` |
| Primary button | `#d63d10` | `#d63d10` |
| Button label | `#ffffff` | `#ffffff` |
| Secondary | `#1f3d2b` | `#78ba92` |
| Focus | `#bf3b17` | `#e96c49` |
| Success (fills and icons) | `#2e6b3a` | `#70c280` |
| Success text | `#2e6b3a` | `#70c280` |
| Warning (fills and icons) | `#8a5a00` | `#e6b04c` |
| Warning text | `#835600` | `#e6b04c` |
| Error (fills and icons) | `#a8152e` | `#ec657c` |
| Error text | `#a8152e` | `#ec657c` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
- **Photography:** full-bleed project imagery — finished identities, websites and products in use — edge to edge, never boxed in decorative frames.
- **Previews:** the project index shows one image on hover; images keep their own colour and are never tinted with the accent.
- **Illustration:** none; the studio's own work is the only illustration.
- **Icons:** sparse Lucide line icons (arrows, external link, plus) at 1.5px stroke in ink.
- **Text over images:** avoided; captions and credits sit below images in mono muted text.

### Illustration files
Original illustrations drawn from this skill's tokens in its flat two-tone shapes style — the accent only where it marks the one thing that matters, corners from the shape dial. Use them as they are or as the model for new ones.

- **Hero** — [`assets/illustrations/hero.svg`](assets/illustrations/hero.svg) · dark: [`assets/illustrations/hero-dark.svg`](assets/illustrations/hero-dark.svg)
- **Feature** — [`assets/illustrations/feature.svg`](assets/illustrations/feature.svg) · dark: [`assets/illustrations/feature-dark.svg`](assets/illustrations/feature-dark.svg)
- **Spot** — [`assets/illustrations/spot.svg`](assets/illustrations/spot.svg) · dark: [`assets/illustrations/spot-dark.svg`](assets/illustrations/spot-dark.svg)

## Agent prompt guide
How an AI agent should build anything with Kiln Studio:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them. Inside a component use its component tokens (`button.primary.background.default`, `input.border.focus`); elsewhere use semantic roles (`color.text.primary`, `color.background.canvas`); never a palette step such as `color.brand.600`.
2. **Actions.** One primary action per view: `#d63d10` with a `#ffffff` label, 2px corners, 44px tall, 20px side padding, 14px at weight 600. Next most important: the secondary button (`#1f3d2b` fill, `#ffffff` label). Everything else: outline or ghost.
3. **Type.** Headings in Space Grotesk at weight 600; body in Inter at 16px; labels in UPPERCASE.
4. **Surfaces.** Page `#f6f5f1`, cards `#ffffff` with 2px corners, hairlines `#dcd9d1`, field borders `#8c887f`.
5. **Brand colour scope.** `#d63d10` is for links, focus and the primary action; success `#2e6b3a`, warning `#8a5a00` and error `#a8152e` mean state only, always with words or an icon; as text use their text colours (`#2e6b3a`, `#835600`, `#a8152e`), which read 4.5:1 on the page, the cards and their own tints.
6. **States.** Hover `#b8340e`, pressed `#a22e0c`, focus a 2px `#bf3b17` ring, disabled at 45%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the Kiln Studio style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in Kiln Studio.”
- “Write a launch email in Kiln Studio's voice with one call to action.”

## Choosing a template
Kiln Studio ships ready-made templates. When someone asks for a deck, a document, a poster, a banner, a page or a screen, pick one here before you start building.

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
| **Case Study** (`case-study`) | Marketing page (custom) | A single project page for the studio website: the case-study hero with credits, a full-bleed image, challenge / approach / outcome, three result figures, a clie | `templates/custom/case-study.html` |

**How to choose**
1. **They named one.** If the request names a template by its name, id or file (“use presentation-16x9”), use it without asking.
2. **One fits.** If exactly one template matches the kind of thing asked for (“create a presentation” → a Presentation), use it and say which one in a short line.
3. **Several fit.** If more than one matches — two presentations, a print and a digital version, a standard and a custom template — and the request doesn't settle it (“for Instagram” settles the social post), ask before you build. Give each option's name and what it is for, plus “none, build from scratch”. Use your tool's question or choice feature if it has one; otherwise ask with a numbered list and wait for the answer. Ask once, then go.
4. **None fits.** Build from the tokens and the rules in this skill (`references/outputs.md` for decks, documents and print; `references/templates.md` for pages and screens) and say that no template was used.

**Using the template you chose.** Open its file and keep its structure, sections and order; replace the sample copy and data with the person's content; take every colour, font and size from the tokens. For PowerPoint, Keynote, Google Slides, Word or Google Docs, rebuild the same layout in that format. If a listed file isn't beside this skill, use the nearest variant of the same kind (the digital version of a print template, for example).

## AI generation rules
These apply at every level: tokens, components, patterns and templates. Celestial AI follows the same list when it drafts for Kiln Studio.

1. **Resolve the brand and the core first.** This is Kiln Studio, on Celestial core v2.2. Read `tokens.json` and this file before you build, and don't mix in another brand's values.
2. **Reuse before you add.** Core components (66, in `references/components.md`) come first. This skill's own components: `component:project-figure`, `component:quote-band`, `component:next-project-link`. Patterns: `pattern:project-index`, `pattern:case-study-hero-with-credits`, `pattern:numbered-process-steps`, `pattern:client-wall`, `pattern:contact-band`. Templates: `template:case-study`, plus the starter screens and documents. Place a component with `<div data-component="<file stem>">` instead of copying its markup; `references/registry.json` says what uses what.
3. **Semantic tokens only.** Inside a component use its component tokens (`button.primary.background.default`); elsewhere semantic roles (`color.text.primary`). Never type a colour, size or font, and never use a palette-only step (listed under *Colour tokens*) for an interface role.
4. **Respect locked values and overrides.** 14 values are locked by core (spacing grid, motion, accessibility, the size ladders). Documented overrides: `radius-card` = 2px (Matches the reference — the brief sets sharp 2px corners on every surface, below the 8px card step). Don't change them; if one seems wrong, say so.
5. **Compose from components and patterns.** A pattern is made of components and lists every one it uses (content components such as `core:heading`, `core:text` and `core:image` included). A template is made of components and patterns: mark each section that is a pattern with `data-pattern="<pattern id>"` (this skill's patterns above, or the core ones in `references/patterns.md`, such as `pattern:core-hero`), place a component with `data-component`, and mark any other heading, text, image or logo with `data-content="core:<component>"`. Leave no loose piece: the validator refuses a pattern with no components and a template piece that is neither.
6. **Flag what is missing.** If you need a token, component, pattern or template Kiln Studio doesn't have, say so and propose it as an extension (a new component with its atomic level and dependencies, a named colour with its job, or an override with a reason). Don't invent it inline.

## Brand assets
### Logo
**Placeholder.** No logo was supplied, so this skill uses an initial tile on the accent and the brand name in the display face. Don’t invent a symbol; replace the placeholder with the brand’s logo files (including its dark-background version) when you have them. The placeholder is `assets/logo-placeholder.svg`.

### Fonts
| Family | Used for | Weights | Source and licence |
|---|---|---|---|
| Space Grotesk | Display | 400, 600 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Space+Grotesk |
| Inter | Body | 400, 500, 600, 700 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Inter |
| IBM Plex Mono | Mono | 400 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/IBM+Plex+Mono |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make Kiln Studio work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.

## Reference files
This file holds what every Kiln Studio task needs. The detail is in files beside it — open one when a task calls for it:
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

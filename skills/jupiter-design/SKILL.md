---
name: jupiter-design
description: "Design-system skill for Jupiter Admin Kit. Use whenever creating any UI, landing page, dashboard, app screen, document, deck, report, prototype, or graphic that should look like Jupiter Admin Kit — An admin kit of 36 ready templates across eight areas — operations, billing, CRM, inventory, support, analytics, team and account — in one calm shell: Public Sans at 14px, blue-grey hairlines, 6px corners, a blue-grey primary and its complement, terracotta, as the secondary brand colour. Fonts: Public Sans, JetBrains Mono. Icons: Lucide. Triggers on 'Jupiter Admin Kit style', 'Jupiter Admin Kit look', or any request to design something for a Jupiter Admin Kit-branded product. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  core: "2.2"
  dials: "{ density: compact, shape: soft, depth: hairline, contrast: standard }"
  accent-scope: "primary blue-grey for actions and data (links in its deeper shade); secondary terracotta for the second series and highlights"
  icons: "lucide"
---

# Jupiter Admin Kit — Design System Skill

Jupiter Admin Kit is an original admin design system with 36 ready templates across eight areas: Operations, Billing, CRM, Inventory, Support, Analytics, Team and Account (sign-in and error pages). Every area uses the same shell, components and numbers, so a new screen starts from a template rather than a blank page.

It suits internal tools and admin products first: overviews, long tables, boards, detail pages, forms and settings. It also covers the help and docs pages that sit beside them, using the same type and blue-grey.

Original brand created for Celestial. Two brand colours balance each other: polar blue-grey #507992 is the primary (buttons, focus, the first data series and every neutral, which are shades of it; inline links take its deeper shade #3e6077 so they read 4.5:1 on every surface), and its complement terracotta #a8562f is the secondary (the second data series, highlights and secondary badges). Use roughly four parts blue-grey to one part terracotta; never two terracotta buttons. Status colours always come with an icon and text. Values were chosen for this skill, not taken from any template or kit.

---

## Where these values come from
- **No reference link recorded:** the values come from this skill's own brief or design source (see the introduction), not from a linked website.
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v2.2:** spacing, grid, motion and the accessibility minimums.

## Brand Personality

| Trait | Expression |
|---|---|
| **Calm** | Two brand colours in balance: blue-grey for structure and actions, terracotta for what stands out; colour is kept for actions and data, never decoration. |
| **Exact** | Tabular figures, every number shown with its comparison, units always written. |
| **Orderly** | One shell for every area: the same sidebar, filter bar, table and detail sheet everywhere. |
| **Quietly confident** | Short labels in sentence case; one primary action per screen. |

Tone of voice: Plain operator language in sentence case: name the thing and the number ('Open requests', '12 due today'). No exclamation marks; changes written as '+4.2% on last week'.

**Logo** — the supplied mark (SVG, takes currentColor unless it carries its own fill) followed by the wordmark **Jupiter Admin Kit** set in a bold grotesk (Inter 700, −0.03em tracking). Keep clear space equal to the mark's width; never stretch, outline or recolour the mark.

Sample copy in the brand voice: eyebrow `Operations` · headline "Every admin screen, one calm kit." · body "36 ready templates — overviews, tables, boards, records, forms and account pages — in the same shell, filters and numbers." · CTA "Open the kit" · stat "1,284 requests closed this week".

---

## Color Tokens

```css
:root {
  /* Palette */
  --jupiter-page-background: #ffffff;   /* page background */
  --jupiter-card-surface: #ffffff;   /* card surface */
  --jupiter-sidebar-nav: #eef3f6;   /* sidebar / nav (raised) */
  --jupiter-muted-surface: #f3f6f8;   /* muted surface — table headers, wells */
  --jupiter-border: #dbe3e9;   /* border — decorative hairlines and dividers */
  --jupiter-ink: #1c2830;   /* ink (headings) */
  --jupiter-body-text: #34434d;   /* body text */
  --jupiter-muted-text: #586873;   /* muted text — captions, helper, placeholder */
  --jupiter-input-border: #8796a1;   /* input border — fields, checkboxes, radios (3:1) */
  --jupiter-primary-button: #507992;   /* primary button (brand blue-grey) */
  --jupiter-primary-button-hover: #3e6077;   /* primary button hover */
  --jupiter-focus-ring: #507992;   /* focus ring */
  --jupiter-accent: #507992;   /* accent — data series 1 */
  --jupiter-link: #3e6077;   /* link — inline text links */
  --jupiter-secondary-brand-colour: #a8562f;   /* secondary brand colour (terracotta) — data series 2, highlights, secondary badges */
  --jupiter-data-series-3: #6f8fa5;   /* data series 3 (light blue-grey, graphics only) */
  --jupiter-data-series-4: #2f4f63;   /* data series 4 (deep blue-grey, graphics only) */
  --jupiter-secondary-tint: #f6e9e3;   /* secondary tint (fill only) */
  --jupiter-success: #1e7a3e;   /* success — text and icons */
  --jupiter-warning: #8a5a00;   /* warning — text and icons */
  --jupiter-error: #b42318;   /* error — text and icons */

  /* Semantic roles (derived from the palette above) */
  --jupiter-bg:        #ffffff;
  --jupiter-surface:   #ffffff;
  --jupiter-band:      #f3f6f8;
  --jupiter-ink:       #1c2830;
  --jupiter-ink-2:     #34434d;
  --jupiter-muted:     #586873;
  --jupiter-line:      #dbe3e9;
  --jupiter-accent:    #507992;
  --jupiter-on-accent: #ffffff;
  --jupiter-secondary: #a8562f;
  --jupiter-button:    #507992;
  --jupiter-on-button: #ffffff;
  --jupiter-ok:        #1e7a3e;
  --jupiter-warn:      #8a5a00;
  --jupiter-bad:       #b42318;
}
```

**Palette rules**

- Page is `#ffffff`; cards and panels sit on `#ffffff`; use `#f3f6f8` for alternating bands and wells. Never drift the neutrals warmer or cooler than these.
- Text is `#1c2830` for headings, `#34434d` for body and `#586873` for captions and placeholders. Hairlines are `#dbe3e9`.
- The primary brand colour `#507992` fills the primary action; it appears only in these roles: primary blue-grey for actions and data (links in its deeper shade); secondary terracotta for the second series and highlights. One primary action per screen; the secondary `#a8562f` balances it.
- Status colours (`#1e7a3e` success, `#8a5a00` warning, `#b42318` danger) mean state, never decoration.
- Flat work areas. Cards are white with a 1px #dbe3e9 border; the sidebar sits one blue-grey step (#eef3f6). Menus, popovers and the detail sheet take a soft 0 6px 20px shadow at 8%.

---

## Typography

| Role | Font | Weight | Notes |
|---|---|---|---|
| **Display / H1–H3** | Public Sans | 600 | letter-spacing -.02em, line-height 1.05–1.1 |
| **Body / UI / H4–H6** | Public Sans | 400 (500 for emphasis) | 15–16px, line-height 1.5 |
| **Labels / eyebrows / code** | JetBrains Mono | 400–500 | 11–12px, +0.06em tracking, uppercase eyebrows |

```css
--font-display: 'Public Sans', system-ui, sans-serif;
--font-body:    'Public Sans', system-ui, sans-serif;
--font-mono:    'JetBrains Mono', ui-monospace, monospace;
```

Load from Google Fonts: `https://fonts.googleapis.com/css2?family=Public+Sans&family=JetBrains+Mono&display=swap`

### Type scale

| Token | Size | Line-height | Letter-spacing |
|---|---|---|---|
| display | 56–72px | 1.02 | -.02em |
| h1 | 44px | 1.05 | -.02em |
| h2 | 32–36px | 1.1 | -.02em |
| h3 | 22–28px | 1.15 | -.02em |
| title | 18–20px | 1.3 | 0 |
| body | 15–16px | 1.5 | 0 |
| small | 13–14px | 1.45 | 0 |
| label | 11–12px | 1 | +0.06em, uppercase |

---

## Shape and density — dials on the core ladders

Everything structural follows **Celestial core v2.2** (`references/core.md`): the 4px spacing scale, the 12-column grid and breakpoints, control and radius ladders, elevation levels, motion durations, accessibility minimums, component anatomy and states. This file never restates core; it records only where Jupiter Admin Kit sits on each ladder.

| Dial | Jupiter Admin Kit | Sets |
|---|---|---|
| Density | Compact | control height 36px, padding step, base font size, table row height |
| Shape | Soft | control radius 6px, card radius 12px, chip radius |
| Depth | Hairline | elevation mode: Hairline only, border width 1px |
| Contrast | Standard | ink steps, display weight 600, accent intensity |

```css
--control-height: {core.control.36};
--radius-control: {core.radius.6};
--radius-card:    {core.radius.12};
--rule-style:     solid 1px;
```

- Accent scope: **primary blue-grey for actions and data (links in its deeper shade); secondary terracotta for the second series and highlights** — the accent appears in this role and nowhere else.
- 6px controls, 12px cards, 1px blue-grey hairlines; no shadow on cards, a soft shadow on menus and sheets only Max content width 1280px.
- A 36px blue-grey primary button with 6px corners and white label; a terracotta secondary button for the second action, with outline and quiet variants for lesser ones. Inputs are 36px with a 1px #8796a1 border that turns blue-grey with a 3px soft ring on focus. Tables are 40px rows with a muted header, tabular figures and a filter bar above.


---

## Marketing page layout

Layout family: **product-led — hero, product frame, section cards**.

1. **Nav** — the mark and the wordmark **Jupiter Admin Kit** left; one filled 6px button and a bordered icon button right. No links, no border.
2. **Hero, left-aligned** — two-line H1 at weight 400 ending in a full stop, a short muted lead, then the primary and the secondary button.
3. **Product frame** — full-width card on a blurred greyscale backdrop; the app screenshot inset with a hairline border: sidebar, node-graph canvas, chat panel.
4. **Logo wall** — "Trusted by technical teams at" in muted text, monochrome logos.
5. **Section card** — a media well holding the centred prompt pill, then a 22px title ending in a full stop and muted copy.
6. **Feature intro + 2×2 grid** — thin-line icon in a well → 18px H3 → muted copy.
7. **Feature section cards** — media well with a screenshot, title, copy and a plain `Explore … →` link.
8. **CTA** — centred H2 with a filled and a hairline button; **Footer** — hairline rule, seven sentence-case columns, copyright in muted text.

---

## Components

**Primary button** — bg `#507992`, text `#ffffff`, height 36px, padding 0 14px, radius 6px, 14px Public Sans 500; hover `#3e6077`; focus-visible 2px `#507992` ring; disabled at 45% opacity.

**States** (core anatomy, brand values) — hover `#3e6077` (label 6.7:1), active `#375469` + 1px nudge, focus-visible 2px `#507992` ring offset 2px (4.7:1 on the page, never removed), disabled at 45% opacity with `aria-disabled`, loading keeps the label with `aria-busy`. Secondary (`#a8562f`) hovers to `#904a28` and presses to `#804124`; outline hovers to `#eef2f4` and presses to `#e0e7eb` with its border in `#44677c`; dark hovers to `#495359`; ghost hovers to `#f1f2f3` and presses to `#e8eaea`. Focus, disabled and loading are the same for every type. Fields: hover border `#34434d`, focus border + 3px soft ring in the focus colour, error `#b42318` border plus icon and written fix, success `#1e7a3e`, disabled on `#f3f6f8`. Transitions 120ms; none under prefers-reduced-motion; 44px touch targets on mobile.

**Secondary button** — bg `#a8562f`, text `#ffffff`, same geometry. **Outline** — transparent, 1px `#507992` border, text `#44677c`; hover bg `#f3f6f8`. **Ghost** — no border, hover bg `#f3f6f8`.

**Input** — height 36px, bg `#ffffff`, 1px `#8796a1`, radius 6px, placeholder `#586873`; focus border `#507992` + 3px soft ring; error border `#b42318`; helper text 12px `#586873` below, never in a tooltip.

**Select / menu** — same shell as input with a trailing chevron; menu on `#ffffff` with 6px corners and the overlay shadow; selected row on `#f3f6f8` with a check.

**Checkbox / radio / toggle** — 16px box with 4px corners (radio round), filled `#507992` when on; toggle 36×20 pill, knob white, on = `#507992`.

**Chip / badge** — 28px chip and 24px badge, radius 6px, soft tint of the semantic colour with its text colour; a dot before the label for live states.

**Card** — bg `#ffffff`, 1px `#dbe3e9`, radius 12px, padding 16px, shadow `none`; a heading, body copy, and at most one action.

**Table** — header row 12px uppercase mono in `#586873`, rows separated by `#dbe3e9`, numerals tabular, status as badges, row actions in a trailing ⋯ menu.

**Alert** — 1px border and soft tint of its semantic colour, 18px icon, bold first sentence, dismiss × at the end; lives in the flow, unlike a toast (dark `#1c2830` pill, bottom-centre, one undo action).

**Modal / drawer** — `#ffffff`, radius 12px, overlay shadow, 24px padding; destructive confirm uses a `#b42318` filled button; both close on Escape or a click outside.

**Navigation** — breadcrumbs with chevron separators and the current page in `#1c2830`; tabs with a 2px `#507992` underline; pagination as 30px square buttons with the current page filled `#1c2830`.

**App shell** — 52px top bar on `#ffffff` with a pill search, primary action and avatar; a 40px icon rail and a 200px sidebar with 12.5px items, the active item tinted `#e7ecf0`; the body scrolls beneath a sticky chrome.

---

## Applications

Jupiter Admin Kit is a multi-app console. One shell — 52px top bar (app name, ⌘K search, notifications, theme switcher), a 232px sidebar grouped by app, and a scrolling body — hosts every category below. Each group's first item is its dashboard; every screen is assembled from the same components above.

| App | Screens |
|---|---|
| **Operations** | Overview (dashboard), Requests (list), Request (detail), Request board (kanban), Schedule (calendar), New request (form) |
| **Billing** | Overview (dashboard), Invoices (list), Invoice (detail), New plan (form) |
| **CRM** | Pipeline (dashboard), Deals (list), Deal board (kanban), Deal (detail), New deal (form) |
| **Inventory** | Overview (dashboard), Stock (list), Item (detail), Receive stock (form) |
| **Support** | Overview (dashboard), Tickets (list), Ticket (detail), Shared inbox (inbox) |
| **Analytics** | Usage (dashboard), Reports (list), Report (detail), New report (form) |
| **Team** | Members (list), Member (detail), My tasks (todo), Settings (form) |
| **Account** | Sign in (auth), Create account (auth), Forgot password (auth), Error 404 (error), Error 500 (error) |

**Screen kinds** — *dashboard*: four KPI tiles (label, previous period, big number, signed delta) → main chart card → two half-width chart cards → a five-row table. *list*: filter chips, toolbar (search, filter, view, export, primary add), data table with checkbox column, status badges, row ⋯ menu and pagination. *detail*: header with title, status badge and actions; two-column body — items/activity on the left, summary/owner cards at 300px on the right. *form*: two-column fields in a card plus a right rail for status, toggles and organisation; Discard / Save in the header. *kanban*: columns on the band colour with white cards, tag badge, comment count and avatar. *calendar*: seven-column month grid, today as a filled ink circle, events as tinted chips. *inbox*: 320px message list + reading pane. *todo*: circle checkboxes coloured by priority, subtasks indented, due-date chip on the right. *auth*: centred 360px card on the band colour. *error*: 72px code, one-line message, Go back / Back to dashboard.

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

Admin consoles, internal tools and back offices that need many ready screens — dashboards, tables, boards, detail pages, forms, inboxes and account pages — in one consistent shell.

---

## Do / Don't

**Do** — keep the primary for the one main action and the secondary for balance; set headings in Public Sans at weight 600 with -.02em tracking; use 6px controls and 12px panels everywhere; separate surfaces with tone and hairlines; let status colours mean state.

**Don't** — introduce a third brand colour or a second display face; mix corner radii; add drop shadows or glows; use colour for decoration; centre what the layout family sets left (or vice versa).

---

## Quick-start CSS

```css
:root{--bg:#ffffff;--surface:#ffffff;--band:#f3f6f8;--ink:#1c2830;--ink-2:#34434d;--muted:#586873;--line:#dbe3e9;--line-strong:#8796a1;--accent:#507992;--on-accent:#ffffff;--button:#507992;--on-button:#ffffff;
--display:'Public Sans', system-ui, sans-serif;--body:'Public Sans', system-ui, sans-serif;--mono:'JetBrains Mono', ui-monospace, monospace;--r:6px;--rc:12px;}
body{margin:0;background:var(--bg);color:var(--ink);font:400 16px/1.5 var(--body);-webkit-font-smoothing:antialiased}
h1,h2,h3{font-family:var(--display);font-weight:600;letter-spacing:-.02em;line-height:1.1;margin:0}
h1{font-size:clamp(36px,5vw,64px)} h2{font-size:clamp(28px,3.4vw,40px)} h3{font-size:22px}
p{color:var(--ink-2);margin:0}
.eyebrow{font:500 11px/1 var(--mono);letter-spacing:.08em;text-transform:uppercase;color:var(--muted)}
.btn{display:inline-flex;align-items:center;gap:8px;height:36px;padding:0 14px;border-radius:var(--r);background:var(--button);color:var(--on-button);font:500 14px/1 var(--body);border:1px solid transparent;text-decoration:none;cursor:pointer}
.btn.secondary{background:#a8562f;color:#fff;border-color:#a8562f}.btn.secondary:hover{background:#904a28}
.card{background:var(--surface);border:1px solid var(--line);border-radius:var(--rc);padding:16px;box-shadow:none}
.input{height:36px;border:1px solid var(--line-strong);border-radius:var(--r);background:var(--surface);padding:0 12px;font:inherit;color:var(--ink)}
.input:focus{outline:0;border-color:var(--accent);box-shadow:0 0 0 3px #e7ecf0}
.badge{display:inline-flex;align-items:center;height:24px;padding:0 10px;border-radius:var(--r);font-size:12px;font-weight:500;background:#e7ecf0;color:#486d83}
.logo{display:inline-flex;align-items:center;gap:8px;font:700 19px/1 var(--body);letter-spacing:-.03em}
```

When building for Jupiter Admin Kit: start from this CSS, keep every surface on these tokens, and let the primary carry the eye, with the secondary for balance.

## Brand colours
Two brand colours balance every Jupiter Admin Kit output. **Primary** `#507992` — the primary action, outline buttons (border `#507992`, label `#44677c`), the logo and the key figure. **Secondary** `#a8562f` — the secondary button (`#a8562f` fill, `#ffffff` label), secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#974d2a` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#507992` → hover `#3e6077` → active `#375469`; secondary `#a8562f` → `#904a28` → `#804124`; outline fill → `#eef2f4` → `#e0e7eb`; ghost → `#f1f2f3` → `#e8eaea`. Focus-visible is a 2px `#507992` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

## Dark mode
Jupiter Admin Kit's dark palette was designed for this skill and checked against the same contrast rules as the light one. The roles are the same in both modes; only these values change (`modes.dark` in `tokens.json`, the whole file as `assets/tokens.dark.json`, and the `.dark` block in the Tailwind theme). Type, spacing, radius and motion are shared.

| Role | Light | Dark |
|---|---|---|
| Page | `#ffffff` | `#0f1418` |
| Card surface | `#ffffff` | `#161d22` |
| Section band | `#f3f6f8` | `#1c252b` |
| Ink | `#1c2830` | `#e6edf1` |
| Body text | `#34434d` | `#cdd7dd` |
| Muted text | `#586873` | `#98a8b3` |
| Border | `#dbe3e9` | `#29343c` |
| Field border | `#8796a1` | `#62747f` |
| Brand | `#507992` | `#86abc2` |
| Primary button | `#507992` | `#507992` |
| Button label | `#ffffff` | `#ffffff` |
| Secondary | `#a8562f` | `#d98a63` |
| Focus | `#507992` | `#86abc2` |
| Success (fills and icons) | `#1e7a3e` | `#5ac77f` |
| Success text | `#1d743b` | `#5ac77f` |
| Warning (fills and icons) | `#8a5a00` | `#e2ad4e` |
| Warning text | `#8a5a00` | `#e2ad4e` |
| Error (fills and icons) | `#b42318` | `#f0766b` |
| Error text | `#b42318` | `#f0766b` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
No imagery rules came with the references, so these Celestial defaults apply until the brand's own are added:
- **Photography:** real people and products in natural light, one clear subject, no stock clichés; crop to the card corner (12px).
- **Illustration:** flat shapes in the palette — the primary `#507992`, the secondary `#a8562f` and the neutrals — with no gradients unless the brand uses them.
- **Icons:** Lucide icons at 16–24px in `currentColor`, never as the only label for an action.
- **Text on images:** only over a scrim or a calm area, and still at 4.5:1.

### Photos
Chosen from the photo library to fit the brand (search: “calm office teams working at screens”). Show each from its link and keep its credit beside it; never copy the file into the product.

- **Hero** — people working at desks in open office. Photo by [Arlington Research](https://unsplash.com/@arlington_research?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1560264280-88b68371db39?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8NXx8dGVhbXMlMjBidWlsZGluZyUyMGFnZW50JTIwYXV0b21hdGlvbiUyMGV4cGxhaW4lMjB3b3Jrc3BhY2VzfGVufDF8MHx8fDE3OTY2OTc2OTZ8MA&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **Feature** — two people working at screens by a bright window. Photo by [Tim van der Kuip](https://unsplash.com/@timmykp?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1551434678-e076c223a692?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8OHx8dGVhbSUyMHdvcmtpbmclMjBsYXB0b3BzJTIwY2FsbSUyMG9mZmljZXxlbnwxfDB8fHwxNzk2Njk3NzA5fDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **People** — man in blue dress shirt sitting on black office rolling chair. Photo by [ThisisEngineering](https://unsplash.com/@thisisengineering?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1581090123456-6405208b0264?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8M3x8dGVhbXMlMjBidWlsZGluZyUyMGFnZW50JTIwYXV0b21hdGlvbiUyMGV4cGxhaW4lMjB3b3Jrc3BhY2VzfGVufDF8MHx8Ymx1ZXwxNzk2Njk3Njk2fDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80

### Illustration files
Original illustrations drawn from this skill's tokens in its isometric line drawing style — the accent only where it marks the one thing that matters, corners from the shape dial. Use them as they are or as the model for new ones.

- **Hero** — [`assets/illustrations/hero.svg`](assets/illustrations/hero.svg) · dark: [`assets/illustrations/hero-dark.svg`](assets/illustrations/hero-dark.svg)
- **Feature** — [`assets/illustrations/feature.svg`](assets/illustrations/feature.svg) · dark: [`assets/illustrations/feature-dark.svg`](assets/illustrations/feature-dark.svg)
- **Spot** — [`assets/illustrations/spot.svg`](assets/illustrations/spot.svg) · dark: [`assets/illustrations/spot-dark.svg`](assets/illustrations/spot-dark.svg)

## Agent prompt guide
How an AI agent should build anything with Jupiter Admin Kit:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them. Inside a component use its component tokens (`button.primary.background.default`, `input.border.focus`); elsewhere use semantic roles (`color.text.primary`, `color.background.canvas`); never a palette step such as `color.brand.600`.
2. **Actions.** One primary action per view: `#507992` with a `#ffffff` label, 6px corners, 36px tall, 14px side padding, 14px at weight 500. Next most important: the secondary button (`#a8562f` fill, `#ffffff` label). Everything else: outline or ghost.
3. **Type.** Headings in Public Sans at weight 600; body in Public Sans at 16px; labels in Sentence case.
4. **Surfaces.** Page `#ffffff`, cards `#ffffff` with 12px corners, hairlines `#dbe3e9`, field borders `#8796a1`.
5. **Brand colour scope.** `#507992` is for primary blue-grey for actions and data (links in its deeper shade); secondary terracotta for the second series and highlights; success `#1e7a3e`, warning `#8a5a00` and error `#b42318` mean state only, always with words or an icon; as text use their text colours (`#1d743b`, `#8a5a00`, `#b42318`), which read 4.5:1 on the page, the cards and their own tints.
6. **States.** Hover `#3e6077`, pressed `#375469`, focus a 2px `#507992` ring, disabled at 45%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the Jupiter Admin Kit style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in Jupiter Admin Kit.”
- “Write a launch email in Jupiter Admin Kit's voice with one call to action.”

## Choosing a template
Jupiter Admin Kit ships ready-made templates. When someone asks for a deck, a document, a poster, a banner, a page or a screen, pick one here before you start building.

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
These apply at every level: tokens, components, patterns and templates. Celestial AI follows the same list when it drafts for Jupiter Admin Kit.

1. **Resolve the brand and the core first.** This is Jupiter Admin Kit, on Celestial core v2.2. Read `tokens.json` and this file before you build, and don't mix in another brand's values.
2. **Reuse before you add.** Core components (66, in `references/components.md`) come first. This skill's own components: none yet. Patterns: `pattern:metric-strip`, `pattern:filter-bar`, `pattern:detail-sheet`, `pattern:empty-state-with-a-next-step`. Templates: none yet, plus the starter screens and documents. Place a component with `<div data-component="<file stem>">` instead of copying its markup; `references/registry.json` says what uses what.
3. **Semantic tokens only.** Inside a component use its component tokens (`button.primary.background.default`); elsewhere semantic roles (`color.text.primary`). Never type a colour, size or font, and never use a palette-only step (listed under *Colour tokens*) for an interface role.
4. **Respect locked values and overrides.** 14 values are locked by core (spacing grid, motion, accessibility, the size ladders). This skill declares no overrides. Don't change them; if one seems wrong, say so.
5. **Compose from components and patterns.** A pattern is made of components and lists every one it uses (content components such as `core:heading`, `core:text` and `core:image` included). A template is made of components and patterns: mark each section that is a pattern with `data-pattern="<pattern id>"` (this skill's patterns above, or the core ones in `references/patterns.md`, such as `pattern:core-hero`), place a component with `data-component`, and mark any other heading, text, image or logo with `data-content="core:<component>"`. Leave no loose piece: the validator refuses a pattern with no components and a template piece that is neither.
6. **Flag what is missing.** If you need a token, component, pattern or template Jupiter Admin Kit doesn't have, say so and propose it as an extension (a new component with its atomic level and dependencies, a named colour with its job, or an override with a reason). Don't invent it inline.

## Brand assets
### Logo (SVG)
Use this mark as-is: don't redraw, recolour (except to one solid colour on dark backgrounds), stretch or add effects. File: `assets/logo.svg`.

```svg
<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><circle cx="12" cy="12" r="12" fill="#507992"/></svg>
```

### Fonts
| Family | Used for | Weights | Source and licence |
|---|---|---|---|
| Public Sans | Display, Body | 400, 500, 600, 700 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Public+Sans |
| JetBrains Mono | Mono | 400 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/JetBrains+Mono |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make Jupiter Admin Kit work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.

## Reference files
This file holds what every Jupiter Admin Kit task needs. The detail is in files beside it — open one when a task calls for it:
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

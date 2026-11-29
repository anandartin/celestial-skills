---
name: jupiter-design
core: "1.4"
dials: { density: compact, shape: soft, depth: hairline, contrast: standard }
accent-scope: primary blue-grey for actions, links and data; secondary terracotta for the second series and highlights
icons: lucide
description: "Design-system skill for Jupiter Admin Kit. Use whenever creating any UI, landing page, dashboard, app screen, document, deck, report, prototype, or graphic that should look like Jupiter Admin Kit — An admin kit of 36 ready templates across eight areas — operations, billing, CRM, inventory, support, analytics, team and account — in one calm shell: Public Sans at 14px, blue-grey hairlines, 6px corners, a blue-grey primary and its complement, terracotta, as the secondary brand colour. Fonts: Public Sans, JetBrains Mono. Icons: Lucide. Triggers on 'Jupiter Admin Kit style', 'Jupiter Admin Kit look', or any request to design something for a Jupiter Admin Kit-branded product. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
---

# Jupiter Admin Kit — Design System Skill

Jupiter Admin Kit is an original admin design system with 36 ready templates across eight areas: Operations, Billing, CRM, Inventory, Support, Analytics, Team and Account (sign-in and error pages). Every area uses the same shell, components and numbers, so a new screen starts from a template rather than a blank page.

It suits internal tools and admin products first: overviews, long tables, boards, detail pages, forms and settings. It also covers the help and docs pages that sit beside them, using the same type and blue-grey.

Original brand created for Celestial. Two brand colours balance each other: polar blue-grey #507992 is the primary (buttons, links, focus, the first data series and every neutral, which are shades of it), and its complement terracotta #a8562f is the secondary (the second data series, highlights and secondary badges). Use roughly four parts blue-grey to one part terracotta; never two terracotta buttons. Status colours always come with an icon and text. Values were chosen for this skill, not taken from any template or kit.

---

## Where these values come from
- **No reference link recorded:** the values come from this skill's own brief or design source (see the introduction), not from a linked website.
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v1.6:** spacing, grid, motion and the accessibility minimums.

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
  --jupiter-accent: #507992;   /* accent — data series 1 and links */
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
- The primary brand colour `#507992` fills the primary action; it appears only in these roles: primary blue-grey for actions, links and data; secondary terracotta for the second series and highlights. One primary action per screen; the secondary `#a8562f` balances it.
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

Everything structural follows **Celestial core v1.4** (*Celestial core foundations* below): the 4px spacing scale, the 12-column grid and breakpoints, control and radius ladders, elevation levels, motion durations, accessibility minimums, component anatomy and states. This file never restates core; it records only where Jupiter Admin Kit sits on each ladder.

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

- Accent scope: **primary blue-grey for actions, links and data; secondary terracotta for the second series and highlights** — the accent appears in this role and nowhere else.
- 6px controls, 12px cards, 1px blue-grey hairlines; no shadow on cards, a soft shadow on menus and sheets only Max content width 1280px.
- A 36px blue-grey primary button with 6px corners and white label; outline and quiet variants for secondary actions. Inputs are 36px with a 1px #8796a1 border that turns blue-grey with a 3px soft ring on focus. Tables are 40px rows with a muted header, tabular figures and a filter bar above.


---

## Marketing page layout

Layout family: **product-led — hero, product frame, section cards**.

1. **Nav** — mark + lowercase wordmark left; a filled pill button and a bordered icon button right. No links, no border.
2. **Hero, left-aligned** — two-line H1 at weight 400 ending in a full stop, a short muted lead, then a filled and a hairline button.
3. **Product frame** — full-width card on a blurred greyscale backdrop; the app screenshot inset with a hairline border: sidebar, node-graph canvas, chat panel.
4. **Logo wall** — "Trusted by technical teams at" in muted text, monochrome logos.
5. **Section card** — a media well holding the centred prompt pill, then a 22px title ending in a full stop and muted copy.
6. **Feature intro + 2×2 grid** — thin-line icon in a well → 18px H3 → muted copy.
7. **Feature section cards** — media well with a screenshot, title, copy and a plain `Explore … →` link.
8. **CTA** — centred H2 with a filled and a hairline button; **Footer** — hairline rule, seven sentence-case columns, copyright in muted text.

---

## Components

**Primary button** — bg `#507992`, text `#ffffff`, height 36px, padding 0 16px, radius 6px, 14px Public Sans 500; hover `#3e6077`; focus-visible 2px `#507992` ring; disabled at 45% opacity.

**States** (core anatomy, brand values) — hover `#3e6077` (label 6.7:1), active `#375469` + 1px nudge, focus-visible 2px `#507992` ring offset 2px (4.7:1 on the page, never removed), disabled at 45% opacity with `aria-disabled`, loading keeps the label with `aria-busy`. Secondary (`#a8562f`) hovers to `#904a28` and presses to `#804124`; outline hovers to `#eef2f4` and presses to `#e0e7eb` with its border in `#44677c`; dark hovers to `#495359`; ghost hovers to `#f1f2f3` and presses to `#e8eaea`. Focus, disabled and loading are the same for every type. Fields: hover border `#34434d`, focus border + 3px soft ring in the focus colour, error `#b42318` border plus icon and written fix, success `#1e7a3e`, disabled on `#f3f6f8`. Transitions 120ms; none under prefers-reduced-motion; 44px touch targets on mobile.

**Secondary button** — bg `#a8562f`, text `#ffffff`, same geometry. **Outline** — transparent, 1px `#507992` border, text `#a8562f`; hover bg `#f3f6f8`. **Ghost** — no border, hover bg `#f3f6f8`.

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
.btn{display:inline-flex;align-items:center;gap:8px;height:40px;padding:0 16px;border-radius:var(--r);background:var(--button);color:var(--on-button);font:500 14px/1 var(--body);border:1px solid transparent;text-decoration:none;cursor:pointer}
.btn.secondary{background:transparent;color:var(--ink);border-color:var(--line-strong)}
.card{background:var(--surface);border:1px solid var(--line);border-radius:var(--rc);padding:16px;box-shadow:none}
.input{height:40px;border:1px solid var(--line-strong);border-radius:var(--r);background:var(--surface);padding:0 12px;font:inherit;color:var(--ink)}
.input:focus{outline:0;border-color:var(--accent);box-shadow:0 0 0 3px #e7ecf0}
.badge{display:inline-flex;align-items:center;height:24px;padding:0 10px;border-radius:var(--r);font-size:12px;font-weight:500;background:#e7ecf0;color:#486d83}
.logo{display:inline-flex;align-items:center;gap:8px;font:700 19px/1 var(--body);letter-spacing:-.03em}
```

When building for Jupiter Admin Kit: start from this CSS, keep every surface on these tokens, and let the primary carry the eye, with the secondary for balance.

## Brand colours
Two brand colours balance every Jupiter Admin Kit output. **Primary** `#507992` — the primary action, outline buttons (border `#507992`, label `#44677c`), the logo and the key figure. **Secondary** `#a8562f` — the secondary button (`#a8562f` fill, `#ffffff` label), secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#a8562f` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#507992` → hover `#3e6077` → active `#375469`; secondary `#a8562f` → `#904a28` → `#804124`; outline fill → `#eef2f4` → `#e0e7eb`; ghost → `#f1f2f3` → `#e8eaea`. Focus-visible is a 2px `#507992` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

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
| `radius.badge` | 9999px | Badges, tags and chips |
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
The tonal ramps behind Jupiter Admin Kit's colour roles (`color.<ramp>.50–950`; 500 is the brand's own value). Build with the roles above — `surface`, `ink`, `action`, `status` — and reach for a ramp step only for charts, illustrations and tints the roles don't cover.

| Ramp | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `brand` | `#f1f4f6` | `#e3eaee` | `#c7d4dc` | `#a4b9c6` | `#7a99ac` | `#507992` | `#45687e` | `#385566` | `#2b414f` | `#1e2e37` | `#131d23` |
| `secondary` | `#f8f1ee` | `#f1e4de` | `#e3c9bc` | `#d2a793` | `#bd7f61` | `#a8562f` | `#904a28` | `#763c21` | `#5b2e19` | `#402112` | `#28150b` |
| `neutral` | `#f6f6f7` | `#edeeef` | `#dbddde` | `#c4c7c9` | `#a9aeb1` | `#8e9498` | `#7a7f83` | `#63686a` | `#4d5052` | `#36383a` | `#222424` |
| `success` | `#edf4f0` | `#dbeae0` | `#b7d4c1` | `#8aba9b` | `#549a6c` | `#1e7a3e` | `#1a6935` | `#15552b` | `#104221` | `#0b2e18` | `#071d0f` |
| `warning` | `#f6f2eb` | `#ece5d6` | `#dacaad` | `#c2a97a` | `#a6823d` | `#8a5a00` | `#774d00` | `#613f00` | `#4b3100` | `#342200` | `#211600` |
| `error` | `#f9eded` | `#f3dcda` | `#e7b9b5` | `#d88d87` | `#c6584f` | `#b42318` | `#9b1e15` | `#7e1911` | `#61130d` | `#440d09` | `#2b0806` |

| State | Value | Use it for |
|---|---|---|
| `state.hover` | `#f1f2f3` | Fill behind a hovered row, ghost button or menu item |
| `state.pressed` | `#e8eaea` | Fill behind a pressed row, ghost button or menu item |
| `state.selected` | `#e7ecf0` | Fill behind the selected row, tab, chip or tile |
| `state.on-selected` | `#486d83` | Text and icons on the selected fill |
| `state.focus` | `#507992` | The focus ring |
| `state.focus-soft` | `#d9e2e7` | A soft halo around focused fields |
| `state.disabled-opacity` | 0.45 | Disabled controls: 45% opacity, never a new grey; disabled text is exempt from contrast |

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
| Success | `#1e7a3e` | `#5ac77f` |
| Warning | `#8a5a00` | `#e2ad4e` |
| Error | `#b42318` | `#f0766b` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
No imagery rules came with the references, so these Celestial defaults apply until the brand's own are added:
- **Photography:** real people and products in natural light, one clear subject, no stock clichés; crop to the card corner (12px).
- **Illustration:** flat shapes in the palette — the primary `#507992`, the secondary `#a8562f` and the neutrals — with no gradients unless the brand uses them.
- **Icons:** Lucide icons at 16–24px in `currentColor`, never as the only label for an action.
- **Text on images:** only over a scrim or a calm area, and still at 4.5:1.

## Agent prompt guide
How an AI agent should build anything with Jupiter Admin Kit:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them.
2. **Actions.** One primary action per view: `#507992` with a `#ffffff` label, 6px corners, 36px tall. Next most important: the secondary button (`#a8562f` fill, `#ffffff` label). Everything else: outline or ghost.
3. **Type.** Headings in Public Sans at weight 600; body in Public Sans at 16px; labels in Sentence case.
4. **Surfaces.** Page `#ffffff`, cards `#ffffff` with 12px corners, hairlines `#dbe3e9`, field borders `#8796a1`.
5. **Brand colour scope.** `#507992` is for primary blue-grey for actions, links and data; secondary terracotta for the second series and highlights; success `#1e7a3e`, warning `#8a5a00` and error `#b42318` mean state only, always with words or an icon.
6. **States.** Hover `#3e6077`, pressed `#375469`, focus a 2px `#507992` ring, disabled at 45%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the Jupiter Admin Kit style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in Jupiter Admin Kit.”
- “Write a launch email in Jupiter Admin Kit's voice with one call to action.”

## Using Jupiter Admin Kit beyond the web

Jupiter Admin Kit applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for Jupiter Admin Kit" or "in Jupiter Admin Kit's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#ffffff` | Slide and page background |
| Surface | `#ffffff` | Cards, panels, table rows |
| Band | `#f3f6f8` | Section bands, divider slides, table headers |
| Ink | `#1c2830` | Headlines and body text |
| Ink 2 | `#34434d` | Secondary text |
| Muted | `#586873` | Captions, footers, axis labels |
| Line | `#dbe3e9` | Rules, borders, chart gridlines |
| Accent | `#507992` | One highlight per slide or page (primary blue-grey for actions, links and data; secondary terracotta for the second series and highlights) |
| On accent | `#ffffff` | Text on the accent |
| Secondary | `#a8562f` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#1e7a3e / #8a5a00 / #b42318` | Status only, never decoration |

### Type
- Headlines: **Public Sans**, weight 600, tracking -.02em.
- Body: **Public Sans**. Labels and code: **JetBrains Mono**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every Jupiter Admin Kit output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#ffffff` on the accent, `#1c2830` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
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
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#1c2830`, light 1 = `#ffffff`, dark 2 = `#34434d`, light 2 = `#f3f6f8`, accent 1–6 = `#507992`, `#3e5d70`, `#9fb5c3`, `#34434d`, `#586873`, `#d3dee4`; heading font = Public Sans, body font = Public Sans.
- **Title slide**: background `#ffffff`; headline in Public Sans 54–64 pt, ink; one-line subtitle in Public Sans 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#f3f6f8` (or `#1c2830` with `#ffffff` text); section number in JetBrains Mono.
- **Content slide**: title in Public Sans 32–40 pt; body Public Sans 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#ffffff`, 1 pt `#dbe3e9` border, corner radius 12px (about 0.13 in).
- **Charts**: series in the accent order above; gridlines `#dbe3e9`; labels `#586873`; no 3-D, no gradients.
- **Footer**: JetBrains Mono 10 pt in `#586873`: Jupiter Admin Kit · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#ffffff`, text `#1c2830`. H1 Public Sans 28 pt, H2 20 pt, H3 15 pt; body Public Sans 11 pt, line spacing 1.5.
- Table header row `#f3f6f8`, 1 pt `#dbe3e9` rules, numbers right-aligned in JetBrains Mono.
- Callouts: `#ffffff` box with a 3 pt left rule in `#507992`.
- Cover page: logo, title in Public Sans, date and owner in JetBrains Mono.

### Email, social and diagrams
- Email: 600 px column on `#ffffff`; one primary button in `#507992` with `#ffffff` text, 6px corners.
- Social: square 1080 × 1080 or 1200 × 628; headline in Public Sans; accent used once; logo bottom-left.
- Diagrams: nodes `#ffffff` with `#dbe3e9` borders and 12px corners; connectors `#586873`; the one emphasised node in `#507992`.


## Brand assets
### Logo (SVG)
Use this mark as-is: don't redraw, recolour (except to one solid colour on dark backgrounds), stretch or add effects. File: `assets/logo.svg`.

```svg
<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><circle cx="12" cy="12" r="12" fill="#507992"/></svg>
```

### Fonts
| Family | Used for | Weights | Source and licence |
|---|---|---|---|
| Public Sans | Display, Body | 400, 500, 600 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Public+Sans |
| JetBrains Mono | Mono | 400 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/JetBrains+Mono |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make Jupiter Admin Kit work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.


## Components (core v1.6)
Every component's anatomy and states are core: Jupiter Admin Kit only supplies the token values. Control sizes for Jupiter Admin Kit: SM 28px · MD 36px · LG 44px · XL 56px; anything under 44px keeps a 44px hit area on touch. Borders are drawn inside. Disabled is 0.45 opacity with `aria-disabled`.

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
Compositions of core components for recurring jobs. Each uses only contract tokens, so it renders in Jupiter Admin Kit and in any other brand. Jupiter Admin Kit's own signature patterns follow at the end.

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

### Jupiter Admin Kit signature patterns
- **Metric strip** — Show the few numbers that matter, each with its comparison Anatomy: A row of three or four cells divided by hairlines: label → value in tabular figures → change against the last period in status colour with an arrow. Tokens: surface-card, line, ink-muted, status-success, status-error.
- **Filter bar** — Narrow a long list without leaving it Anatomy: Search field → up to four filter chips → a saved-view menu on the right; active filters show a count and a clear button. Tokens: surface-muted, line, radius-control.
- **Detail sheet** — Open one record beside the list Anatomy: A right-hand panel 480px wide: title and status badge → key facts as a two-column list → activity log → actions pinned to the bottom. Tokens: surface-card, line, elevation-overlay.
- **Empty state with a next step** — Turn an empty screen into the first action Anatomy: A short sentence on what will appear here → one primary button → a secondary link to import or docs. Tokens: ink-muted, accent.


## Templates (core v1.6)

Ready-made compositions of the components and patterns above, drawn in Jupiter Admin Kit's tokens. Build any page, screen, journey or document from the recipe that fits; swap the copy and data, keep the order, and take every value from the tokens. Every screen also needs its empty, loading and error states from *Patterns*. The starter code and documents sit beside this file in `templates/` (in the download and the public repository), and a linked copy lists each one's web address under *Files with this skill*.

### Marketing pages
Jupiter Admin Kit's default landing layout is **Product-led**; the other two suit other briefs. Sections run top to bottom in this order.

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

**Jupiter Admin Kit's app areas** (one shell, 8 areas; the side navigation groups them):
- **Operations**: Overview (dashboard), Requests (list), Request (detail), Request board (kanban), Schedule (calendar), New request (form)
- **Billing**: Overview (dashboard), Invoices (list), Invoice (detail), New plan (form)
- **CRM**: Pipeline (dashboard), Deals (list), Deal board (kanban), Deal (detail), New deal (form)
- **Inventory**: Overview (dashboard), Stock (list), Item (detail), Receive stock (form)
- **Support**: Overview (dashboard), Tickets (list), Ticket (detail), Shared inbox (inbox)
- **Analytics**: Usage (dashboard), Reports (list), Report (detail), New report (form)
- **Team**: Members (list), Member (detail), My tasks (todo), Settings (form)
- **Account**: Sign in (auth), Create account (auth), Forgot password (auth), Error 404 (error), Error 500 (error)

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

- **iOS**: SwiftUI: `Theme.swift` exposes the palette and semantic roles as `Color` extensions, the type roles as `Font` helpers, the radii, and a `PrimaryButtonStyle`; `ContentView.swift` shows a NavigationStack + List + TabView screen using them. Add the font files to the target and Info.plist. Files: `templates/screens/ios/JupiterAdminKitTheme.swift`, `templates/screens/ios/ContentView.swift`.

- **Android**: Jetpack Compose / Material 3: `Color.kt` holds the palette, `Theme.kt` maps it to a `lightColorScheme`, typography and shapes, and `HomeScreen.kt` is a Scaffold with a top app bar, extended FAB and navigation bar. Register the fonts under `res/font`. Files: `templates/screens/android/Color.kt`, `templates/screens/android/Theme.kt`, `templates/screens/android/HomeScreen.kt`.

### Documents
Print and digital documents as token-driven HTML. The site's Templates tab also builds each one as a real .docx or .pptx.

- **Article** (Web, Print · A4): Long-form article: eyebrow, balanced headline, dek, byline, drop cap, pull-quote, stat callout and a data table at a 65ch measure. The print variant is A4 with two columns and `@page` margins; the .docx keeps the same hierarchy in Word styles. Files: `templates/documents/article-digital.html`, `templates/documents/article-print.html`.

- **Whitepaper** (Print · A4, Print · US Letter): Whitepaper: accent-banded cover with a hero stat, contents with dot leaders, running heads and folios, two-column body, key-finding callouts and a results table. A4 or US Letter; the .docx carries headers, footers and page numbers. Files: `templates/documents/whitepaper-a4.html`, `templates/documents/whitepaper-letter.html`.

- **Presentation** (16:9): 16:9 deck, seven slide types: title, section divider, statement with one accent phrase, bullets on hairlines, before/after two-column, data table, and an accent closing slide. The .pptx is built with the same tokens and fonts. Files: `templates/documents/presentation-16x9.html`.

- **Poster** (Print · A3, Social · 1080×1350): One big typographic statement in the display face with the last word in the accent, an accent edge band, and the brand lockup at the foot. A3 portrait for print, 1080×1350 for social; the .pptx is a single custom-size slide you can export to PDF or PNG. Files: `templates/documents/poster-a3.html`, `templates/documents/poster-1080x1350.html`.

- **Banner** (Digital ad sizes, Print · roll-up 850×2000): Digital ad set (728×90 leaderboard, 300×250 rectangle, 1080×1080 square, 1200×628 landscape) or an 850×2000 mm roll-up, each with logo, headline and button from the tokens. The .pptx has one custom-size slide per format. Files: `templates/documents/banners-digital.html`, `templates/documents/banners-print.html`.

## Accessibility (core v1.0, WCAG 2.2 AA)
Every Jupiter Admin Kit screen, document and graphic must meet Celestial's accessibility core; this file is checked against it, your product still needs testing. Automated result for this palette: **Palette passes automated WCAG 2.2 AA checks**. Automated checks cover only part of WCAG 2.2 AA; keyboard, screen-reader and 200% zoom checks still need a person.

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

### How to use Jupiter Admin Kit's colours accessibly
- Body and small text: only colours marked Pass at 4.5:1 below. A colour that passes only at 3:1 is for large text (24px, or 18.7px bold), icons and graphics.
- Field borders and focus rings need 3:1 against the page; hairline dividers are decorative and exempt.
- Status colours always come with a word or an icon, never colour alone (A11Y-C2).
- Disabled controls are exempt from contrast but must still say they are unavailable (`aria-disabled`).

### Checks
| Check | Colours | Ratio | Needs | Result |
|---|---|---|---|---|
| ink | `#1c2830` on `#ffffff` | 15.05:1 | 4.5:1 | Pass |
| ink | `#1c2830` on `#f3f6f8` | 13.86:1 | 4.5:1 | Pass |
| body text | `#34434d` on `#ffffff` | 10.21:1 | 4.5:1 | Pass |
| body text | `#34434d` on `#f3f6f8` | 9.41:1 | 4.5:1 | Pass |
| muted text | `#586873` on `#ffffff` | 5.77:1 | 4.5:1 | Pass |
| muted text | `#586873` on `#f3f6f8` | 5.31:1 | 4.5:1 | Pass |
| input border · field border | `#8796a1` on `#ffffff` | 3.04:1 | 3:1 | Pass |
| focus ring | `#507992` on `#ffffff` | 4.68:1 | 3:1 | Pass |
| focus ring | `#507992` on `#f3f6f8` | 4.31:1 | 3:1 | Pass |
| accent · chart | `#507992` on `#ffffff` | 4.68:1 | 3:1 | Pass |
| data series 3 · chart | `#6f8fa5` on `#ffffff` | 3.42:1 | 3:1 | Pass |
| data series 4 · chart | `#2f4f63` on `#ffffff` | 8.68:1 | 3:1 | Pass |
| success · as an icon | `#1e7a3e` on `#ffffff` | 5.37:1 | 3:1 | Pass |
| success · as text | `#1e7a3e` on `#ffffff` | 5.37:1 | 4.5:1 | Pass |
| warning · as an icon | `#8a5a00` on `#ffffff` | 5.93:1 | 3:1 | Pass |
| warning · as text | `#8a5a00` on `#ffffff` | 5.93:1 | 4.5:1 | Pass |
| error · as an icon | `#b42318` on `#ffffff` | 6.57:1 | 3:1 | Pass |
| error · as text | `#b42318` on `#ffffff` | 6.57:1 | 4.5:1 | Pass |
| Primary button label | `#ffffff` on `#507992` | 4.68:1 | 4.5:1 | Pass |
| Primary button label · hover | `#ffffff` on `#3e6077` | 6.68:1 | 4.5:1 | Pass |
| Focus ring | `#507992` on `#ffffff` | 4.68:1 | 3:1 | Pass |
| Name on the accent lockup (large text) | `#ffffff` on `#507992` | 4.68:1 | 3:1 | Pass |
| Muted text | `#586873` on `#ffffff` | 5.77:1 | 4.5:1 | Pass |
| Control height | 36px | — | ≥ 24px (WCAG 2.5.8); hit area padded to 44px on touch (core) | Pass — Pad the hit area to 44 × 44px on touch screens. |
| Smallest component text | 12px | — | ≥ 12px | Pass |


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
The same tokens as a Tailwind v4 theme (also in `assets/tailwind.css`): classes such as `bg-primary text-on-primary rounded-control`, `bg-page text-ink` and `border-line` then follow Jupiter Admin Kit.

```css
@import "tailwindcss";

/* Jupiter Admin Kit — Tailwind CSS v4 theme, generated by Celestial from the same tokens as tokens.json.
   Use it as e.g. bg-primary text-on-primary rounded-control, bg-page text-ink, border-line,
   text-heading-lg, text-body-sm, p-inset-md, gap-stack-md. */
@theme {
  --color-brand: #507992;
  --color-primary: #507992;
  --color-primary-hover: #3e6077;
  --color-primary-active: #375469;
  --color-on-primary: #ffffff;
  --color-secondary: #a8562f;
  --color-on-secondary: #ffffff;
  --color-page: #ffffff;
  --color-surface: #ffffff;
  --color-band: #f3f6f8;
  --color-ink: #1c2830;
  --color-ink-2: #34434d;
  --color-muted: #586873;
  --color-line: #dbe3e9;
  --color-line-strong: #8796a1;
  --color-focus: #507992;
  --color-success: #1e7a3e;
  --color-warning: #8a5a00;
  --color-error: #b42318;
  --color-page-background: #ffffff;
  --color-card-surface: #ffffff;
  --color-sidebar-nav: #eef3f6;
  --color-muted-surface: #f3f6f8;
  --color-border: #dbe3e9;
  --color-body-text: #34434d;
  --color-muted-text: #586873;
  --color-input-border: #8796a1;
  --color-primary-button: #507992;
  --color-primary-button-hover: #3e6077;
  --color-focus-ring: #507992;
  --color-accent: #507992;
  --color-secondary-brand-colour: #a8562f;
  --color-data-series-3: #6f8fa5;
  --color-data-series-4: #2f4f63;
  --color-secondary-tint: #f6e9e3;
  --font-display: 'Public Sans', system-ui, sans-serif;
  --font-sans: 'Public Sans', system-ui, sans-serif;
  --font-mono: 'JetBrains Mono', ui-monospace, monospace;
  --text-display: 72px;
  --text-display--line-height: 1.02;
  --text-display--font-weight: 600;
  --text-display--letter-spacing: -0.02em;
  --text-heading-xl: 44px;
  --text-heading-xl--line-height: 1.05;
  --text-heading-xl--font-weight: 600;
  --text-heading-xl--letter-spacing: -0.02em;
  --text-heading-lg: 36px;
  --text-heading-lg--line-height: 1.1;
  --text-heading-lg--font-weight: 600;
  --text-heading-lg--letter-spacing: -0.02em;
  --text-heading-md: 28px;
  --text-heading-md--line-height: 1.15;
  --text-heading-md--font-weight: 600;
  --text-heading-md--letter-spacing: -0.02em;
  --text-heading-sm: 20px;
  --text-heading-sm--line-height: 1.3;
  --text-heading-sm--font-weight: 600;
  --text-body-lg: 18px;
  --text-body-lg--line-height: 1.5;
  --text-body-lg--font-weight: 400;
  --text-body-md: 16px;
  --text-body-md--line-height: 1.5;
  --text-body-md--font-weight: 400;
  --text-body-sm: 14px;
  --text-body-sm--line-height: 1.45;
  --text-body-sm--font-weight: 400;
  --text-label: 14px;
  --text-label--line-height: 1.25;
  --text-label--font-weight: 500;
  --text-caption: 12px;
  --text-caption--line-height: 1;
  --text-caption--font-weight: 400;
  --text-caption--letter-spacing: 0.06em;
  --text-code: 15px;
  --text-code--line-height: 1.5;
  --text-code--font-weight: 400;
  --spacing: 4px;
  --spacing-inset-xs: 4px;
  --spacing-inset-sm: 8px;
  --spacing-inset-md: 12px;
  --spacing-inset-lg: 16px;
  --spacing-inset-xl: 24px;
  --spacing-stack-xs: 4px;
  --spacing-stack-sm: 8px;
  --spacing-stack-md: 12px;
  --spacing-stack-lg: 20px;
  --spacing-stack-xl: 32px;
  --spacing-inline-xs: 4px;
  --spacing-inline-sm: 8px;
  --spacing-inline-md: 12px;
  --spacing-inline-lg: 16px;
  --spacing-section: 64px;
  --radius-control: 6px;
  --radius-card: 12px;
  --radius-box: 6px;
  --radius-field: 6px;
  --radius-badge: 9999px;
  --radius-surface: 12px;
  --radius-overlay: 12px;
  --radius-popover: 6px;
  --radius-nested: 4px;
  --shadow-card: 0 0 #0000;
  --shadow-raised: 0 0 #0000;
  --shadow-overlay: 0 8px 24px -6px rgba(0,0,0,.18);
  --shadow-modal: 0 12px 32px -8px rgba(0,0,0,.22);
  --shadow-toast: 0 8px 24px -6px rgba(0,0,0,.18);
  --ease-standard: cubic-bezier(.2,.7,.2,1);
  --ease-enter: cubic-bezier(0, 0, 0.2, 1);
  --ease-exit: cubic-bezier(0.4, 0, 1, 1);
  --ease-linear: cubic-bezier(0, 0, 1, 1);
  --duration-feedback: 120ms;
  --duration-transition: 200ms;
  --duration-enter: 320ms;
  --duration-exit: 200ms;
  --duration-loading: 800ms;
  --border-width-divider: 1px;
  --border-width-surface: 1px;
  --border-width-field: 1px;
  --border-width-selected: 2px;
  --border-width-error: 2px;
  --border-width-focus: 2px;
  --color-brand-50: #f1f4f6;
  --color-brand-100: #e3eaee;
  --color-brand-200: #c7d4dc;
  --color-brand-300: #a4b9c6;
  --color-brand-400: #7a99ac;
  --color-brand-500: #507992;
  --color-brand-600: #45687e;
  --color-brand-700: #385566;
  --color-brand-800: #2b414f;
  --color-brand-900: #1e2e37;
  --color-brand-950: #131d23;
  --color-secondary-50: #f8f1ee;
  --color-secondary-100: #f1e4de;
  --color-secondary-200: #e3c9bc;
  --color-secondary-300: #d2a793;
  --color-secondary-400: #bd7f61;
  --color-secondary-500: #a8562f;
  --color-secondary-600: #904a28;
  --color-secondary-700: #763c21;
  --color-secondary-800: #5b2e19;
  --color-secondary-900: #402112;
  --color-secondary-950: #28150b;
  --color-neutral-50: #f6f6f7;
  --color-neutral-100: #edeeef;
  --color-neutral-200: #dbddde;
  --color-neutral-300: #c4c7c9;
  --color-neutral-400: #a9aeb1;
  --color-neutral-500: #8e9498;
  --color-neutral-600: #7a7f83;
  --color-neutral-700: #63686a;
  --color-neutral-800: #4d5052;
  --color-neutral-900: #36383a;
  --color-neutral-950: #222424;
  --color-state-hover: #f1f2f3;
  --color-state-pressed: #e8eaea;
  --color-state-selected: #e7ecf0;
  --color-state-on-selected: #486d83;
  --color-state-focus: #507992;
  --color-state-focus-soft: #d9e2e7;
  --opacity-disabled: 0.45;
  --breakpoint-tablet: 640px;
  --breakpoint-desktop: 1024px;
  --breakpoint-wide: 1440px;
  --container-page: 1280px;
  --container-reading: 68ch;
  --ease-brand: cubic-bezier(.2,.7,.2,1);
}

/* text roles on small screens */
@media (max-width: 639px) {
  :root {
    --text-display: 56px; --text-display--line-height: 1.02;
    --text-heading-xl: 30px; --text-heading-xl--line-height: 1.05;
    --text-heading-lg: 32px; --text-heading-lg--line-height: 1.1;
    --text-heading-md: 22px; --text-heading-md--line-height: 1.15;
    --text-heading-sm: 18px; --text-heading-sm--line-height: 1.3;
    --text-body-md: 15px; --text-body-md--line-height: 1.5;
    --text-body-sm: 13px; --text-body-sm--line-height: 1.45;
    --text-caption: 11px; --text-caption--line-height: 1;
  }
}

/* dark mode: add class="dark" or data-theme="dark", or follow the system setting */
@custom-variant dark (&:where(.dark, .dark *, [data-theme="dark"], [data-theme="dark"] *));
.dark, [data-theme="dark"] { --color-brand: #86abc2; --color-primary: #507992; --color-primary-hover: #4d7085; --color-primary-active: #446375; --color-on-primary: #ffffff; --color-secondary: #d98a63; --color-on-secondary: #111111; --color-page: #0f1418; --color-surface: #161d22; --color-band: #1c252b; --color-ink: #e6edf1; --color-ink-2: #cdd7dd; --color-muted: #98a8b3; --color-line: #29343c; --color-line-strong: #62747f; --color-focus: #86abc2; --color-success: #5ac77f; --color-warning: #e2ad4e; --color-error: #f0766b; --color-state-hover: #252a2e; --color-state-pressed: #31373b; --color-state-selected: #303e48; --color-state-on-selected: #8cafc5; }
@media (prefers-color-scheme: dark) { :root:not(.light):not([data-theme="light"]) { --color-brand: #86abc2; --color-primary: #507992; --color-primary-hover: #4d7085; --color-primary-active: #446375; --color-on-primary: #ffffff; --color-secondary: #d98a63; --color-on-secondary: #111111; --color-page: #0f1418; --color-surface: #161d22; --color-band: #1c252b; --color-ink: #e6edf1; --color-ink-2: #cdd7dd; --color-muted: #98a8b3; --color-line: #29343c; --color-line-strong: #62747f; --color-focus: #86abc2; --color-success: #5ac77f; --color-warning: #e2ad4e; --color-error: #f0766b; --color-state-hover: #252a2e; --color-state-pressed: #31373b; --color-state-selected: #303e48; --color-state-on-selected: #8cafc5; } }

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
  "$name": "Jupiter Admin Kit",
  "core": "1.6",
  "dials": {
    "density": "Compact",
    "shape": "Soft",
    "depth": "Hairline",
    "contrast": "Standard"
  },
  "accent-scope": "primary blue-grey for actions, links and data; secondary terracotta for the second series and highlights",
  "surface": {
    "ground": {
      "$type": "color",
      "$value": "#ffffff"
    },
    "raised": {
      "$type": "color",
      "$value": "#eef3f6"
    },
    "card": {
      "$type": "color",
      "$value": "#ffffff"
    },
    "muted": {
      "$type": "color",
      "$value": "#f3f6f8"
    }
  },
  "ink": {
    "primary": {
      "$type": "color",
      "$value": "#1c2830"
    },
    "body": {
      "$type": "color",
      "$value": "#34434d"
    },
    "muted": {
      "$type": "color",
      "$value": "#586873"
    }
  },
  "line": {
    "default": {
      "$type": "color",
      "$value": "#dbe3e9"
    },
    "input": {
      "$type": "color",
      "$value": "#8796a1"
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
    "$value": "#507992"
  },
  "secondary": {
    "$type": "color",
    "$value": "#a8562f"
  },
  "action": {
    "primary-bg": {
      "$type": "color",
      "$value": "#507992"
    },
    "primary-hover": {
      "$type": "color",
      "$value": "#3e6077"
    },
    "primary-active": {
      "$type": "color",
      "$value": "#375469"
    },
    "secondary-bg": {
      "$type": "color",
      "$value": "#a8562f"
    },
    "secondary-hover": {
      "$type": "color",
      "$value": "#904a28"
    },
    "secondary-active": {
      "$type": "color",
      "$value": "#804124"
    },
    "outline-hover": {
      "$type": "color",
      "$value": "#eef2f4"
    },
    "ghost-hover": {
      "$type": "color",
      "$value": "#f1f2f3"
    },
    "focus-ring": {
      "$type": "color",
      "$value": "#507992"
    }
  },
  "status": {
    "success": {
      "$type": "color",
      "$value": "#1e7a3e"
    },
    "warning": {
      "$type": "color",
      "$value": "#8a5a00"
    },
    "error": {
      "$type": "color",
      "$value": "#b42318"
    },
    "info": {
      "$type": "color",
      "$value": "#2f62d0"
    }
  },
  "link": {
    "default": {
      "$type": "color",
      "$value": "#507992"
    },
    "visited": {
      "$type": "color",
      "$value": "#a8562f"
    }
  },
  "overlay": {
    "scrim": {
      "$type": "color",
      "$value": "rgba(28,40,48,0.48)"
    }
  },
  "inverse": {
    "surface": {
      "$type": "color",
      "$value": "#1c2830"
    },
    "ink": {
      "$type": "color",
      "$value": "#ffffff"
    }
  },
  "size": {
    "control-sm": {
      "$type": "dimension",
      "$value": "28px"
    },
    "control-md": {
      "$type": "dimension",
      "$value": "36px"
    },
    "control-lg": {
      "$type": "dimension",
      "$value": "44px"
    },
    "control-xl": {
      "$type": "dimension",
      "$value": "56px"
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
          "Public Sans"
        ]
      },
      "body": {
        "$type": "fontFamily",
        "$value": [
          "Public Sans"
        ]
      },
      "mono": {
        "$type": "fontFamily",
        "$value": [
          "JetBrains Mono"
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
        "$value": "11px"
      },
      "200": {
        "$type": "dimension",
        "$value": "12px"
      },
      "300": {
        "$type": "dimension",
        "$value": "13px"
      },
      "400": {
        "$type": "dimension",
        "$value": "14px"
      },
      "500": {
        "$type": "dimension",
        "$value": "15px"
      },
      "600": {
        "$type": "dimension",
        "$value": "16px"
      },
      "700": {
        "$type": "dimension",
        "$value": "18px"
      },
      "800": {
        "$type": "dimension",
        "$value": "20px"
      },
      "900": {
        "$type": "dimension",
        "$value": "22px"
      },
      "1000": {
        "$type": "dimension",
        "$value": "28px"
      },
      "1100": {
        "$type": "dimension",
        "$value": "30px"
      },
      "1200": {
        "$type": "dimension",
        "$value": "32px"
      },
      "1300": {
        "$type": "dimension",
        "$value": "36px"
      },
      "1400": {
        "$type": "dimension",
        "$value": "44px"
      },
      "1500": {
        "$type": "dimension",
        "$value": "56px"
      },
      "1600": {
        "$type": "dimension",
        "$value": "72px"
      }
    },
    "line-height": {
      "100": {
        "$type": "number",
        "$value": 1
      },
      "200": {
        "$type": "number",
        "$value": 1.02
      },
      "300": {
        "$type": "number",
        "$value": 1.05
      },
      "400": {
        "$type": "number",
        "$value": 1.1
      },
      "500": {
        "$type": "number",
        "$value": 1.15
      },
      "600": {
        "$type": "number",
        "$value": 1.25
      },
      "700": {
        "$type": "number",
        "$value": 1.3
      },
      "800": {
        "$type": "number",
        "$value": 1.45
      },
      "900": {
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
        "$value": "0.06em"
      }
    },
    "role": {
      "display": {
        "$type": "typography",
        "$description": "Hero and campaign headlines, one per page",
        "$value": {
          "fontFamily": [
            "Public Sans"
          ],
          "fontSize": "72px",
          "fontWeight": 600,
          "lineHeight": 1.02,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.1600",
              "fontWeight": "type.weight.semibold",
              "lineHeight": "type.line-height.200",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "56px",
              "lineHeight": 1.02,
              "refs": {
                "fontSize": "type.size.1500",
                "lineHeight": "type.line-height.200"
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
            "Public Sans"
          ],
          "fontSize": "44px",
          "fontWeight": 600,
          "lineHeight": 1.05,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.1400",
              "fontWeight": "type.weight.semibold",
              "lineHeight": "type.line-height.300",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "30px",
              "lineHeight": 1.05,
              "refs": {
                "fontSize": "type.size.1100",
                "lineHeight": "type.line-height.300"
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
            "Public Sans"
          ],
          "fontSize": "36px",
          "fontWeight": 600,
          "lineHeight": 1.1,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.1300",
              "fontWeight": "type.weight.semibold",
              "lineHeight": "type.line-height.400",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "32px",
              "lineHeight": 1.1,
              "refs": {
                "fontSize": "type.size.1200",
                "lineHeight": "type.line-height.400"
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
            "Public Sans"
          ],
          "fontSize": "28px",
          "fontWeight": 600,
          "lineHeight": 1.15,
          "letterSpacing": "-0.02em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.1000",
              "fontWeight": "type.weight.semibold",
              "lineHeight": "type.line-height.500",
              "letterSpacing": "type.letter-spacing.tight"
            },
            "mobile": {
              "fontSize": "22px",
              "lineHeight": 1.15,
              "refs": {
                "fontSize": "type.size.900",
                "lineHeight": "type.line-height.500"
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
            "Public Sans"
          ],
          "fontSize": "20px",
          "fontWeight": 600,
          "lineHeight": 1.3,
          "letterSpacing": "0em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.display",
              "fontSize": "type.size.800",
              "fontWeight": "type.weight.semibold",
              "lineHeight": "type.line-height.700",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "18px",
              "lineHeight": 1.3,
              "refs": {
                "fontSize": "type.size.700",
                "lineHeight": "type.line-height.700"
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
            "Public Sans"
          ],
          "fontSize": "18px",
          "fontWeight": 400,
          "lineHeight": 1.5,
          "letterSpacing": "0em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.700",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.900",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "18px",
              "lineHeight": 1.5,
              "refs": {
                "fontSize": "type.size.700",
                "lineHeight": "type.line-height.900"
              }
            },
            "source": "derived"
          }
        }
      },
      "body-md": {
        "$type": "typography",
        "$description": "Default body text and form values",
        "$value": {
          "fontFamily": [
            "Public Sans"
          ],
          "fontSize": "16px",
          "fontWeight": 400,
          "lineHeight": 1.5,
          "letterSpacing": "0em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.600",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.900",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "15px",
              "lineHeight": 1.5,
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
            "Public Sans"
          ],
          "fontSize": "14px",
          "fontWeight": 400,
          "lineHeight": 1.45,
          "letterSpacing": "0em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.400",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.800",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "13px",
              "lineHeight": 1.45,
              "refs": {
                "fontSize": "type.size.300",
                "lineHeight": "type.line-height.800"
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
            "Public Sans"
          ],
          "fontSize": "14px",
          "fontWeight": 500,
          "lineHeight": 1.25,
          "letterSpacing": "0em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.body",
              "fontSize": "type.size.400",
              "fontWeight": "type.weight.medium",
              "lineHeight": "type.line-height.600",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "14px",
              "lineHeight": 1.25,
              "refs": {
                "fontSize": "type.size.400",
                "lineHeight": "type.line-height.600"
              }
            },
            "source": "derived"
          }
        }
      },
      "caption": {
        "$type": "typography",
        "$description": "Captions, meta and timestamps",
        "$value": {
          "fontFamily": [
            "JetBrains Mono"
          ],
          "fontSize": "12px",
          "fontWeight": 400,
          "lineHeight": 1,
          "letterSpacing": "0.06em"
        },
        "$extensions": {
          "celestial": {
            "refs": {
              "fontFamily": "type.family.mono",
              "fontSize": "type.size.200",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.100",
              "letterSpacing": "type.letter-spacing.wide"
            },
            "mobile": {
              "fontSize": "11px",
              "lineHeight": 1,
              "refs": {
                "fontSize": "type.size.100",
                "lineHeight": "type.line-height.100"
              }
            },
            "textTransform": "uppercase",
            "source": "skill"
          }
        }
      },
      "code": {
        "$type": "typography",
        "$description": "Code, IDs and tabular figures",
        "$value": {
          "fontFamily": [
            "JetBrains Mono"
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
              "fontSize": "type.size.500",
              "fontWeight": "type.weight.regular",
              "lineHeight": "type.line-height.900",
              "letterSpacing": "type.letter-spacing.normal"
            },
            "mobile": {
              "fontSize": "15px",
              "lineHeight": 1.5,
              "refs": {
                "fontSize": "type.size.500",
                "lineHeight": "type.line-height.900"
              }
            },
            "source": "derived"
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
        "$value": "12px",
        "$description": "Inside buttons and inputs (horizontal), small cards",
        "$extensions": {
          "celestial": {
            "ref": "space.3",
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
        "$value": "16px",
        "$description": "Inside cards and panels",
        "$extensions": {
          "celestial": {
            "ref": "space.4",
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
        "$value": "24px",
        "$description": "Inside dialogs, sheets and hero panels",
        "$extensions": {
          "celestial": {
            "ref": "space.6",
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
        "$value": "12px",
        "$description": "Between form fields and paragraphs",
        "$extensions": {
          "celestial": {
            "ref": "space.3",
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
        "$value": "20px",
        "$description": "Between groups inside a section",
        "$extensions": {
          "celestial": {
            "ref": "space.5",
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
        "$value": "32px",
        "$description": "Between a heading block and its content",
        "$extensions": {
          "celestial": {
            "ref": "space.8",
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
      "$value": "64px",
      "$description": "Between page sections",
      "$extensions": {
        "celestial": {
          "ref": "space.16",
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
      "$value": "6px",
      "$description": "Buttons, toggles and other pressable controls",
      "$extensions": {
        "celestial": {
          "ref": "radius.6"
        }
      }
    },
    "field": {
      "$type": "dimension",
      "$value": "6px",
      "$description": "Inputs, selects and text areas",
      "$extensions": {
        "celestial": {
          "ref": "radius.6"
        }
      }
    },
    "badge": {
      "$type": "dimension",
      "$value": "9999px",
      "$description": "Badges, tags and chips",
      "$extensions": {
        "celestial": {
          "ref": "radius.full"
        }
      }
    },
    "box": {
      "$type": "dimension",
      "$value": "6px",
      "$description": "Alerts, toasts, tooltips and other small boxes of text",
      "$extensions": {
        "celestial": {
          "ref": "radius.6"
        }
      }
    },
    "surface": {
      "$type": "dimension",
      "$value": "12px",
      "$description": "Cards, panels and tiles",
      "$extensions": {
        "celestial": {
          "ref": "radius.12"
        }
      }
    },
    "overlay": {
      "$type": "dimension",
      "$value": "12px",
      "$description": "Dialogs, sheets and drawers",
      "$extensions": {
        "celestial": {
          "ref": "radius.12"
        }
      }
    },
    "popover": {
      "$type": "dimension",
      "$value": "6px",
      "$description": "Menus, popovers and dropdown lists",
      "$extensions": {
        "celestial": {
          "ref": "radius.6"
        }
      }
    },
    "nested": {
      "$type": "dimension",
      "$value": "4px",
      "$description": "An element inside a surface: the surface radius minus its padding step, never larger than its parent",
      "$extensions": {
        "celestial": {
          "ref": "radius.4"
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
        "color": "#dbe3e9",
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
        "color": "#dbe3e9",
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
    "field": {
      "$type": "border",
      "$description": "Functional: inputs, checkboxes and radios (3:1 against the page)",
      "$value": {
        "color": "#8796a1",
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
        "color": "#507992",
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
        "color": "#b42318",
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
        "color": "#507992",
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
          0.7,
          0.2,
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
          0.7,
          0.2,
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
          0.7,
          0.2,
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
        "$value": "#f1f4f6"
      },
      "100": {
        "$type": "color",
        "$value": "#e3eaee"
      },
      "200": {
        "$type": "color",
        "$value": "#c7d4dc"
      },
      "300": {
        "$type": "color",
        "$value": "#a4b9c6"
      },
      "400": {
        "$type": "color",
        "$value": "#7a99ac"
      },
      "500": {
        "$type": "color",
        "$value": "#507992"
      },
      "600": {
        "$type": "color",
        "$value": "#45687e"
      },
      "700": {
        "$type": "color",
        "$value": "#385566"
      },
      "800": {
        "$type": "color",
        "$value": "#2b414f"
      },
      "900": {
        "$type": "color",
        "$value": "#1e2e37"
      },
      "950": {
        "$type": "color",
        "$value": "#131d23"
      }
    },
    "secondary": {
      "50": {
        "$type": "color",
        "$value": "#f8f1ee"
      },
      "100": {
        "$type": "color",
        "$value": "#f1e4de"
      },
      "200": {
        "$type": "color",
        "$value": "#e3c9bc"
      },
      "300": {
        "$type": "color",
        "$value": "#d2a793"
      },
      "400": {
        "$type": "color",
        "$value": "#bd7f61"
      },
      "500": {
        "$type": "color",
        "$value": "#a8562f"
      },
      "600": {
        "$type": "color",
        "$value": "#904a28"
      },
      "700": {
        "$type": "color",
        "$value": "#763c21"
      },
      "800": {
        "$type": "color",
        "$value": "#5b2e19"
      },
      "900": {
        "$type": "color",
        "$value": "#402112"
      },
      "950": {
        "$type": "color",
        "$value": "#28150b"
      }
    },
    "neutral": {
      "50": {
        "$type": "color",
        "$value": "#f6f6f7"
      },
      "100": {
        "$type": "color",
        "$value": "#edeeef"
      },
      "200": {
        "$type": "color",
        "$value": "#dbddde"
      },
      "300": {
        "$type": "color",
        "$value": "#c4c7c9"
      },
      "400": {
        "$type": "color",
        "$value": "#a9aeb1"
      },
      "500": {
        "$type": "color",
        "$value": "#8e9498"
      },
      "600": {
        "$type": "color",
        "$value": "#7a7f83"
      },
      "700": {
        "$type": "color",
        "$value": "#63686a"
      },
      "800": {
        "$type": "color",
        "$value": "#4d5052"
      },
      "900": {
        "$type": "color",
        "$value": "#36383a"
      },
      "950": {
        "$type": "color",
        "$value": "#222424"
      }
    },
    "success": {
      "50": {
        "$type": "color",
        "$value": "#edf4f0"
      },
      "100": {
        "$type": "color",
        "$value": "#dbeae0"
      },
      "200": {
        "$type": "color",
        "$value": "#b7d4c1"
      },
      "300": {
        "$type": "color",
        "$value": "#8aba9b"
      },
      "400": {
        "$type": "color",
        "$value": "#549a6c"
      },
      "500": {
        "$type": "color",
        "$value": "#1e7a3e"
      },
      "600": {
        "$type": "color",
        "$value": "#1a6935"
      },
      "700": {
        "$type": "color",
        "$value": "#15552b"
      },
      "800": {
        "$type": "color",
        "$value": "#104221"
      },
      "900": {
        "$type": "color",
        "$value": "#0b2e18"
      },
      "950": {
        "$type": "color",
        "$value": "#071d0f"
      }
    },
    "warning": {
      "50": {
        "$type": "color",
        "$value": "#f6f2eb"
      },
      "100": {
        "$type": "color",
        "$value": "#ece5d6"
      },
      "200": {
        "$type": "color",
        "$value": "#dacaad"
      },
      "300": {
        "$type": "color",
        "$value": "#c2a97a"
      },
      "400": {
        "$type": "color",
        "$value": "#a6823d"
      },
      "500": {
        "$type": "color",
        "$value": "#8a5a00"
      },
      "600": {
        "$type": "color",
        "$value": "#774d00"
      },
      "700": {
        "$type": "color",
        "$value": "#613f00"
      },
      "800": {
        "$type": "color",
        "$value": "#4b3100"
      },
      "900": {
        "$type": "color",
        "$value": "#342200"
      },
      "950": {
        "$type": "color",
        "$value": "#211600"
      }
    },
    "error": {
      "50": {
        "$type": "color",
        "$value": "#f9eded"
      },
      "100": {
        "$type": "color",
        "$value": "#f3dcda"
      },
      "200": {
        "$type": "color",
        "$value": "#e7b9b5"
      },
      "300": {
        "$type": "color",
        "$value": "#d88d87"
      },
      "400": {
        "$type": "color",
        "$value": "#c6584f"
      },
      "500": {
        "$type": "color",
        "$value": "#b42318"
      },
      "600": {
        "$type": "color",
        "$value": "#9b1e15"
      },
      "700": {
        "$type": "color",
        "$value": "#7e1911"
      },
      "800": {
        "$type": "color",
        "$value": "#61130d"
      },
      "900": {
        "$type": "color",
        "$value": "#440d09"
      },
      "950": {
        "$type": "color",
        "$value": "#2b0806"
      }
    }
  },
  "state": {
    "hover": {
      "$type": "color",
      "$value": "#f1f2f3",
      "$description": "Fill behind a hovered row, ghost button or menu item"
    },
    "pressed": {
      "$type": "color",
      "$value": "#e8eaea",
      "$description": "Fill behind a pressed row, ghost button or menu item"
    },
    "selected": {
      "$type": "color",
      "$value": "#e7ecf0",
      "$description": "Fill behind the selected row, tab, chip or tile"
    },
    "on-selected": {
      "$type": "color",
      "$value": "#486d83",
      "$description": "Text and icons on the selected fill"
    },
    "focus": {
      "$type": "color",
      "$value": "#507992",
      "$description": "The focus ring"
    },
    "focus-soft": {
      "$type": "color",
      "$value": "#d9e2e7",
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
        "Public Sans"
      ]
    },
    "body": {
      "$type": "fontFamily",
      "$value": [
        "Public Sans"
      ]
    },
    "mono": {
      "$type": "fontFamily",
      "$value": [
        "JetBrains Mono"
      ]
    },
    "weight-display": {
      "$type": "fontWeight",
      "$value": 600
    },
    "tracking-display": {
      "$type": "dimension",
      "$value": "-.02em"
    },
    "case-label": {
      "$type": "string",
      "$value": "Sentence case"
    }
  },
  "control": {
    "height": {
      "$type": "dimension",
      "$value": "36px",
      "$extensions": {
        "celestial": {
          "core-step": "control.36"
        }
      }
    },
    "radius": {
      "$type": "dimension",
      "$value": "6px",
      "$extensions": {
        "celestial": {
          "core-step": "radius.6"
        }
      }
    }
  },
  "card": {
    "radius": {
      "$type": "dimension",
      "$value": "12px",
      "$extensions": {
        "celestial": {
          "core-step": "radius.12"
        }
      }
    },
    "padding": {
      "$type": "dimension",
      "$value": "16px"
    },
    "shadow": {
      "$type": "shadow",
      "$value": "none"
    }
  },
  "elevation": {
    "mode": {
      "$type": "string",
      "$value": "Hairline only"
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
      "$description": "Cards and tiles; separated by a 1px #dbe3e9 border or a tone step",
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
      "$description": "Hovered or dragged cards, sticky headers; separated by a 1px #dbe3e9 border or a tone step",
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
          "$value": "#0f1418"
        },
        "card": {
          "$type": "color",
          "$value": "#161d22"
        },
        "muted": {
          "$type": "color",
          "$value": "#1c252b"
        }
      },
      "ink": {
        "primary": {
          "$type": "color",
          "$value": "#e6edf1"
        },
        "body": {
          "$type": "color",
          "$value": "#cdd7dd"
        },
        "muted": {
          "$type": "color",
          "$value": "#98a8b3"
        }
      },
      "line": {
        "default": {
          "$type": "color",
          "$value": "#29343c"
        },
        "input": {
          "$type": "color",
          "$value": "#62747f"
        }
      },
      "accent": {
        "$type": "color",
        "$value": "#86abc2"
      },
      "secondary": {
        "$type": "color",
        "$value": "#d98a63"
      },
      "action": {
        "primary-bg": {
          "$type": "color",
          "$value": "#507992"
        },
        "primary-hover": {
          "$type": "color",
          "$value": "#4d7085"
        },
        "primary-active": {
          "$type": "color",
          "$value": "#446375"
        },
        "primary-label": {
          "$type": "color",
          "$value": "#ffffff"
        },
        "outline-hover": {
          "$type": "color",
          "$value": "#1b2329"
        },
        "ghost-hover": {
          "$type": "color",
          "$value": "#252a2e"
        },
        "focus-ring": {
          "$type": "color",
          "$value": "#86abc2"
        }
      },
      "status": {
        "success": {
          "$type": "color",
          "$value": "#5ac77f"
        },
        "warning": {
          "$type": "color",
          "$value": "#e2ad4e"
        },
        "error": {
          "$type": "color",
          "$value": "#f0766b"
        }
      },
      "link": {
        "default": {
          "$type": "color",
          "$value": "#8cafc5"
        }
      },
      "state": {
        "hover": {
          "$type": "color",
          "$value": "#252a2e"
        },
        "pressed": {
          "$type": "color",
          "$value": "#31373b"
        },
        "selected": {
          "$type": "color",
          "$value": "#303e48"
        },
        "on-selected": {
          "$type": "color",
          "$value": "#8cafc5"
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
  "overrides": []
}
```

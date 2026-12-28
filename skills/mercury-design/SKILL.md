---
name: mercury-design
description: "Design-system skill for Mercury. Use whenever creating any UI, landing page, dashboard, app screen, document, deck, report, prototype, or graphic that should look like Mercury — A bright workspace for AI agents: Manrope at weight 500–700, graphite ink on cool white, soft-shadow cards with 16px corners, and one cobalt for actions and agent states. Fonts: Manrope, DM Mono. Icons: Lucide. Triggers on 'Mercury style', 'Mercury look', or any request to design something for a Mercury-branded product. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  core: "2.2"
  dials: "{ density: default, shape: soft, depth: layered, contrast: standard }"
  accent-scope: "actions, links and agent states"
  icons: "lucide"
---

# Mercury — Design System Skill

Mercury is an original design system for a workspace where teams set up AI agents, watch them work and approve what they do. Rounded geometric type, cool white surfaces and soft depth keep it bright; one cobalt marks everything you can act on.

It covers product UI first — agent lists, run timelines, approvals and settings — and the marketing and docs pages that show that product.

Original brand created for Celestial. Cobalt is for actions, links and agent states; status colours always come with an icon and text. Values were chosen for this skill, not taken from any template, kit or design-skill file.

---

## Where these values come from
- **No reference link recorded:** the values come from this skill's own brief or design source (see the introduction), not from a linked website.
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v2.2:** spacing, grid, motion and the accessibility minimums.

## Brand Personality

| Trait | Expression |
|---|---|
| **Bright** | Cool white surfaces with soft depth; nothing heavy or dark except focused panels. |
| **Transparent** | Every agent step is visible: timelines, tool chips and plain-language approvals. |
| **Direct** | One cobalt for what you can act on; everything else stays graphite. |
| **Friendly** | Rounded geometric type and 16px cards keep a technical product approachable. |

Tone of voice: Direct and reassuring, second person, short sentences: say what the agent will do and what you can change. Two-word buttons ('Approve run', 'Edit step').

**Logo** — the supplied mark (SVG, takes currentColor unless it carries its own fill) followed by the wordmark **Mercury** set in the display face (Manrope). Keep clear space equal to the mark's width; never stretch, outline or recolour the mark.

Sample copy in the brand voice: eyebrow `Agents` · headline "Agents you can watch and approve." · body "Set up an agent, see every step it takes, and approve anything that matters before it happens." · CTA "Build an agent" · stat "3,906 steps run today".

---

## Color Tokens

```css
:root {
  /* Palette */
  --mercury-page-background: #fbfbfc;   /* page background */
  --mercury-card-surface: #ffffff;   /* card surface */
  --mercury-band-muted-surface: #f1f2f5;   /* band / muted surface */
  --mercury-border: #dcdfe6;   /* border — decorative hairlines and dividers */
  --mercury-ink: #14161b;   /* ink (headings) and dark panels */
  --mercury-body-text: #33373f;   /* body text */
  --mercury-muted-text: #5c6270;   /* muted text — captions, helper, placeholder */
  --mercury-input-border: #868c99;   /* input border — fields, checkboxes, radios (3:1) */
  --mercury-primary-button: #2547d0;   /* primary button (brand cobalt) */
  --mercury-secondary-brand-colour: #0e7a83;   /* secondary brand colour (teal) — second data series, secondary highlights and agent tags */
  --mercury-primary-button-hover: #1b37a6;   /* primary button hover */
  --mercury-focus-ring: #2547d0;   /* focus ring */
  --mercury-accent: #2547d0;   /* accent — actions, links and agent states */
  --mercury-cobalt-tint: #e8edfc;   /* cobalt tint — selected rows and running states (fill only) */
  --mercury-success: #1d7a4c;   /* success — text and icons */
  --mercury-warning: #8a5a00;   /* warning — text and icons */
  --mercury-error: #b42318;   /* error — text and icons */

  /* Semantic roles (derived from the palette above) */
  --mercury-bg:        #fbfbfc;
  --mercury-surface:   #ffffff;
  --mercury-band:      #f1f2f5;
  --mercury-ink:       #14161b;
  --mercury-ink-2:     #33373f;
  --mercury-muted:     #5c6270;
  --mercury-line:      #dcdfe6;
  --mercury-accent:    #2547d0;
  --mercury-on-accent: #ffffff;
  --mercury-secondary: #0e7a83;
  --mercury-button:    #2547d0;
  --mercury-on-button: #ffffff;
  --mercury-ok:        #1d7a4c;
  --mercury-warn:      #8a5a00;
  --mercury-bad:       #b42318;
}
```

**Palette rules**

- Page is `#fbfbfc`; cards and panels sit on `#ffffff`; use `#f1f2f5` for alternating bands and wells. Never drift the neutrals warmer or cooler than these.
- Text is `#14161b` for headings, `#33373f` for body and `#5c6270` for captions and placeholders. Hairlines are `#dcdfe6`.
- The primary brand colour `#2547d0` fills the primary action; it appears only in these roles: actions, links and agent states. One primary action per screen; the secondary `#0e7a83` balances it.
- Status colours (`#1d7a4c` success, `#8a5a00` warning, `#b42318` danger) mean state, never decoration.
- Layered: white cards sit on a cool-white page with a soft two-layer shadow (0 1px 2px and 0 8px 24px at 6%). Bands step to #f1f2f5. Dark panels use the graphite ink.

---

## Typography

| Role | Font | Weight | Notes |
|---|---|---|---|
| **Display / H1–H3** | Manrope | 700 | letter-spacing -.02em, line-height 1.05–1.1 |
| **Body / UI / H4–H6** | Manrope | 400 (500 for emphasis) | 15–16px, line-height 1.5 |
| **Labels / eyebrows / code** | DM Mono | 400–500 | 11–12px, +0.06em tracking, uppercase eyebrows |

```css
--font-display: 'Manrope', system-ui, sans-serif;
--font-body:    'Manrope', system-ui, sans-serif;
--font-mono:    'DM Mono', ui-monospace, monospace;
```

Load from Google Fonts: `https://fonts.googleapis.com/css2?family=Manrope&family=DM+Mono&display=swap`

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

Everything structural follows **Celestial core v2.2** (`references/core.md`): the 4px spacing scale, the 12-column grid and breakpoints, control and radius ladders, elevation levels, motion durations, accessibility minimums, component anatomy and states. This file never restates core; it records only where Mercury sits on each ladder.

| Dial | Mercury | Sets |
|---|---|---|
| Density | Default | control height 40px, padding step, base font size, table row height |
| Shape | Soft | control radius 8px, card radius 16px, chip radius |
| Depth | Layered | elevation mode: Hairline + faint shadow, border width 1px |
| Contrast | Standard | ink steps, display weight 700, accent intensity |

```css
--control-height: {core.control.40};
--radius-control: {core.radius.8};
--radius-card:    {core.radius.16};
--rule-style:     solid 1px;
```

- Accent scope: **actions, links and agent states** — the accent appears in this role and nowhere else.
- 8px controls, 16px cards, 1px cool hairlines; cards lift with a soft two-layer shadow instead of heavy borders Max content width 1200px.
- A 40px cobalt primary button with 8px corners and a white label; a white secondary button with a 1px border. Inputs are 40px with a 1px #868c99 border that turns cobalt with a soft ring on focus. Cards are white, 16px corners, lifted by a soft shadow; agent states use a cobalt tint fill with cobalt text.


---

## Marketing page layout

Layout family: **product-led — hero, product frame, section cards**.

1. **Nav** — the mark and the wordmark **Mercury** left; one filled 8px button and a bordered icon button right. No links, no border.
2. **Hero, left-aligned** — two-line H1 at weight 400 ending in a full stop, a short muted lead, then the primary and the secondary (outline) button.
3. **Product frame** — full-width card on a blurred greyscale backdrop; the app screenshot inset with a hairline border: sidebar, node-graph canvas, chat panel.
4. **Logo wall** — "Trusted by technical teams at" in muted text, monochrome logos.
5. **Section card** — a media well holding the centred prompt pill, then a 22px title ending in a full stop and muted copy.
6. **Feature intro + 2×2 grid** — thin-line icon in a well → 18px H3 → muted copy.
7. **Feature section cards** — media well with a screenshot, title, copy and a plain `Explore … →` link.
8. **CTA** — centred H2 with a filled and a hairline button; **Footer** — hairline rule, seven sentence-case columns, copyright in muted text.

---

## Components

**Primary button** — bg `#2547d0`, text `#ffffff`, height 40px, padding 0 16px, radius 8px, 14px Manrope 600; hover `#1b37a6`; focus-visible 2px `#2547d0` ring; disabled at 45% opacity.

**States** (core anatomy, brand values) — hover `#1b37a6` (label 9.8:1), active `#183092` + 1px nudge, focus-visible 2px `#2547d0` ring offset 2px (7.0:1 on the page, never removed), disabled at 45% opacity with `aria-disabled`, loading keeps the label with `aria-busy`. Secondary (`#0e7a83`) hovers to `#0c6971` and presses to `#0b5d64`; outline hovers to `#e6e9f8` and presses to `#d4dbf4` with its border in `#2547d0`; dark hovers to `#434549`; ghost hovers to `#ededef` and presses to `#e4e4e6`. Focus, disabled and loading are the same for every type. Fields: hover border `#33373f`, focus border + 3px soft ring in the focus colour, error `#b42318` border plus icon and written fix, success `#1d7a4c`, disabled on `#f1f2f5`. Transitions 120ms; none under prefers-reduced-motion; 44px touch targets on mobile.

**Secondary button** — the outline: white, 1px `#2547d0` border, `#2547d0` label (5.3:1), same geometry; hover `#e6e9f8`, active `#d4dbf4`. Teal `#0e7a83` is the secondary brand colour for data and highlights, never a button fill. **Ghost** — no border, hover bg `#f1f2f5`.

**Input** — height 40px, bg `#ffffff`, 1px `#868c99`, radius 8px, placeholder `#5c6270`; focus border `#2547d0` + 3px soft ring; error border `#b42318`; helper text 12px `#5c6270` below, never in a tooltip.

**Select / menu** — same shell as input with a trailing chevron; menu on `#ffffff` with 8px corners and the overlay shadow; selected row on `#f1f2f5` with a check.

**Checkbox / radio / toggle** — 16px box with 4px corners (radio round), filled `#2547d0` when on; toggle 36×20 pill, knob white, on = `#2547d0`.

**Chip / badge** — 28px chip and 24px badge, radius 8px, soft tint of the semantic colour with its text colour; a dot before the label for live states.

**Card** — bg `#ffffff`, 1px `#dcdfe6`, radius 16px, padding 20px, shadow `0 1px 2px rgba(0,0,0,.06), 0 8px 24px rgba(0,0,0,.06)`; a heading, body copy, and at most one action.

**Table** — header row 12px uppercase mono in `#5c6270`, rows separated by `#dcdfe6`, numerals tabular, status as badges, row actions in a trailing ⋯ menu.

**Alert** — 1px border and soft tint of its semantic colour, 18px icon, bold first sentence, dismiss × at the end; lives in the flow, unlike a toast (dark `#14161b` pill, bottom-centre, one undo action).

**Modal / drawer** — `#ffffff`, radius 16px, overlay shadow, 24px padding; destructive confirm uses a `#b42318` filled button; both close on Escape or a click outside.

**Navigation** — breadcrumbs with chevron separators and the current page in `#14161b`; tabs with a 2px `#2547d0` underline; pagination as 30px square buttons with the current page filled `#14161b`.

**App shell** — 52px top bar on `#ffffff` with a pill search, primary action and avatar; a 40px icon rail and a 200px sidebar with 12.5px items, the active item tinted `#dde2f6`; the body scrolls beneath a sticky chrome.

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

AI agent workspaces, automation products, run logs and the marketing pages that show them.

---

## Do / Don't

**Do** — keep the primary for the one main action and the secondary for balance; set headings in Manrope at weight 700 with -.02em tracking; use 8px controls and 16px panels everywhere; separate surfaces with tone and hairlines; let status colours mean state.

**Don't** — introduce a third brand colour or a second display face; mix corner radii; stack heavy shadows; use colour for decoration; centre what the layout family sets left (or vice versa).

---

## Quick-start CSS

```css
:root{--bg:#fbfbfc;--surface:#ffffff;--band:#f1f2f5;--ink:#14161b;--ink-2:#33373f;--muted:#5c6270;--line:#dcdfe6;--line-strong:#868c99;--accent:#2547d0;--on-accent:#ffffff;--button:#2547d0;--on-button:#ffffff;
--display:'Manrope', system-ui, sans-serif;--body:'Manrope', system-ui, sans-serif;--mono:'DM Mono', ui-monospace, monospace;--r:8px;--rc:16px;}
body{margin:0;background:var(--bg);color:var(--ink);font:400 16px/1.5 var(--body);-webkit-font-smoothing:antialiased}
h1,h2,h3{font-family:var(--display);font-weight:700;letter-spacing:-.02em;line-height:1.1;margin:0}
h1{font-size:clamp(36px,5vw,64px)} h2{font-size:clamp(28px,3.4vw,40px)} h3{font-size:22px}
p{color:var(--ink-2);margin:0}
.eyebrow{font:500 11px/1 var(--mono);letter-spacing:.08em;text-transform:uppercase;color:var(--muted)}
.btn{display:inline-flex;align-items:center;gap:8px;height:40px;padding:0 16px;border-radius:var(--r);background:var(--button);color:var(--on-button);font:600 14px/1 var(--body);border:1px solid transparent;text-decoration:none;cursor:pointer}
.btn.secondary{background:transparent;color:#2547d0;border-color:#2547d0}
.card{background:var(--surface);border:1px solid var(--line);border-radius:var(--rc);padding:20px;box-shadow:0 1px 2px rgba(0,0,0,.06), 0 8px 24px rgba(0,0,0,.06)}
.input{height:40px;border:1px solid var(--line-strong);border-radius:var(--r);background:var(--surface);padding:0 12px;font:inherit;color:var(--ink)}
.input:focus{outline:0;border-color:var(--accent);box-shadow:0 0 0 3px #dde2f6}
.badge{display:inline-flex;align-items:center;height:24px;padding:0 10px;border-radius:var(--r);font-size:12px;font-weight:600;background:#dde2f6;color:#2547d0}
.logo{display:inline-flex;align-items:center;gap:8px;font:700 19px/1 var(--display)}
```

When building for Mercury: start from this CSS, keep every surface on these tokens, and let the primary carry the eye, with the secondary for balance.

## Brand colours
Two brand colours balance every Mercury output. **Primary** `#2547d0` — the primary action, outline buttons (border `#2547d0`, label `#2547d0`, which is also the secondary button), the logo and the key figure. **Secondary** `#0e7a83` — never a button fill: secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#0d6e76` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#2547d0` → hover `#1b37a6` → active `#183092`; secondary (the outline) → `#e6e9f8` → `#d4dbf4`; outline fill → `#e6e9f8` → `#d4dbf4`; ghost → `#ededef` → `#e4e4e6`. Focus-visible is a 2px `#2547d0` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

## Dark mode
Mercury's dark palette was designed for this skill and checked against the same contrast rules as the light one. The roles are the same in both modes; only these values change (`modes.dark` in `tokens.json`, the whole file as `assets/tokens.dark.json`, and the `.dark` block in the Tailwind theme). Type, spacing, radius and motion are shared.

| Role | Light | Dark |
|---|---|---|
| Page | `#fbfbfc` | `#0f1115` |
| Card surface | `#ffffff` | `#181b21` |
| Section band | `#f1f2f5` | `#20242c` |
| Ink | `#14161b` | `#eceef2` |
| Body text | `#33373f` | `#d3d7df` |
| Muted text | `#5c6270` | `#9aa1af` |
| Border | `#dcdfe6` | `#2b303a` |
| Field border | `#868c99` | `#6b7385` |
| Brand | `#2547d0` | `#7d95f5` |
| Primary button | `#2547d0` | `#3d5ff0` |
| Button label | `#ffffff` | `#ffffff` |
| Secondary | `#0e7a83` | `#3fc6cf` |
| Focus | `#2547d0` | `#7d95f5` |
| Success (fills and icons) | `#1d7a4c` | `#4fca8c` |
| Success text | `#1a6e44` | `#4fca8c` |
| Warning (fills and icons) | `#8a5a00` | `#e2ad4e` |
| Warning text | `#8a5a00` | `#e2ad4e` |
| Error (fills and icons) | `#b42318` | `#f0766b` |
| Error text | `#b42318` | `#f0766b` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
No imagery rules came with the references, so these Celestial defaults apply until the brand's own are added:
- **Photography:** real people and products in natural light, one clear subject, no stock clichés; crop to the card corner (16px).
- **Illustration:** flat shapes in the palette — the primary `#2547d0`, the secondary `#0e7a83` and the neutrals — with no gradients unless the brand uses them.
- **Icons:** Lucide icons at 16–24px in `currentColor`, never as the only label for an action.
- **Text on images:** only over a scrim or a calm area, and still at 4.5:1.

### Photos
Chosen from the photo library to fit the brand (search: “bright modern office team at work”). Show each from its link and keep its credit beside it; never copy the file into the product.

- **Hero** — a laptop on a bright white desk. Photo by [NordWood Themes](https://unsplash.com/@nordwood?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1566476927456-446189d7b1ca?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8M3x8YnJpZ2h0JTIwbW9kZXJuJTIwb2ZmaWNlJTIwdGVhbSUyMGxhcHRvcHxlbnwxfDB8fGJsdWV8MTc5NjY5NzcwOHww&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **Feature** — two colleagues sketching a plan at a white table. Photo by [ThisisEngineering](https://unsplash.com/@thisisengineering?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1581090698407-7d93959da202?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8N3x8YnJpZ2h0JTIwbW9kZXJuJTIwb2ZmaWNlJTIwdGVhbSUyMGxhcHRvcHxlbnwxfDB8fGJsdWV8MTc5NjY5NzcwOHww&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **People** — three women sitting on chairs front of table. Photo by [Christina @ wocintechchat.com M](https://unsplash.com/@wocintechchat?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1573497701175-00c200fd57f0?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8NXx8dGVhbXMlMjBidWlsZGluZyUyMGFnZW50JTIwYXV0b21hdGlvbiUyMGV4cGxhaW4lMjB3b3Jrc3BhY2VzfGVufDF8MHx8Ymx1ZXwxNzk2Njk3Njk2fDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80

### Illustration files
Original illustrations drawn from this skill's tokens in its isometric line drawing style — the accent only where it marks the one thing that matters, corners from the shape dial. Use them as they are or as the model for new ones.

- **Hero** — [`assets/illustrations/hero.svg`](assets/illustrations/hero.svg) · dark: [`assets/illustrations/hero-dark.svg`](assets/illustrations/hero-dark.svg)
- **Feature** — [`assets/illustrations/feature.svg`](assets/illustrations/feature.svg) · dark: [`assets/illustrations/feature-dark.svg`](assets/illustrations/feature-dark.svg)
- **Spot** — [`assets/illustrations/spot.svg`](assets/illustrations/spot.svg) · dark: [`assets/illustrations/spot-dark.svg`](assets/illustrations/spot-dark.svg)

## Agent prompt guide
How an AI agent should build anything with Mercury:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them. Inside a component use its component tokens (`button.primary.background.default`, `input.border.focus`); elsewhere use semantic roles (`color.text.primary`, `color.background.canvas`); never a palette step such as `color.brand.600`.
2. **Actions.** One primary action per view: `#2547d0` with a `#ffffff` label, 8px corners, 40px tall, 16px side padding, 14px at weight 600. Next most important: an outline button (`#2547d0` border, `#2547d0` label). Everything else: outline or ghost.
3. **Type.** Headings in Manrope at weight 700; body in Manrope at 16px; labels in Sentence case.
4. **Surfaces.** Page `#fbfbfc`, cards `#ffffff` with 16px corners, hairlines `#dcdfe6`, field borders `#868c99`.
5. **Brand colour scope.** `#2547d0` is for actions, links and agent states; success `#1d7a4c`, warning `#8a5a00` and error `#b42318` mean state only, always with words or an icon; as text use their text colours (`#1a6e44`, `#8a5a00`, `#b42318`), which read 4.5:1 on the page, the cards and their own tints.
6. **States.** Hover `#1b37a6`, pressed `#183092`, focus a 2px `#2547d0` ring, disabled at 45%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the Mercury style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in Mercury.”
- “Write a launch email in Mercury's voice with one call to action.”

## Choosing a template
Mercury ships ready-made templates. When someone asks for a deck, a document, a poster, a banner, a page or a screen, pick one here before you start building.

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
These apply at every level: tokens, components, patterns and templates. Celestial AI follows the same list when it drafts for Mercury.

1. **Resolve the brand and the core first.** This is Mercury, on Celestial core v2.2. Read `tokens.json` and this file before you build, and don't mix in another brand's values.
2. **Reuse before you add.** Core components (66, in `references/components.md`) come first. This skill's own components: none yet. Patterns: `pattern:run-timeline`, `pattern:approval-card`, `pattern:tool-chip`, `pattern:agent-card`. Templates: none yet, plus the starter screens and documents. Place a component with `<div data-component="<file stem>">` instead of copying its markup; `references/registry.json` says what uses what.
3. **Semantic tokens only.** Inside a component use its component tokens (`button.primary.background.default`); elsewhere semantic roles (`color.text.primary`). Never type a colour, size or font, and never use a palette-only step (listed under *Colour tokens*) for an interface role.
4. **Respect locked values and overrides.** 14 values are locked by core (spacing grid, motion, accessibility, the size ladders). This skill declares no overrides. Don't change them; if one seems wrong, say so.
5. **Compose from components and patterns.** A pattern is made of components and lists every one it uses (content components such as `core:heading`, `core:text` and `core:image` included). A template is made of components and patterns: mark each section that is a pattern with `data-pattern="<pattern id>"` (this skill's patterns above, or the core ones in `references/patterns.md`, such as `pattern:core-hero`), place a component with `data-component`, and mark any other heading, text, image or logo with `data-content="core:<component>"`. Leave no loose piece: the validator refuses a pattern with no components and a template piece that is neither.
6. **Flag what is missing.** If you need a token, component, pattern or template Mercury doesn't have, say so and propose it as an extension (a new component with its atomic level and dependencies, a named colour with its job, or an override with a reason). Don't invent it inline.

## Brand assets
### Logo (SVG)
Use this mark as-is: don't redraw, recolour (except to one solid colour on dark backgrounds), stretch or add effects. File: `assets/logo.svg`.

```svg
<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><circle cx="12" cy="12" r="12" fill="#2547d0"/></svg>
```

### Fonts
| Family | Used for | Weights | Source and licence |
|---|---|---|---|
| Manrope | Display, Body | 400, 500, 600, 700 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Manrope |
| DM Mono | Mono | 400 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/DM+Mono |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make Mercury work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.

## Reference files
This file holds what every Mercury task needs. The detail is in files beside it — open one when a task calls for it:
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

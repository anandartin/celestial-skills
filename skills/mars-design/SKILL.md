---
name: mars-design
description: "Design-system skill for Mars, an original AI customer-agent brand: IBM Plex Serif 300 headlines on warm paper neutrals, Mars rust as the primary and wine as the secondary brand colour, aubergine ink, 4px buttons, numbered mono eyebrows, solid hairlines, Phosphor icons. Use for any Mars-branded UI, page, doc, deck or graphic. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  core: "2.2"
  dials: "{ density: comfortable, shape: sharp, depth: flat, contrast: quiet }"
  accent-scope: "primary action and stat numbers"
  icons: "phosphor"
  overrides: "[]"
---

# Mars — Design System Skill

Mars is an AI customer agent (an original brand — never reference or copy any real company's site or copy). Its site sells a serious product with an **editorial, paper-and-ink** aesthetic: light serif display type, dusty warm surfaces with a faint red-earth cast, deep aubergine ink, and Mars rust for the one action that matters and the number that proves it, and numbered mono labels that read like field notes. Tokens below are the canonical Mars values.

---

## Where these values come from
- **No reference link recorded:** the values come from this skill's own brief or design source (see the introduction), not from a linked website.
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v2.2:** spacing, grid, motion and the accessibility minimums.

## Brand Personality

| Trait | Expression |
|---|---|
| **Editorial** | Big, light-weight serif headlines set tight, like a magazine cover, not a SaaS hero |
| **Evidence-led** | Copy leans on numbers ("81% resolved without a hand-off", "38 seconds") — the rust accent exists to highlight them |
| **Calm & confident** | Almost no colour, generous whitespace, short declarative sentences |
| **Technical / precise** | Mono uppercase labels numbered like field notes (`01 / SUPPORT`), solid 1px hairlines, figures set in mono |
| **Warm, not sterile** | Dust tones (dust, sand, dune, canvas) with a faint red-earth cast instead of pure white or cool grey |

Tone of voice: plain, declarative, first-person plural ("Mars reads the whole thread…", "We score every reply…"). Plain explanations in order ("How Mars works", step by step). No exclamation marks, no hype adjectives. All copy is original — write fresh product copy in this voice rather than reusing lines from any existing website.

**Logo** — a solid rust disc (`#c1440e`, 24–26px) followed by the wordmark **Mars** set in a bold grotesk (Inter 700, −0.03em tracking, optically same height as the disc). Reversed on ink the disc stays rust where it reaches 3:1, otherwise it turns white; on a rust surface the disc turns white. Never outline, stretch or recolour the disc beyond these one-colour versions.

---

## Color Tokens

```css
:root {
  /* Ink */
  --mars-ink:          #241721;   /* headings, primary buttons */
  --mars-ink-80:       #451804;   /* secondary text */
  --mars-ink-60:       #735650;   /* tertiary text */
  --mars-ink-50:       #8d6e67;   /* neutral borders */
  --mars-ink-20:       #dccac7;   /* decorative borders / solid hairlines */
  --mars-ink-10:       #e6d6d4;
  --mars-ink-5:        #f0e4e3;

  /* Paper */
  --mars-white:        #ffffff;   /* page body */
  --mars-dust:         #fbf7f6;   /* page, nav, elevated surfaces (default "paper") */
  --mars-dune:         #f0e7e7;   /* warm section bands */
  --mars-sand:         #f6efee;   /* cards, nav highlight */
  --mars-canvas:       #ebdcda;   /* darker warm panel */
  --mars-linen:        #e3d0cd;
  --mars-clay:         #d9c3bf;   /* muted UI, disabled, logo-wall grey */
  --mars-beige:        #d6c0bb;

  /* Brand colours — rust is the primary; wine, the secondary, is used about one part to four */
  --mars-rust:         #c1440e;   /* stat figures, progress bars, 8px marker squares */
  --mars-rust-15:      rgba(193, 68, 14, 0.15);  /* soft tint behind rust figures */
  --mars-wine:         #741630;   /* secondary brand colour: second data series, secondary highlights, quote marks */
  --mars-wine-10:      #f3e6ea;   /* wine tint: secondary badges and selected rows (fill only) */

  /* Interaction */
  --mars-rust-deep:    #9a3409;   /* primary-button hover */
  --mars-focus:        #c1440e;   /* focus ring */

  /* Dark surfaces (rare — video/feature panels) */
  --mars-deep-wine:       #40152a;   /* dark media panel */
  --mars-deep-wine-dark:  #241721;

  /* Semantic */
  --mars-error:        #a81b28;
  --mars-positive:     #3a733b;
  --mars-warning:      #8a4f00;
  --mars-negative:     #a81b28;
}
```

**Palette rules**

- Default page is white or dust; alternate long sections with `dune` / `sand` panels to create rhythm. Never use cool greys.
- Text uses the ink tokens, never black at an opacity: headings `#241721` (aubergine ink), body `#451804` (14.3:1), tertiary and hints `#735650` (6.2:1). Nothing that must be read is lighter than `#735650`.
- Two brand colours balance each other. **Rust** `#c1440e` is the primary: the primary button, the logo and the number inside a stat. **Wine** `#741630` is the secondary: the second data series, secondary badges, quote marks and links in long text. Use roughly four parts rust to one part wine, and never put the two side by side as equal fills.
- Rust is used sparingly: Use it on the *number* inside a stat ("<span class=mars>81%</span> resolved without a hand-off"), on a thin 2px progress line, on an 8×8px square bullet — beyond the primary button, the logo disc and the focus ring, nowhere else. No rust backgrounds, and never more than one rust button on a screen.
- Borders and dividers are solid 1px hairlines in `#dccac7`; never dashed.
- The primary button is **Mars rust** `#c1440e` with a white label, deepening to `#9a3409` on hover — one per screen.

---

## Typography

Mars's display face is **IBM Plex Serif**; the sans is **Inter** and the mono is **Geist Mono** — all on Google Fonts (`https://fonts.googleapis.com/css2?family=IBM+Plex+Serif:wght@300;400&family=Inter:wght@400;500;700&family=Geist+Mono:wght@400&display=swap`). Use IBM Plex Serif at **weight 300 (Light)** for every display size to keep the light, editorial feel; its slab-ish, slightly technical drawing pairs naturally with the mono eyebrows. Track H1 at −0.035em to −0.045em because Plex Serif runs wide.

| Role | Font | Fallback (Google Fonts) | Weight | Notes |
|---|---|---|---|---|
| **Display / H1–H4** | IBM Plex Serif | Newsreader 300 → Georgia | 300 | Light, tight, editorial |
| **UI / Body / H5–H6** | Inter | Hanken Grotesk → system-ui | 400 (500 for emphasis) | Never bold headlines |
| **Labels / Eyebrows / Captions** | Geist Mono | JetBrains Mono → IBM Plex Mono | 400 | Uppercase, tracked |

```css
--font-serif: "IBM Plex Serif", "Newsreader", Georgia, serif;
--font-sans:  "Inter", "Hanken Grotesk", ui-sans-serif, system-ui, sans-serif;
--font-mono:  "Geist Mono", "JetBrains Mono", ui-monospace, monospace;
```

### Type scale (desktop / tablet / mobile)

| Token | Size | Line-height | Letter-spacing | Font |
|---|---|---|---|---|
| heading-1 | 100px / 80px / 48px | 0.9 / 1 / 1 | −4px / −2.4px / −1.4px | serif 300 |
| heading-2 | 80px / 64px / 40px | 1 / .95 / .95 | −2.4px / −1.9px / −1.2px | serif 300 |
| heading-3 | 54px / 40px / 30px | 1 | −1.6px / −1.2px / −1px | serif 300 |
| heading-4 | 40px / 28px / 22px | 1 / 1 / 1.1 | −1.2px / −.85px / −.65px | serif 300 |
| heading-5 | 24px / 20px | 1 | −.5px / −.4px | sans 400 |
| heading-6 | 20px / 18px | 1.2 | −.2px | sans 400 |
| callout | 28px / 24px | 1 | −1px / −.7px | serif 300 |
| body-xl | 25.6px / 20px / 18px | 1.15 / 1.1 | −.8px / −.6px | sans 400 |
| body-lg | 18px | 1.4 | −.16px | sans 400 |
| body | 14–16px | 1.4–1.5 | 0 | sans 400 |
| label | 12px (11px in nav) | 1 | +.6px, **uppercase** | mono 400 |
| button-lg / sm | 16px / 14px | 1.1 | −.16px / 0 | sans 400 |

**Typography rules**

- Headlines are **light serif with negative tracking** (≈ −2.5% to −4% of font size). Never bold, never all-caps.
- Steps carry a small mono number above the heading (`03 / MEASURE`), never a large serif index.
- Eyebrows and metadata use mono uppercase with a number and a slash, no brackets: `01 / SUPPORT`, `CASE / NORTHWIND`. Footnotes use a superscript number.
- Body paragraphs are short (1–2 sentences), 18px on desktop, `#451804`. Inline links in long text are wine `#741630`, underlined.

---

## Shape and density — dials on the core ladders

Everything structural follows **Celestial core v2.2** (`references/core.md`): the 4px spacing scale, the 12-column grid and breakpoints, control and radius ladders, elevation levels, motion durations, accessibility minimums, component anatomy and states. This file never restates core; it records only where Mars sits on each ladder.

| Dial | Mars | Sets |
|---|---|---|
| Density | Comfortable | control height **40px**, generous padding step, 18px body on desktop, 52px table rows |
| Shape | Sharp | control radius **4px**, card radius **12px**, chips full |
| Depth | Flat | elevation renders as background steps (white → dust → dune → sand), no shadows; 1px borders |
| Contrast | Quiet | aubergine ink with warm brown text steps, display weight 300, accent on numbers only |

```css
--control-height: {core.control.40};
--radius-control: {core.radius.4};
--radius-card:    {core.radius.12};
--rule-style:     solid 1px;
```

- Accent scope: **stat numbers** — rust appears on the number inside a stat, a 2px progress line and 8px square markers — beyond the primary button, the logo disc and the focus ring, nowhere else.
- Max content width 1280px; sections separated by solid hairlines and dune bands. Sticky top nav 56px.
- Figures are the signature: one large rust number per panel, labelled in mono (see Signature patterns).

**Overrides** — none; Mars sits on the core ladders.

---

## Marketing page layout

The Mars landing page structure, in this order (all copy below is original sample copy — vary it freely in the same voice):

1. **Nav, 56px** — the Mars mark + wordmark; links (Platform ⌄, How it works, Customers, Pricing, Docs); right: `Sign in` as a plain link, then a **rust `Try Mars`** and an **outlined `Book a demo`** button (4px radius).
2. **Hero** — two columns. Left: a light serif H1 at the heading-1 size (100px desktop, 80px tablet, 48px mobile) (“Support that answers, not deflects.”), one sentence beneath and the two buttons. Right: a sand panel holding one large figure in rust (`81%`) with its mono label. No illustration.
3. **How Mars works** — four steps in a row on desktop (stacked on mobile), each a mono number (`01 / CONNECT`), a serif H3 and one short paragraph, separated by solid hairlines.
4. **Proof band** — a full-width dune band with three figures (number in rust, label in body ink) and a customer quote.
5. **Detail sections** — alternating text and product frames: a **dark media panel** (`#40152a`, mono label, bordered ▶ Play), a use-case list (Support, Sales, Onboarding), a fictional logo row in clay, and security chips.
6. **Closing section** repeats the two CTAs.
7. **Footer** — sand, five mono-uppercase group labels with plain 14px links, a solid rule, `© 2026 Mars` and a plain status line.

Rhythm: 64px between sections; left-aligned and ragged-right; dust page with sand and dune bands; rust carries the figures and wine the second series, about four to one.

---

## Components

**Primary button** — `bg #c1440e`, `color #fff`, 1px solid #c1440e, radius 4px, height 40px, padding 0 14px, 14–16px sans. Hover: `bg #9a3409`. Active: `#882e08`. Disabled: 45% opacity.

**Secondary button** — wine `#741630` fill, white label (11.1:1), same geometry. Hover `#641329`, active `#581124` + 1px nudge. Wine is the secondary brand colour: one secondary button beside the rust primary, never two of them.

**Text link / nav item** — 16px sans, no underline in nav; hover bg `rgba(0,0,0,.08)` with 6px radius. Arrow links end in `→`.

**Stat callout** — mono eyebrow above, then `<span style="color:#c1440e">81%</span> resolved without a hand-off` in serif callout size; charts beneath use rust bars on `sand` with solid hairline gridlines and mono axis labels.

**Card / panel** — `sand #f6efee` or `dune #f0e7e7` fill, no shadow, 12px radius, 20–24px padding, optional subtle paper-grain texture (very low-opacity noise).

**Numbered section header** — `02 / CUSTOMERS` in small mono above a serif H2.

**Eyebrow** — 12px mono uppercase, +0.6px tracking, tertiary ink, numbered with a slash (`01 / SUPPORT`), never bracketed.

**Logo wall** — monochrome logos in `clay #d9c3bf`, evenly spaced, no borders.

**Accordion / footer** — mono uppercase group labels (`PLATFORM`, `CUSTOMERS`), solid 1px dividers, plus/minus on the right, plain 14px links beneath.

**Dark media panel** — `#40152a` (deep wine) background with a bordered "▶ Play" ghost button; keep text white at 60–100% opacity.

---

## Icons — Phosphor

Mars's chrome uses very few glyphs (chevrons, a play triangle, the `↑` submit, `→` arrows). Where a real icon set is needed, use **[Phosphor Icons](https://phosphoricons.com/)** — MIT licensed, free for commercial use, no attribution required.

- **Weight:** `regular` everywhere (1.5px optical stroke). Use `light` for large 32px+ marks; never `bold`, `fill` or `duotone` — Mars's line work is thin and even.
- **Size:** 16px inline with text, 20px in buttons and nav, 24px in feature lists. Icons take `currentColor` — the same ink token as the text they sit beside (ink, body or tertiary), never black at an opacity and never rust.
- **Install:** `<script src="https://unpkg.com/@phosphor-icons/web@2.1.1"></script>` then `<i class="ph ph-magnifying-glass"></i>`; or `npm i @phosphor-icons/react` and `<MagnifyingGlass size={16} />`; or inline the SVG from `@phosphor-icons/core/assets/regular/*.svg`.
- **Core set for Mars surfaces:** `magnifying-glass`, `arrow-right`, `arrow-up-right`, `caret-down`, `caret-right`, `play`, `check`, `x`, `plus`, `chat-circle`, `headset`, `phone`, `envelope`, `robot`, `sparkle`, `shield-check`, `lock`, `plugs`, `flow-arrow`, `chart-line-up`, `file-text`, `gear`, `user`, `users`, `globe`, `lightning`, `brain`, `list`, `dots-three`.
- Pair an icon with a mono eyebrow, not a heading: `CLIP / 01 ▶ Watch a refund handled end to end`.

---

## Signature patterns

Mars extends core with four patterns, each built from contract tokens only (see `references/patterns.md`): **Field-note step** (mono number with a slash → display H3 → one short paragraph, steps in a row), **Proof band** (full-width dune band → three figures with the number in accent → one quote), **Stat callout** (mono eyebrow → serif callout with the number in accent → mono footnote) and **Dark media panel** (deep wine surface with a bordered ▶ ghost button).

---

## Interaction states and accessibility

Anatomy and states are locked by Celestial core v2.2; this brand supplies only the values. Every component specifies default, hover, focus-visible, active, disabled and loading; fields add error and success.

| State | Primary button | Secondary / ghost | Field |
|---|---|---|---|
| Hover | fill `#9a3409` | fill one neutral step darker, border to body ink | border to body ink |
| Active | one further step + 1px nudge | one further neutral step | — |
| Focus-visible | 2px `#c1440e` ring, 2px offset (4.8:1 on the page) — never removed | same ring | border + 3px soft ring in the focus colour |
| Disabled | 45% opacity, `aria-disabled="true"`, no pointer events | same | muted fill, legible text |
| Loading | spinner + label kept, `aria-busy="true"` | same | — |
| Error / success | — | — | status border + icon + written message (never colour alone) |

Labels stay at 4.5:1 or better on every fill, focus rings at 3:1 or better against the page, touch targets 44px on mobile, transitions 120ms and none under `prefers-reduced-motion`.

---

## Do / Don't

**Do** — Lead with one big light serif line; let whitespace do the work; put every key metric in rust; number mono labels with a slash; alternate dust and dune sections; keep corners near-square on controls; write original copy in the Mars voice.

**Don't** — Use bold or uppercase headlines; add gradients, glows, or drop shadows; use rust as a background or on more than one button per screen; add any hue beyond rust and its secondary, wine; use dashed rules or bracketed labels; use cool greys or pure `#f5f5f5`; over-round buttons (>6px); use more than one accent colour per screen; reuse headlines, taglines or customer names from any real company's website.

---

## Quick-start CSS

```css
:root{--ink:#241721;--paper:#fbf7f6;--dune:#f0e7e7;--sand:#f6efee;--rust:#c1440e;--hover:#9a3409;--muted:#735650;--wine:#741630;--wine-hover:#641329;--line:#dccac7;--on-brand:#ffffff;
--serif:"IBM Plex Serif","Newsreader",Georgia,serif;
--sans:"Inter","Hanken Grotesk",system-ui,sans-serif;
--mono:"Geist Mono","JetBrains Mono",ui-monospace,monospace;}
body{margin:0;background:var(--paper);color:var(--ink);font:400 16px/1.5 var(--sans);-webkit-font-smoothing:antialiased}
h1,h2,h3{font-family:var(--serif);font-weight:300;line-height:1;margin:0}
h1{font-size:clamp(48px,8vw,100px);letter-spacing:-.04em;line-height:.9}
h2{font-size:clamp(40px,6vw,80px);letter-spacing:-.03em}
.eyebrow{font:400 12px/1 var(--mono);letter-spacing:.6px;text-transform:uppercase;color:var(--muted)}
.btn{display:inline-flex;align-items:center;gap:8px;height:40px;padding:0 14px;border-radius:4px;font:400 14px/1.1 var(--sans);border:1px solid var(--rust);background:var(--rust);color:var(--on-brand);text-decoration:none;transition:background .15s}
.btn:hover{background:var(--hover);border-color:var(--hover)}
.btn.secondary{background:var(--wine);color:var(--on-brand);border-color:var(--wine)}.btn.secondary:hover{background:var(--wine-hover)}
.rule{border:0;border-top:1px solid var(--line);margin:0}
.stat{font-family:var(--serif);font-weight:300;font-size:28px;letter-spacing:-1px}
.stat b{font-weight:300;color:var(--rust)}
.panel{background:var(--sand);border-radius:12px;padding:24px}
section{padding:clamp(64px,10vw,160px) clamp(20px,4vw,48px)}
section.dune{background:var(--dune)}
.logo{display:inline-flex;align-items:center;gap:8px;font:700 19px/1 var(--sans);letter-spacing:-.03em}
.logo::before{content:"";width:24px;height:24px;border-radius:50%;background:var(--rust)}
```

When building for Mars: start from this CSS, keep the page 95% ink-on-dust, and let one rust number carry the eye.

## Brand colours
Two brand colours balance every Mars output. **Primary** `#c1440e` — the primary action, outline buttons (border `#c1440e`, label `#a43a0c`), the logo and the key figure. **Secondary** `#741630` — the secondary button (`#741630` fill, `#ffffff` label), secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#741630` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#c1440e` → hover `#9a3409` → active `#882e08`; secondary `#741630` → `#641329` → `#581124`; outline fill → `#f5e5df` → `#f1d7cc`; ghost → `#eeeae9` → `#e6e1e1`. Focus-visible is a 2px `#c1440e` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

## Named colours
Mars's colours beyond the role palette, by group. Use each only for its job: a **fill** carries ink text, **text** reads at 4.5:1, **graphic** and **chart** colours reach 3:1 against the page, **decorative** colours never carry meaning. In code use the variable (`var(--mk-named-<name>)`, Tailwind `bg-<name>`) or the token (`named.<name>` in `tokens.json`), never the hex, so dark mode follows.

### neutral borders and dividers
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `mars-ink-50` | `#8d6e67` | `#8d6e67` | graphic | neutral borders and dividers (graphics) |

### ink tint
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `mars-ink-10` | `#e6d6d4` | `#4d424b` | fill | ink tint — quiet fills |
| `mars-ink-5` | `#f0e4e3` | `#4f454e` | fill | ink tint — the faintest fill |

### darker warm panel
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `mars-canvas` | `#ebdcda` | `#4e434c` | fill | darker warm panel |

### warm neutral fill
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `mars-linen` | `#e3d0cd` | `#4c4049` | fill | warm neutral fill |
| `mars-beige` | `#d6c0bb` | `#4a3d45` | fill | warm neutral fill — paper tone |

### muted UI
| Name | Light | Dark | Job | Use |
|---|---|---|---|---|
| `mars-clay` | `#d9c3bf` | `#6f6164` | decorative | muted UI, disabled and logo-wall grey (graphics) |

## Dark mode
Mars's dark palette was designed for this skill and checked against the same contrast rules as the light one. The roles are the same in both modes; only these values change (`modes.dark` in `tokens.json`, the whole file as `assets/tokens.dark.json`, and the `.dark` block in the Tailwind theme). Type, spacing, radius and motion are shared.

| Role | Light | Dark |
|---|---|---|
| Page | `#fbf7f6` | `#18111a` |
| Card surface | `#f6efee` | `#221824` |
| Section band | `#f0e7e7` | `#2c2030` |
| Ink | `#241721` | `#f1e9e6` |
| Body text | `#451804` | `#ddd0cc` |
| Muted text | `#735650` | `#b39c98` |
| Border | `#dccac7` | `#3b2b38` |
| Field border | `#a07e76` | `#8e727b` |
| Brand | `#c1440e` | `#ee8052` |
| Primary button | `#c1440e` | `#c1440e` |
| Button label | `#ffffff` | `#ffffff` |
| Secondary | `#741630` | `#e0718f` |
| Focus | `#c1440e` | `#ee8052` |
| Success (fills and icons) | `#3a733b` | `#7fbf80` |
| Success text | `#376d38` | `#7fbf80` |
| Warning (fills and icons) | `#8a4f00` | `#e3a750` |
| Warning text | `#8a4f00` | `#e3a750` |
| Error (fills and icons) | `#a81b28` | `#ef6b74` |
| Error text | `#a81b28` | `#ef6b74` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
No imagery rules came with the references, so these Celestial defaults apply until the brand's own are added:
- **Photography:** real people and products in natural light, one clear subject, no stock clichés; crop to the card corner (12px).
- **Illustration:** flat shapes in the palette — the primary `#c1440e`, the secondary `#741630` and the neutrals — with no gradients unless the brand uses them.
- **Icons:** Phosphor icons at 16–24px in `currentColor`, never as the only label for an action.
- **Text on images:** only over a scrim or a calm area, and still at 4.5:1.

### Photos
Chosen from the photo library to fit the brand (search: “people reading documents in warm light”). Show each from its link and keep its credit beside it; never copy the file into the product.

- **Hero** — woman reading book while sitting at window. Photo by [Yuri Efremov](https://unsplash.com/@yuriefremov?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1529016912215-a4c95c80d1dc?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8MXx8cGVvcGxlJTIwcmVhZGluZyUyMGRvY3VtZW50cyUyMHdhcm0lMjBsaWdodHxlbnwxfDB8fHwxNzk2Njk3NzA4fDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **Feature** — a woman sitting at a table reading a paper. Photo by [Anastassia Anufrieva](https://unsplash.com/@antoie?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1695388474402-ed805a890d8d?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8M3x8cGVvcGxlJTIwcmVhZGluZyUyMGRvY3VtZW50cyUyMHdhcm0lMjBsaWdodHxlbnwxfDB8fHwxNzk2Njk3NzA4fDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **People** — A person carefully examines a folded paper. Photo by [Dang Truong](https://unsplash.com/@dangtruong000?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1747155827772-b89ff5bb5864?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8NHx8cGVvcGxlJTIwcmVhZGluZyUyMGRvY3VtZW50cyUyMHdhcm0lMjBsaWdodHxlbnwxfDB8fHwxNzk2Njk3NzA4fDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80

### Illustration files
Original illustrations drawn from this skill's tokens in its line-only drawing style — the accent only where it marks the one thing that matters, corners from the shape dial. Use them as they are or as the model for new ones.

- **Hero** — [`assets/illustrations/hero.svg`](assets/illustrations/hero.svg) · dark: [`assets/illustrations/hero-dark.svg`](assets/illustrations/hero-dark.svg)
- **Feature** — [`assets/illustrations/feature.svg`](assets/illustrations/feature.svg) · dark: [`assets/illustrations/feature-dark.svg`](assets/illustrations/feature-dark.svg)
- **Spot** — [`assets/illustrations/spot.svg`](assets/illustrations/spot.svg) · dark: [`assets/illustrations/spot-dark.svg`](assets/illustrations/spot-dark.svg)

## Agent prompt guide
How an AI agent should build anything with Mars:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them. Inside a component use its component tokens (`button.primary.background.default`, `input.border.focus`); elsewhere use semantic roles (`color.text.primary`, `color.background.canvas`); never a palette step such as `color.brand.600`.
2. **Actions.** One primary action per view: `#c1440e` with a `#ffffff` label, 4px corners, 40px tall, 14px side padding, 14px at weight 400. Next most important: the secondary button (`#741630` fill, `#ffffff` label). Everything else: outline or ghost.
3. **Type.** Headings in IBM Plex Serif at weight 300; body in Inter at 16px; labels in UPPERCASE.
4. **Surfaces.** Page `#fbf7f6`, cards `#f6efee` with 12px corners, hairlines `#dccac7`, field borders `#a07e76`.
5. **Brand colour scope.** `#c1440e` is for primary rust for the action and stat numbers; secondary wine for the second series and highlights; success `#3a733b`, warning `#8a4f00` and error `#a81b28` mean state only, always with words or an icon; as text use their text colours (`#376d38`, `#8a4f00`, `#a81b28`), which read 4.5:1 on the page, the cards and their own tints.
6. **States.** Hover `#9a3409`, pressed `#882e08`, focus a 2px `#c1440e` ring, disabled at 45%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the Mars style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in Mars.”
- “Write a launch email in Mars's voice with one call to action.”

## Choosing a template
Mars ships ready-made templates. When someone asks for a deck, a document, a poster, a banner, a page or a screen, pick one here before you start building.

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
These apply at every level: tokens, components, patterns and templates. Celestial AI follows the same list when it drafts for Mars.

1. **Resolve the brand and the core first.** This is Mars, on Celestial core v2.2. Read `tokens.json` and this file before you build, and don't mix in another brand's values.
2. **Reuse before you add.** Core components (66, in `references/components.md`) come first. This skill's own components: none yet. Patterns: `pattern:field-note-step`, `pattern:proof-band`, `pattern:stat-callout`, `pattern:dark-media-panel`. Templates: none yet, plus the starter screens and documents. Place a component with `<div data-component="<file stem>">` instead of copying its markup; `references/registry.json` says what uses what.
3. **Semantic tokens only.** Inside a component use its component tokens (`button.primary.background.default`); elsewhere semantic roles (`color.text.primary`). Never type a colour, size or font, and never use a palette-only step (listed under *Colour tokens*) for an interface role.
4. **Respect locked values and overrides.** 14 values are locked by core (spacing grid, motion, accessibility, the size ladders). This skill declares no overrides. Don't change them; if one seems wrong, say so.
5. **Compose from components and patterns.** A pattern is made of components and lists every one it uses (content components such as `core:heading`, `core:text` and `core:image` included). A template is made of components and patterns: mark each section that is a pattern with `data-pattern="<pattern id>"` (this skill's patterns above, or the core ones in `references/patterns.md`, such as `pattern:core-hero`), place a component with `data-component`, and mark any other heading, text, image or logo with `data-content="core:<component>"`. Leave no loose piece: the validator refuses a pattern with no components and a template piece that is neither.
6. **Flag what is missing.** If you need a token, component, pattern or template Mars doesn't have, say so and propose it as an extension (a new component with its atomic level and dependencies, a named colour with its job, or an override with a reason). Don't invent it inline.

## Brand assets
### Logo (SVG)
Use this mark as-is: don't redraw, recolour (except to one solid colour on dark backgrounds), stretch or add effects. File: `assets/logo.svg`.

```svg
<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><circle cx="12" cy="12" r="12" fill="#c1440e"/></svg>
```

### Fonts
| Family | Used for | Weights | Source and licence |
|---|---|---|---|
| IBM Plex Serif | Display | 300, 400 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/IBM+Plex+Serif |
| Inter | Body | 400, 500, 600, 700 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Inter |
| Geist Mono | Mono | 400 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Geist+Mono |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make Mars work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.

## Reference files
This file holds what every Mars task needs. The detail is in files beside it — open one when a task calls for it:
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

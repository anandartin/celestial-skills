---
name: material-based-design
description: "Use when designing or building product UI in the style of Material Design 3 — baseline purple primary, tonal surfaces, Roboto type scale, pill buttons, 56px text fields, 12px cards and state layers. Adapted from the open-source Material Web token set. Use it for every kind of output, not only web UI: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  core: "2.2"
  dials: "density: Comfortable; shape: Round; depth: Layered; contrast: Standard"
  accent-scope: "primary actions, selection, links and the active indicator"
  icons: "lucide"
  overrides: "control-height-field = 56px — Matches the reference: Material text fields are 56px (16px top + 24px line + 16px bottom); radius-field = 4px — Matches the reference: text fields use the extra-small corner while buttons are full pills; focus-ring-width = 3px, 2px outside — Matches the reference: the Material focus ring is 3px in the secondary colour, offset 2px; state-layers = hover 8%, focus 12%, pressed 12%, dragged 16% — Matches the reference: interaction is shown with on-colour state layers, not darker fills; radius-overlay = 28px — Matches the reference: dialogs and sheets use the extra-large 28px corner; type-label-sm = 11px — Material’s label small style is 11px (weight 500, +0.045em) for badges and dense labels only; body text, field labels and controls stay at 12px and above"
---

# Material-based design skill

This skill describes an interface language adapted from Material Design 3 and its open-source Material Web tokens. It uses the baseline colour scheme: a calm purple primary, a muted secondary, a dusty-rose tertiary and a family of soft tonal surfaces instead of hard greys. Shapes are friendly and consistent, type follows a fifteen-step Roboto scale, and every interactive element reacts with a translucent state layer rather than a darker fill. Use it for Android-style apps, web apps and dashboards that should feel familiar, accessible and adaptable.

> **Source and licence.** Values come from the Material Design 3 baseline tokens published in Material Web 2.5.0 (tokens v0_192, Apache License 2.0), cross-referenced with m3.material.io. Material Design and Google are trademarks of Google LLC; this skill is not made or endorsed by Google and carries no Google logo.

## Where these values come from
- **From the references:** exact colours, fonts, corner radii, sizes and the main button are taken from the website https://m3.material.io/ (Material Design 3 (Material Web tokens), Apache License 2.0).
- **Interpreted:** colour roles, voice, personality, imagery, patterns and the do / don't rules are a reading of those sources, not measurements.
- **Celestial core v2.2:** spacing, grid, motion and the accessibility minimums.
- **Off the core ladders:** 6 values (listed under `overrides` in the frontmatter, each with its reason).

## Brand Personality

| Trait | Expression |
| --- | --- |
| Adaptive | Colour comes in tonal roles (primary, container, on-container), so any brand colour can be swapped in |
| Friendly | Pill buttons, 12px cards and soft tonal surfaces |
| Clear | One fifteen-step type scale; every role has a purpose |
| Responsive | State layers and emphasised motion show every touch and focus |
| Accessible | Paired colour roles keep text at 4.5:1; a 3px focus ring and 48px touch targets |

**Tone of voice:** Helpful and direct. Short sentence-case labels ("Add to cart", "Save changes"), verbs on buttons, and supporting text that explains in one sentence. No exclamation marks or jargon.

**Logo:** none. This skill uses a placeholder mark. Replace it with your own product's logo; never use Google or Material logos.

## Brand colours
Two brand colours balance every Material-based output. **Primary** `#6750a4` — the primary action, outline buttons (border `#79747e`, label `#6750a4`), the logo and the key figure. **Secondary** `#625b71` — accent buttons (`#625b71` fill, `#ffffff` label), secondary badges, the second data series and secondary highlights, about one part to four of the primary; use `#625b71` where it is text. Never give the two equal weight side by side.

**Button states** — every type has the same six states, each from its own colour: primary `#6750a4` → hover `#59458d` → active `#4e3d7c`; secondary `#e8def8` → `#c8bfd5` → `#b0a9bc`; accent `#625b71` → `#544e61` → `#4a4556`; outline fill → `#f1eaf2` → `#e6dfe8`; ghost → `#f1eaf2` → `#e8e1e9`. Focus-visible is a 2px `#625b71` ring offset 2px on every type; disabled is 45% opacity with `aria-disabled`; loading keeps the label with `aria-busy`. Labels stay at 4.5:1 in every state.

## Color Tokens

```css
:root {
  --md-primary: #6750a4;               --md-on-primary: #ffffff;
  --md-primary-container: #eaddff;     --md-on-primary-container: #21005d;
  --md-secondary: #625b71;             --md-on-secondary: #ffffff;
  --md-secondary-container: #e8def8;   --md-on-secondary-container: #1d192b;
  --md-tertiary: #7d5260;              --md-tertiary-container: #ffd8e4;  --md-on-tertiary-container: #31111d;
  --md-error: #b3261e;                 --md-error-container: #f9dedc;     --md-on-error-container: #410e0b;
  --md-surface: #fef7ff;               /* page background */
  --md-surface-container-low: #f7f2fa; /* cards, menus */
  --md-surface-container: #f3edf7;     /* navigation bars, sheets */
  --md-surface-container-high: #ece6f0;
  --md-surface-container-highest: #e6e0e9; /* filled text fields, filled cards */
  --md-on-surface: #1d1b20;            /* ink */
  --md-on-surface-variant: #49454f;    /* supporting text, icons */
  --md-outline: #79747e;               /* field and outlined-button borders */
  --md-outline-variant: #cac4d0;       /* dividers, outlined cards */
  --md-inverse-surface: #322f35;       --md-inverse-on-surface: #f5eff7;  --md-inverse-primary: #d0bcff;
}
```

Always pair a colour with its on-colour: text on primary is #ffffff, text on a container uses its on-container role. Success and warning are not Material colour roles; when a product needs them, add them as custom colours with the same container pattern and check them at 4.5:1.

## Typography

| Role | Size / line | Weight | Tracking |
| --- | --- | --- | --- |
| Display large | 57 / 64 | 400 | -0.25px |
| Display medium | 45 / 52 | 400 | 0 |
| Display small | 36 / 44 | 400 | 0 |
| Headline large | 32 / 40 | 400 | 0 |
| Headline medium | 28 / 36 | 400 | 0 |
| Headline small | 24 / 32 | 400 | 0 |
| Title large | 22 / 28 | 400 | 0 |
| Title medium | 16 / 24 | 500 | 0.15px |
| Title small | 14 / 20 | 500 | 0.1px |
| Body large | 16 / 24 | 400 | 0.5px |
| Body medium | 14 / 20 | 400 | 0.25px |
| Body small | 12 / 16 | 400 | 0.4px |
| Label large | 14 / 20 | 500 | 0.1px |
| Label medium | 12 / 16 | 500 | 0.5px |
| Label small | 11 / 16 | 500 | 0.5px |

Family: **Roboto** (Google Fonts, Apache 2.0) for every role; **Roboto Mono** for code. Headlines stay at 400 — hierarchy comes from size, not weight. Labels on buttons, chips and tabs use Label large.

## Brand assets
### Logo
**Placeholder.** No logo was supplied, so this skill uses an initial tile on the accent and the brand name in the display face. Don’t invent a symbol; replace the placeholder with the brand’s logo files (including its dark-background version) when you have them. The placeholder is `assets/logo-placeholder.svg`.

### Fonts
| Family | Used for | Weights | Source and licence |
|---|---|---|---|
| Roboto | Display, Body | 400, 500, 600, 700 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Roboto |
| Roboto Mono | Mono | 400 | Google Fonts, free under the open licence shown at https://fonts.google.com/specimen/Roboto+Mono |

Load every family at once with `assets/fonts/fonts.css`. In decks and documents, install the same families (or embed them) before you start; if a family is missing, use the closest system face and say so.

### Using these assets
The logo, its dark version and any supplied font files belong to their owners. Use them only to make Material-based work, as they are, and keep the font licences. The asset files sit beside this file in `assets/` (in the download and the public repository); a linked copy lists each one's web address under *Files with this skill*.

## Icons

24px icons with a 2px-equivalent stroke, in the content colour of their container (on-surface-variant on surfaces, on-primary on primary). Material Symbols (Apache 2.0) match best; Lucide is the Celestial default.

## Shape and density

- **Corners:** none 0, extra-small 4 (fields, tooltips), small 8 (chips, snackbars), medium 12 (cards), large 16 (FAB, navigation drawer), extra-large 28 (dialogs, sheets), full (buttons, badges, search).
- **Elevation:** tonal first — higher surfaces use a stronger surface container; shadows are soft and reserved for menus, FABs and dialogs.
- **State layers:** hover 8%, focus 12%, pressed 12%, dragged 16% of the content colour laid over the container. Disabled: content at 38%, container at 12%.
- **Density:** comfortable — 40px buttons, 56px fields, 48px minimum touch target, 16px gutters on mobile and 24px on larger screens.
- **Motion:** standard easing cubic-bezier(0.2, 0, 0, 1); emphasised decelerate cubic-bezier(0.05, 0.7, 0.1, 1) for things entering. Short 100–200ms for state changes, medium 250–400ms for layout.

## Components

### Button

- **Filled (primary):** #6750a4 fill, #ffffff Label large text (14px/500, 0.1px), height 40px, full pill corners, 24px side padding (16px with a leading 18px icon). No shadow; hover adds an 8% white state layer, press 12%.
- **Filled tonal (secondary):** #e8def8 fill with #1d192b text — the second-most important action.
- **Outlined:** 1px #79747e outline, #6750a4 text, transparent fill.
- **Text:** no container, #6750a4 text, 12px side padding — for the least important actions.
- **Elevated:** #f7f2fa fill with a soft level-1 shadow — only where the button must stand off a busy background.
- **Focus:** a 3px #625b71 ring, 2px outside the pill.
- **Disabled:** label at 38% and container at 12% of on-surface.

### Input

Text fields are 56px tall with body-large text (16/24). **Outlined:** 1px #79747e outline, 4px corners, the label sits inside and floats into the outline when focused or filled; on focus the outline becomes 2px #6750a4. **Filled:** #e6e0e9 container, 4px top corners, a 1px #49454f bottom indicator that becomes 2px #6750a4 on focus. Supporting text 12/16 in #49454f below; errors turn the outline, label and supporting text #b3261e.

### Card

Three types with 12px corners and 16px padding: **elevated** (#f7f2fa with a soft level-1 shadow), **filled** (#e6e0e9, no shadow), **outlined** (#fef7ff with a 1px #cac4d0 outline). The whole card can be one tap target with a state layer.

### Chip

32px tall, 8px corners, Label large text, 1px #79747e outline (assist and filter) or a #e8def8 fill when selected, with a leading check icon for selected filter chips.

### Navigation

Navigation bar (mobile, 80px, #f3edf7) and navigation rail (tablet, 80px wide) hold 3–5 destinations; the active one sits in a #e8def8 pill indicator. Top app bars are 64px with a title-large heading.

### Feedback

Snackbars: #322f35 with #f5eff7 text and an #d0bcff action, 8px corners. Dialogs: #ece6f0 surface, 28px corners, headline-small title, text buttons right-aligned. Progress indicators use #6750a4 on a #e8def8 track.

### Floating action buttons

The FAB holds the screen's main action. Sizes: small 40px with 12px corners, FAB 56px with 16px corners, large 96px with 28px corners (36px icon), and extended 56px tall with a 24px icon and a Label-large label. Fill #eaddff (primary container), icon and label #21005d, level-3 shadow. One FAB per screen, bottom right, 16px from the edges; it can sit in the navigation rail or the bottom app bar instead.

### Icon buttons

40px circles with 24px icons and a 40px state layer: **standard** (#49454f icon, #6750a4 when selected), **filled** (#6750a4 container, white icon), **filled tonal** (#e8def8, #1d192b icon) and **outlined** (1px #79747e; selected fills #322f35 with a #f5eff7 icon). Keep a 48px touch target around each.

### Segmented buttons

2–5 segments, 40px tall, 1px #79747e outline with full-pill ends and 1px dividers. Labels are Label large in #1d1b20; a selected segment fills with #e8def8, its label turns #1d192b and a check icon appears. Use for switching views or filtering a set, not for actions.

### Chips

32px tall, 8px corners, Label large text. **Assist:** outline with a leading #6750a4 icon, starts an action. **Filter:** outlined when off; selected fills #e8def8 with a check. **Input:** a person or entry with an avatar and a remove icon. **Suggestion:** an outlined text suggestion. Outlines are 1px #79747e; unselected labels #49454f.

### Switch

Track 52 × 32px with full-round ends. **On:** #6750a4 track, 24px white handle with a 16px #21005d check. **Off:** #e6e0e9 track, 2px #79747e outline, 16px #79747e handle (it grows to 28px while pressed). The whole row is the tap target; the label sits to the left.

### Slider

Active track 4px #6750a4, inactive track 4px #e6e0e9, both full-round. Handle 20px #6750a4 with a level-1 shadow; while dragging, a 28px value label in #6750a4 appears above it. Discrete sliders show tick marks on the track.

### Lists

Rows are 56px (one line), 72px (two lines) and 88px (three lines) with 16px start and 24px end padding. Leading: a 40px avatar, 24px icon or 56px image. Label body large 16/24 in #1d1b20; supporting text body medium 14/20 in #49454f; trailing meta label small 11/16. Dividers are 1px #cac4d0, inset to the text.

### Top app bars

Small (64px, title large 22/28), center-aligned small, medium (112px, headline small 24/32 on its own row) and large (152px, headline medium 28/36). Surface #fef7ff; on scroll they change to surface container #f3edf7. Leading navigation icon #1d1b20, up to three trailing icons #49454f.

### Bottom app bar

80px, #f3edf7 with a level-2 shadow: up to four action icons on the left and the FAB on the right. Use on compact screens instead of a FAB on its own when several actions matter.

### Navigation bar

80px #f3edf7 bar on compact windows with 3–5 destinations: 24px icons above Label medium 12/16 labels. The active destination sits in a 64 × 32px #e8def8 pill, with its label bold. Badges: a 6px #b3261e dot, or a 16px pill with an 11/16 white count.

### Navigation rail

80px wide on medium windows: a menu icon, an optional FAB, then 3–7 destinations with a 56 × 32px #e8def8 indicator on the active one (56 × 56 when labels are hidden). Surface #fef7ff.

### Navigation drawer

360px wide on expanded windows, 16px end corners (modal) or none (standard). 14/20 section headlines in #49454f; 56px destinations with Label large labels, a full-pill #e8def8 indicator on the active one, and trailing counts.

### Search bar

56px full pill on #ece6f0 with a level-3 shadow: a leading menu or search icon, body large placeholder in #49454f, and an optional 30px avatar or trailing icon. Tapping it opens the search view with results.

### Tabs

**Primary tabs** (48px, or 64px with icons) sit under the top app bar: Label large labels, a 3px #6750a4 indicator with rounded top as wide as the label. **Secondary tabs** sit inside content: a 2px full-width indicator. Active labels #6750a4 (primary) or #1d1b20 (secondary); inactive #49454f.

### Sheets

**Bottom sheets:** 28px top corners, surface container low, a 32 × 4px drag handle; modal ones dim the page with a scrim. **Side sheets:** 256px wide; modal side sheets have 16px start corners and a 22/28 headline.

### Snackbar and tooltips

**Snackbar:** #322f35, 4px corners, body medium #f5eff7 text, one #d0bcff text action, level-3 shadow, at the bottom for 4–10 seconds. **Plain tooltip:** #322f35, 4px corners, 12/16 #f5eff7 text. **Rich tooltip:** #f3edf7, 12px corners, level-2 shadow, a Title small subhead, body medium text and an optional text button.

### Date and time pickers

**Date picker (modal):** #ece6f0, 28px corners, 360px wide; a header with a 32/40 headline date; 40px day cells, the selected day a #6750a4 circle with white text, today outlined in #6750a4. **Docked** pickers drop down under a date field. **Time picker:** a 256px clock dial or two 96px input fields (hour selected in #e8def8 with a 2px #6750a4 outline) and an AM/PM selector with 8px corners.

### Carousel

Items with 28px corners and 8px gaps. **Multi-browse:** large, medium and small items so the next one always peeks in. **Uncontained:** items of one size that scroll past the edge. **Hero:** one large item with a small preview. Use for media, not for text-heavy content.

### Badges and progress

Badges: a 6px #b3261e dot for "new", or a 16px #b3261e pill with an 11/16 white count, placed on the top end of an icon. Progress: a 4px linear track (#6750a4 on #e6e0e9, round ends) or a 48px circular indicator with a 4px stroke.

### Newer components (not yet in the published tokens)

Material 3 also lists **button groups** (buttons that react to each other), the **FAB menu** (a FAB that opens related actions), **split buttons** (an action plus a menu of options), the **loading indicator** (a shape-shifting indicator for short waits) and **toolbars** (frequently used actions for the current page). Material Web 2.5.0 publishes no tokens for these, so this skill gives no measurements; follow m3.material.io for their exact specs and build them from the same colour roles, shapes and state layers above.

## Layout

Window size classes: compact (under 600px: one pane, navigation bar, 16px margins), medium (600–839px: navigation rail, 24px margins), expanded (840px and wider: rail or drawer, up to two panes, 24px margins). Content sits on a 4px grid with 8px steps; lists use 56–72px rows.

## Signature patterns

1. **Top app bar + navigation bar:** a 64px app bar with title and actions, content in cards or a list, and a bottom navigation bar with a pill indicator on the active destination.
2. **FAB for the primary action:** a 56px #eaddff square-ish button (16px corners) bottom right, with an icon and optional label (extended FAB).
3. **List–detail:** on expanded windows, a list pane and a detail pane side by side; on compact, the detail opens full screen with a back arrow.
4. **Dialog for decisions:** a 28px-corner dialog with a headline, one paragraph and two text buttons (dismiss, confirm).
5. **Snackbar for confirmations:** a short message at the bottom with one action, dismissing itself after 4–10 seconds.

## Do / Don't

| Do | Don't |
| --- | --- |
| Pair every colour with its on-colour | Put primary text on a primary container |
| Use one filled button per view for the main action | Stack several filled buttons side by side |
| Show interaction with state layers | Darken or recolour the whole container on hover |
| Keep headlines at weight 400 | Bold headlines to create hierarchy |
| Use the tonal surface ladder for depth | Add heavy shadows to cards |
| Keep a 48px touch target | Shrink icon buttons below 48px of tap area |

## Quick-start CSS

```css
body { background: #fef7ff; color: #1d1b20; font: 400 16px/24px Roboto, system-ui, sans-serif; letter-spacing: 0.5px; }
h1 { font: 400 32px/40px Roboto, sans-serif; letter-spacing: 0; }
.btn { height: 40px; padding: 0 24px; border-radius: 9999px; border: 0; background: #6750a4; color: #fff; font: 500 14px/20px Roboto, sans-serif; letter-spacing: 0.1px; position: relative; overflow: hidden; }
.btn::after { content: ""; position: absolute; inset: 0; background: currentColor; opacity: 0; transition: opacity 150ms cubic-bezier(0.2, 0, 0, 1); }
.btn:hover::after { opacity: 0.08; } .btn:active::after { opacity: 0.12; }
.btn:focus-visible { outline: 3px solid #625b71; outline-offset: 2px; }
.btn--tonal { background: #e8def8; color: #1d192b; }
.btn--outlined { background: transparent; color: #6750a4; box-shadow: inset 0 0 0 1px #79747e; }
.field { height: 56px; padding: 16px; border: 1px solid #79747e; border-radius: 4px; background: transparent; font: 400 16px/24px Roboto, sans-serif; }
.field:focus { outline: none; border-color: #6750a4; box-shadow: inset 0 0 0 1px #6750a4; }  /* 2px total, no layout shift */
.card { background: #f7f2fa; border-radius: 12px; padding: 16px; box-shadow: 0 1px 2px rgba(0,0,0,.3), 0 1px 3px 1px rgba(0,0,0,.15); }
```

## Dark mode
Material-based's dark palette comes from its references. The roles are the same in both modes; only these values change (`modes.dark` in `tokens.json`, the whole file as `assets/tokens.dark.json`, and the `.dark` block in the Tailwind theme). Type, spacing, radius and motion are shared.

| Role | Light | Dark |
|---|---|---|
| Page | `#fef7ff` | `#141218` |
| Card surface | `#f7f2fa` | `#1d1b20` |
| Section band | `#f3edf7` | `#211f26` |
| Ink | `#1d1b20` | `#e6e0e9` |
| Body text | `#5c595e` | `#aba6ae` |
| Muted text | `#49454f` | `#cac4d0` |
| Border | `#cac4d0` | `#49454f` |
| Field border | `#79747e` | `#938f99` |
| Brand | `#6750a4` | `#d0bcff` |
| Primary button | `#6750a4` | `#d0bcff` |
| Button label | `#ffffff` | `#111111` |
| Secondary | `#625b71` | `#ccc2dc` |
| Focus | `#625b71` | `#ccc2dc` |
| Success (fills and icons) | `#1f8a4c` | `#5fcf8a` |
| Success text | `#196e3d` | `#5fcf8a` |
| Warning (fills and icons) | `#b86e00` | `#f0b35a` |
| Warning text | `#8a5300` | `#f0b35a` |
| Error (fills and icons) | `#b3261e` | `#f2b8b5` |
| Error text | `#b3261e` | `#f2b8b5` |

Rules: follow the user's system setting unless they choose a mode, and remember the choice; on dark, lift with a lighter surface step, not a darker shadow; the same contrast minimums apply (text 4.5:1, UI parts and focus 3:1); use the dark-background logo, and never invert a photo or a full-colour logo.

## Imagery
No imagery rules came with the references, so these Celestial defaults apply until the brand's own are added:
- **Photography:** real people and products in natural light, one clear subject, no stock clichés; crop to the card corner (12px).
- **Illustration:** flat shapes in the palette — the primary `#6750a4`, the secondary `#625b71` and the neutrals — with no gradients unless the brand uses them.
- **Icons:** Lucide icons at 16–24px in `currentColor`, never as the only label for an action.
- **Text on images:** only over a scrim or a calm area, and still at 4.5:1.

### Photos
Chosen from the photo library to fit the brand (search: “people using smartphones everyday”). Show each from its link and keep its credit beside it; never copy the file into the product.

- **Hero** — group of people standing on brown floor. Photo by [Creative Christians](https://unsplash.com/@creativechristians?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1598826867442-9ef9e2527b1e?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8NHx8cGVvcGxlJTIwdXNpbmclMjBzbWFydHBob25lcyUyMGV2ZXJ5ZGF5fGVufDF8MHx8fDE3OTY2OTc5NzV8MA&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **Feature** — man in black crew-neck top using smartphone. Photo by [Jonas Leupe](https://unsplash.com/@jonasleupe?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1572016047668-5b5e909e1605?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8M3x8cGVvcGxlJTIwdXNpbmclMjBzbWFydHBob25lcyUyMGV2ZXJ5ZGF5fGVufDF8MHx8fDE3OTY2OTc5NzV8MA&ixlib=rb-4.1.0&w=1600&auto=format&q=80
- **People** — woman using smartphone. Photo by [Artem Beliaikin](https://unsplash.com/@belart84?utm_source=celestial&utm_medium=referral) on [Unsplash](https://unsplash.com/?utm_source=celestial&utm_medium=referral). Image: https://images.unsplash.com/photo-1565035812153-a190783dbc09?ixid=M3wxMTU2NTc3fDB8MXxzZWFyY2h8MTJ8fHBlb3BsZSUyMHVzaW5nJTIwc21hcnRwaG9uZXMlMjBldmVyeWRheXxlbnwxfDB8fHwxNzk2Njk3OTc1fDA&ixlib=rb-4.1.0&w=1600&auto=format&q=80

### Illustration files
Original illustrations drawn from this skill's tokens in its isometric line drawing style — the accent only where it marks the one thing that matters, corners from the shape dial. Use them as they are or as the model for new ones.

- **Hero** — [`assets/illustrations/hero.svg`](assets/illustrations/hero.svg) · dark: [`assets/illustrations/hero-dark.svg`](assets/illustrations/hero-dark.svg)
- **Feature** — [`assets/illustrations/feature.svg`](assets/illustrations/feature.svg) · dark: [`assets/illustrations/feature-dark.svg`](assets/illustrations/feature-dark.svg)
- **Spot** — [`assets/illustrations/spot.svg`](assets/illustrations/spot.svg) · dark: [`assets/illustrations/spot-dark.svg`](assets/illustrations/spot-dark.svg)

## Agent prompt guide
How an AI agent should build anything with Material-based:
1. **Start from the tokens.** Use `tokens.json`, the Tailwind theme or the Quick-start CSS; never type a colour, font or radius that isn't in them. Inside a component use its component tokens (`button.primary.background.default`, `input.border.focus`); elsewhere use semantic roles (`color.text.primary`, `color.background.canvas`); never a palette step such as `color.brand.600`.
2. **Actions.** One primary action per view: `#6750a4` with a `#ffffff` label, full-pill corners, 40px tall, 24px side padding, 14px at weight 500. Next most important: the secondary button (`#e8def8` fill, `#1d192b` label). Everything else: outline or ghost.
3. **Type.** Headings in Roboto at weight 400; body in Roboto at 16px; labels in Sentence case.
4. **Surfaces.** Page `#fef7ff`, cards `#f7f2fa` with 12px corners, hairlines `#cac4d0`, field borders `#79747e`.
5. **Brand colour scope.** `#6750a4` is for primary actions, selection, links and the active indicator; success `#1f8a4c`, warning `#b86e00` and error `#b3261e` mean state only, always with words or an icon; as text use their text colours (`#196e3d`, `#8a5300`, `#b3261e`), which read 4.5:1 on the page, the cards and their own tints.
6. **States.** Hover `#59458d`, pressed `#4e3d7c`, focus a 2px `#625b71` ring, disabled at 45%.
7. **Check before you finish.** Text at 4.5:1, every control reachable and labelled, targets at least 24px (44px on touch), nothing shown by colour alone, and empty, loading and error states drawn.

**Example prompts**
- “Build the account settings page in the Material-based style: a page header, two cards of form fields and one primary Save button.”
- “Make a 16:9 title slide and a two-column content slide in Material-based.”
- “Write a launch email in Material-based's voice with one call to action.”

## Choosing a template
Material-based ships ready-made templates. When someone asks for a deck, a document, a poster, a banner, a page or a screen, pick one here before you start building.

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
These apply at every level: tokens, components, patterns and templates. Celestial AI follows the same list when it drafts for Material-based.

1. **Resolve the brand and the core first.** This is Material-based, on Celestial core v2.2. Read `tokens.json` and this file before you build, and don't mix in another brand's values.
2. **Reuse before you add.** Core components (66, in `references/components.md`) come first. This skill's own components: `component:fab`, `component:icon-buttons`, `component:segmented-buttons`, `component:chips`, `component:switch`, `component:slider`, `component:lists`, `component:top-app-bars`, `component:navigation-bar`, `component:navigation-rail`, `component:navigation-drawer`, `component:search-bar`, `component:tabs-m3`, `component:dialog-m3`, `component:sheets`, `component:snackbar-tooltips`, `component:pickers`, `component:carousel`, `component:badges-progress`, `component:bottom-app-bar`. Patterns: `pattern:top-app-bar-and-navigation-bar`, `pattern:fab-for-the-primary-action`, `pattern:list-detail`, `pattern:dialog-and-snackbar`. Templates: none yet, plus the starter screens and documents. Place a component with `<div data-component="<file stem>">` instead of copying its markup; `references/registry.json` says what uses what.
3. **Semantic tokens only.** Inside a component use its component tokens (`button.primary.background.default`); elsewhere semantic roles (`color.text.primary`). Never type a colour, size or font, and never use a palette-only step (listed under *Colour tokens*) for an interface role.
4. **Respect locked values and overrides.** 14 values are locked by core (spacing grid, motion, accessibility, the size ladders). Documented overrides: `control-height-field` = 56px (Matches the reference: Material text fields are 56px (16px top + 24px line + 16px bottom)); `radius-field` = 4px (Matches the reference: text fields use the extra-small corner while buttons are full pills); `focus-ring-width` = 3px, 2px outside (Matches the reference: the Material focus ring is 3px in the secondary colour, offset 2px); `state-layers` = hover 8%, focus 12%, pressed 12%, dragged 16% (Matches the reference: interaction is shown with on-colour state layers, not darker fills); `radius-overlay` = 28px (Matches the reference: dialogs and sheets use the extra-large 28px corner); `type-label-sm` = 11px (Material’s label small style is 11px (weight 500, +0.045em) for badges and dense labels only; body text, field labels and controls stay at 12px and above). Don't change them; if one seems wrong, say so.
5. **Compose from components and patterns.** A pattern is made of components and lists every one it uses (content components such as `core:heading`, `core:text` and `core:image` included). A template is made of components and patterns: mark each section that is a pattern with `data-pattern="<pattern id>"` (this skill's patterns above, or the core ones in `references/patterns.md`, such as `pattern:core-hero`), place a component with `data-component`, and mark any other heading, text, image or logo with `data-content="core:<component>"`. Leave no loose piece: the validator refuses a pattern with no components and a template piece that is neither.
6. **Flag what is missing.** If you need a token, component, pattern or template Material-based doesn't have, say so and propose it as an extension (a new component with its atomic level and dependencies, a named colour with its job, or an override with a reason). Don't invent it inline.

## Reference files
This file holds what every Material-based task needs. The detail is in files beside it — open one when a task calls for it:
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

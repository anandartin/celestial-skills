# Mars — Accessibility

Part of the Mars design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for checking or writing for accessibility: the WCAG 2.2 AA requirements this skill must meet. Every value here comes from the same tokens as `tokens.json`.

## Accessibility (core v1.0, WCAG 2.2 AA)
Every Mars screen, document and graphic must meet Celestial's accessibility core; this file is checked against it, your product still needs testing. Automated result for this palette: **Palette passes automated WCAG 2.2 AA checks**. Automated checks cover only part of WCAG 2.2 AA; keyboard, screen-reader and 200% zoom checks still need a person.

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

### How to use Mars's colours accessibly
- Body and small text: only colours marked Pass at 4.5:1 below. A colour that passes only at 3:1 is for large text (24px, or 18.7px bold), icons and graphics.
- Field borders and focus rings need 3:1 against the page; hairline dividers are decorative and exempt.
- Status colours always come with a word or an icon, never colour alone (A11Y-C2).
- Disabled controls are exempt from contrast but must still say they are unavailable (`aria-disabled`).

### Checks
| Check | Colours | Ratio | Needs | Result |
|---|---|---|---|---|
| ink / headings | `#241721` on `#fbf7f6` | 16.18:1 | 4.5:1 | Pass |
| ink / headings | `#241721` on `#f6efee` | 15.17:1 | 4.5:1 | Pass |
| ink / headings | `#241721` on `#f0e7e7` | 14.18:1 | 4.5:1 | Pass |
| tertiary text | `#735650` on `#fbf7f6` | 6.21:1 | 4.5:1 | Pass |
| tertiary text | `#735650` on `#f6efee` | 5.83:1 | 4.5:1 | Pass |
| tertiary text | `#735650` on `#f0e7e7` | 5.44:1 | 4.5:1 | Pass |
| focus ring | `#c1440e` on `#fbf7f6` | 4.81:1 | 3:1 | Pass |
| focus ring | `#c1440e` on `#f6efee` | 4.51:1 | 3:1 | Pass |
| focus ring | `#c1440e` on `#f0e7e7` | 4.22:1 | 3:1 | Pass |
| input border · field border | `#a07e76` on `#fbf7f6` | 3.44:1 | 3:1 | Pass |
| body text | `#451804` on `#fbf7f6` | 14.25:1 | 4.5:1 | Pass |
| body text | `#451804` on `#f6efee` | 13.35:1 | 4.5:1 | Pass |
| body text | `#451804` on `#f0e7e7` | 12.48:1 | 4.5:1 | Pass |
| error · as an icon | `#a81b28` on `#fbf7f6` | 6.92:1 | 3:1 | Pass |
| error · as text | `#a81b28` on `#fbf7f6` | 6.92:1 | 4.5:1 | Pass |
| warning · as an icon | `#8a4f00` on `#fbf7f6` | 6.17:1 | 3:1 | Pass |
| warning · as text | `#8a4f00` on `#fbf7f6` | 6.17:1 | 4.5:1 | Pass |
| success · as an icon | `#3a733b` on `#fbf7f6` | 5.34:1 | 3:1 | Pass |
| success · as text | `#3a733b` on `#fbf7f6` | 5.34:1 | 4.5:1 | Pass |
| mars-ink-50 · neutral borders and dividers · graphic | `#8d6e67` on `#fbf7f6` | 4.33:1 | 3:1 | Pass |
| mars-ink-10 · ink tint · ink label on it | `#241721` on `#e6d6d4` | 12.25:1 | 4.5:1 | Pass |
| mars-ink-5 · ink tint · ink label on it | `#241721` on `#f0e4e3` | 13.87:1 | 4.5:1 | Pass |
| mars-canvas · darker warm panel · ink label on it | `#241721` on `#ebdcda` | 12.94:1 | 4.5:1 | Pass |
| mars-linen · warm neutral fill · ink label on it | `#241721` on `#e3d0cd` | 11.62:1 | 4.5:1 | Pass |
| mars-beige · warm neutral fill · ink label on it | `#241721` on `#d6c0bb` | 9.94:1 | 4.5:1 | Pass |
| Primary button label | `#ffffff` on `#c1440e` | 5.12:1 | 4.5:1 | Pass |
| Primary button label · hover | `#ffffff` on `#9a3409` | 7.32:1 | 4.5:1 | Pass |
| Focus ring | `#c1440e` on `#fbf7f6` | 4.81:1 | 3:1 | Pass |
| Name on the accent lockup (large text) | `#ffffff` on `#c1440e` | 5.12:1 | 3:1 | Pass |
| Muted text | `#735650` on `#fbf7f6` | 6.21:1 | 4.5:1 | Pass |
| Control height | 40px | — | ≥ 24px (WCAG 2.5.8); hit area padded to 44px on touch (core) | Pass — Pad the hit area to 44 × 44px on touch screens. |

### Status by level
Five checks at every level, each reported as *Automated pass*, *Manual testing required*, *Failed*, *Not applicable*, *Not tested*. An automated pass covers only what the tokens and the markup show. None of these results says that this skill, or a product built with it, conforms to WCAG 2.2 AA: keyboard, screen-reader, zoom and touch checks need a person.

| Level | Item | Contrast | Focus visibility | Target size | Keyboard behaviour | Accessible names |
|---|---|---|---|---|---|---|
| token | Data colours (chart.1–6) (`token:color.chart`) | Failed | Not applicable | Not applicable | Not applicable | Not applicable |
| atom | Core components (50) (`core:*`) | Failed | Automated pass | Automated pass | Manual testing required | Manual testing required |
| pattern | Field-note step (`pattern:field-note-step`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Proof band (`pattern:proof-band`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Stat callout (`pattern:stat-callout`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Dark media panel (`pattern:dark-media-panel`) | Not tested | Not applicable | Not applicable | Not applicable | Not applicable |
| template | Starter screens and documents (`template:starters`) | Failed | Not tested | Not tested | Not tested | Not tested |

- **Data colours (chart.1–6) — Contrast:** Failed. 4 of 12 below their need: chart.3 (light, 2.30:1), chart.6 (light, 1.43:1), chart.3 (dark, 2.91:1), chart.6 (dark, 1.53:1); give those series a direct label or a pattern as well.
- **Core components (50) — Contrast:** Failed. 1 of 64 below their need: feedback.info.text (light, 4.25:1).
- **Dark media panel — Contrast:** Not tested. 6 fixed colours in the markup, not checked.
- **Starter screens and documents — Contrast:** Failed. Drawn from the checked colour roles.
- **Starter screens and documents — Focus visibility:** Not tested. Generated pages are not checked as pages yet.
- **Starter screens and documents — Target size:** Not tested. Generated pages are not checked as pages yet.
- **Starter screens and documents — Keyboard behaviour:** Not tested. Generated pages are not checked as pages yet.
- **Starter screens and documents — Accessible names:** Not tested. Generated pages are not checked as pages yet.

### Colour roles by use
Each interface role is checked for its use against the surfaces it sits on, in light and dark: 65 of 70 uses pass; the rest are below (the hardest pair shown). The Foundations tab lists every use.

| Mode | Role | Points at | Use | Against | Ratio | Needs | Status |
|---|---|---|---|---|---|---|---|
| light | `color.feedback.info.text` | `color.info.600` | text | `color.feedback.info.subtle` | 4.25:1 | 4.5:1 | Failed |
| light | `color.chart.3` | `color.brand.350` | graphic | `color.background.canvas` | 2.30:1 | 3:1 | Failed |
| light | `color.chart.6` | `color.brand.250` | graphic | `color.background.canvas` | 1.43:1 | 3:1 | Failed |
| dark | `color.chart.3` | `color.brand.650` | graphic | `color.background.canvas` | 2.91:1 | 3:1 | Failed |
| dark | `color.chart.6` | `color.brand.850` | graphic | `color.background.canvas` | 1.53:1 | 3:1 | Failed |

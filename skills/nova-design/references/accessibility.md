# Nova — Accessibility

Part of the Nova design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for checking or writing for accessibility: the WCAG 2.2 AA requirements this skill must meet. Every value here comes from the same tokens as `tokens.json`.

## Accessibility (core v1.0, WCAG 2.2 AA)
Every Nova screen, document and graphic must meet Celestial's accessibility core; this file is checked against it, your product still needs testing. Automated result for this palette: **Palette passes automated WCAG 2.2 AA checks**. Automated checks cover only part of WCAG 2.2 AA; keyboard, screen-reader and 200% zoom checks still need a person.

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

### How to use Nova's colours accessibly
- Body and small text: only colours marked Pass at 4.5:1 below. A colour that passes only at 3:1 is for large text (24px, or 18.7px bold), icons and graphics.
- Field borders and focus rings need 3:1 against the page; hairline dividers are decorative and exempt.
- Status colours always come with a word or an icon, never colour alone (A11Y-C2).
- Disabled controls are exempt from contrast but must still say they are unavailable (`aria-disabled`).

### Checks
| Check | Colours | Ratio | Needs | Result |
|---|---|---|---|---|
| ink text | `#0a0908` on `#fafcfe` | 19.35:1 | 4.5:1 | Pass |
| ink text | `#0a0908` on `#ffffff` | 19.90:1 | 4.5:1 | Pass |
| ink text | `#0a0908` on `#f5f5f5` | 18.25:1 | 4.5:1 | Pass |
| muted text | `#66666e` on `#fafcfe` | 5.53:1 | 4.5:1 | Pass |
| muted text | `#66666e` on `#ffffff` | 5.69:1 | 4.5:1 | Pass |
| muted text | `#66666e` on `#f5f5f5` | 5.22:1 | 4.5:1 | Pass |
| placeholder and helper | `#6b6b71` on `#fafcfe` | 5.15:1 | 4.5:1 | Pass |
| placeholder and helper | `#6b6b71` on `#ffffff` | 5.29:1 | 4.5:1 | Pass |
| placeholder and helper | `#6b6b71` on `#f5f5f5` | 4.86:1 | 4.5:1 | Pass |
| brand accent | `#3c4eee` on `#fafcfe` | 5.81:1 | 4.5:1 | Pass |
| brand accent | `#3c4eee` on `#ffffff` | 5.97:1 | 4.5:1 | Pass |
| brand accent | `#3c4eee` on `#f5f5f5` | 5.48:1 | 4.5:1 | Pass |
| secondary button label · on secondary brand colour | `#232c8c` on `#7ee3ff` | 7.91:1 | 4.5:1 | Pass |
| outline button label | `#232c8c` on `#fafcfe` | 11.28:1 | 4.5:1 | Pass |
| outline button label | `#232c8c` on `#ffffff` | 11.60:1 | 4.5:1 | Pass |
| outline button label | `#232c8c` on `#f5f5f5` | 10.64:1 | 4.5:1 | Pass |
| dark surface and input border · field border | `#181d21` on `#fafcfe` | 16.51:1 | 3:1 | Pass |
| success · as an icon | `#06824c` on `#fafcfe` | 4.74:1 | 3:1 | Pass |
| success · as text | `#06824c` on `#fafcfe` | 4.74:1 | 4.5:1 | Pass |
| warning amber · as an icon | `#a66100` on `#fafcfe` | 4.71:1 | 3:1 | Pass |
| warning amber · as text | `#a66100` on `#fafcfe` | 4.71:1 | 4.5:1 | Pass |
| error · as an icon | `#cc3c1d` on `#fafcfe` | 4.83:1 | 3:1 | Pass |
| error · as text | `#cc3c1d` on `#fafcfe` | 4.83:1 | 4.5:1 | Pass |
| body text | `#4a4a68` on `#fafcfe` | 8.27:1 | 4.5:1 | Pass |
| body text | `#4a4a68` on `#ffffff` | 8.50:1 | 4.5:1 | Pass |
| body text | `#4a4a68` on `#f5f5f5` | 7.80:1 | 4.5:1 | Pass |
| nova-extra-light-grey · Table and hover · ink label on it | `#0a0908` on `#f8f8f8` | 18.73:1 | 4.5:1 | Pass |
| nova-sky-blue-400 · Sky blue ramp · chart | `#3d9ac5` on `#fafcfe` | 3.08:1 | 3:1 | Pass |
| nova-light-green-400 · Green ramp · chart | `#42a260` on `#fafcfe` | 3.11:1 | 3:1 | Pass |
| nova-chip-cyan · Chip fills · ink label on it | `#0a0908` on `#c5eef9` | 16.08:1 | 4.5:1 | Pass |
| nova-chip-pink · Chip fills · ink label on it | `#0a0908` on `#fad8f3` | 15.33:1 | 4.5:1 | Pass |
| nova-chip-orange · Chip fills · ink label on it | `#0a0908` on `#f8e3ca` | 15.95:1 | 4.5:1 | Pass |
| nova-chip-teal · Chip fills · ink label on it | `#0a0908` on `#9ef0f0` | 15.33:1 | 4.5:1 | Pass |
| nova-chip-purple · Chip fills · ink label on it | `#0a0908` on `#e8daff` | 15.07:1 | 4.5:1 | Pass |
| nova-chip-cool · Chip fills · ink label on it | `#0a0908` on `#dde1e6` | 15.15:1 | 4.5:1 | Pass |
| nova-chip-blue · Chip fills · ink label on it | `#0a0908` on `#d9e8ff` | 16.05:1 | 4.5:1 | Pass |
| nova-light-green-highlight · Highlights · ink label on it | `#0a0908` on `#8fffb1` | 16.21:1 | 4.5:1 | Pass |
| Primary button label | `#ffffff` on `#3c4eee` | 5.97:1 | 4.5:1 | Pass |
| Primary button label · hover | `#ffffff` on `#303cbd` | 8.38:1 | 4.5:1 | Pass |
| Focus ring | `#3c4eee` on `#fafcfe` | 5.81:1 | 3:1 | Pass |
| Name on the accent lockup (large text) | `#ffffff` on `#3c4eee` | 5.97:1 | 3:1 | Pass |
| Muted text | `#66666e` on `#fafcfe` | 5.53:1 | 4.5:1 | Pass |
| Control height | 44px | — | ≥ 24px (WCAG 2.5.8); hit area padded to 44px on touch (core) | Pass — Pad the hit area to 44 × 44px on touch screens. |
| Smallest component text | 14px | — | ≥ 12px | Pass |

### Status by level
Five checks at every level, each reported as *Automated pass*, *Manual testing required*, *Failed*, *Not applicable*, *Not tested*. An automated pass covers only what the tokens and the markup show. None of these results says that this skill, or a product built with it, conforms to WCAG 2.2 AA: keyboard, screen-reader, zoom and touch checks need a person.

| Level | Item | Contrast | Focus visibility | Target size | Keyboard behaviour | Accessible names |
|---|---|---|---|---|---|---|
| token | Data colours (chart.1–6) (`token:color.chart`) | Failed | Not applicable | Not applicable | Not applicable | Not applicable |
| atom | Core components (50) (`core:*`) | Failed | Automated pass | Automated pass | Manual testing required | Manual testing required |
| molecule | Stepper (`component:stepper`) | Manual testing required | Manual testing required | Manual testing required | Manual testing required | Automated pass |
| molecule | Stat tile (`component:stat-tile`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| molecule | Chart block (`component:chart-block`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| molecule | Pull quote (`component:pull-quote`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| atom | Media frame (`component:media-frame`) | Manual testing required | Manual testing required | Manual testing required | Failed | Automated pass |
| molecule | Contributor row (`component:contributor-row`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| molecule | Case card (`component:case-card`) | Manual testing required | Manual testing required | Manual testing required | Failed | Automated pass |
| organism | Quote band (`component:quote-band`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| organism | Chapter section (`component:chapter-section`) | Manual testing required | Manual testing required | Manual testing required | Failed | Automated pass |
| organism | Case carousel (`component:case-carousel`) | Manual testing required | Manual testing required | Manual testing required | Failed | Automated pass |
| organism | Sign-up band (`component:signup-band`) | Manual testing required | Manual testing required | Manual testing required | Failed | Failed |
| organism | Wordmark footer (`component:wordmark-footer`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Black hero with star (`pattern:black-hero-with-star`) | Not tested | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Automation card (`pattern:automation-card`) | Manual testing required | Manual testing required | Manual testing required | Failed | Automated pass |
| pattern | Labelled form field (`pattern:labelled-form-field`) | Not tested | Not tested | Not tested | Not tested | Not tested |
| pattern | Chip categories (`pattern:chip-categories`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Step-by-step setup (`pattern:step-by-step-setup`) | Manual testing required | Manual testing required | Manual testing required | Manual testing required | Automated pass |
| pattern | Quote band (`pattern:quote-band`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Chapter section (`pattern:chapter-section`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Case carousel (`pattern:case-carousel`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Sign-up band (`pattern:signup-band`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| pattern | Wordmark footer (`pattern:wordmark-footer`) | Manual testing required | Not applicable | Not applicable | Not applicable | Not applicable |
| template | Annual report landing (`template:annual-report-landing`) | Manual testing required | Manual testing required | Manual testing required | Failed | Failed |
| template | Starter screens and documents (`template:starters`) | Failed | Not tested | Not tested | Not tested | Not tested |

- **Data colours (chart.1–6) — Contrast:** Failed. 4 of 12 below their need: chart.3 (light, 2.46:1), chart.6 (light, 1.45:1), chart.3 (dark, 2.89:1), chart.6 (dark, 1.50:1); give those series a direct label or a pattern as well.
- **Core components (50) — Contrast:** Failed. 1 of 64 below their need: feedback.info.text (light, 4.39:1).
- **Media frame — Keyboard behaviour:** Failed. 1 element looks like a button or control but isn't a real button, field or link with an address, so the keyboard can't reach it.
- **Case card — Keyboard behaviour:** Failed. 1 element looks like a button or control but isn't a real button, field or link with an address, so the keyboard can't reach it.
- **Chapter section — Keyboard behaviour:** Failed. 1 element looks like a button or control but isn't a real button, field or link with an address, so the keyboard can't reach it.
- **Case carousel — Keyboard behaviour:** Failed. 2 elements look like a button or control but aren't a real button, field or link with an address, so the keyboard can't reach them.
- **Sign-up band — Keyboard behaviour:** Failed. 1 element looks like a button or control but isn't a real button, field or link with an address, so the keyboard can't reach it.
- **Sign-up band — Accessible names:** Failed. 1 of 2 controls or images has no accessible name (input).
- **Black hero with star — Contrast:** Not tested. 33 fixed colours in the markup, not checked.
- **Automation card — Keyboard behaviour:** Failed. 2 elements look like a button or control but aren't a real button, field or link with an address, so the keyboard can't reach them.
- **Labelled form field — Contrast:** Not tested. 3 fixed colours in the markup, not checked.
- **Labelled form field — Focus visibility:** Not tested. It draws fields as pictures (labels without real fields), so there is nothing to check until they are built as fields.
- **Labelled form field — Target size:** Not tested. It draws fields as pictures (labels without real fields), so there is nothing to check until they are built as fields.
- **Labelled form field — Keyboard behaviour:** Not tested. It draws fields as pictures (labels without real fields), so there is nothing to check until they are built as fields.
- **Labelled form field — Accessible names:** Not tested. It draws fields as pictures (labels without real fields), so there is nothing to check until they are built as fields.
- **Annual report landing — Keyboard behaviour:** Failed. 7 elements look like a button or control but aren't a real button, field or link with an address, so the keyboard can't reach them.
- **Annual report landing — Accessible names:** Failed. 1 of 8 controls or images has no accessible name (input).
- **Starter screens and documents — Contrast:** Failed. Drawn from the checked colour roles.
- **Starter screens and documents — Focus visibility:** Not tested. Generated pages are not checked as pages yet.
- **Starter screens and documents — Target size:** Not tested. Generated pages are not checked as pages yet.
- **Starter screens and documents — Keyboard behaviour:** Not tested. Generated pages are not checked as pages yet.
- **Starter screens and documents — Accessible names:** Not tested. Generated pages are not checked as pages yet.

### Colour roles by use
Each interface role is checked for its use against the surfaces it sits on, in light and dark: 65 of 70 uses pass; the rest are below (the hardest pair shown). The Foundations tab lists every use.

| Mode | Role | Points at | Use | Against | Ratio | Needs | Status |
|---|---|---|---|---|---|---|---|
| light | `color.feedback.info.text` | `color.info.600` | text | `color.feedback.info.subtle` | 4.39:1 | 4.5:1 | Failed |
| light | `color.chart.3` | `color.brand.350` | graphic | `color.background.canvas` | 2.46:1 | 3:1 | Failed |
| light | `color.chart.6` | `color.brand.200` | graphic | `color.background.canvas` | 1.45:1 | 3:1 | Failed |
| dark | `color.chart.3` | `color.brand.650` | graphic | `color.background.canvas` | 2.89:1 | 3:1 | Failed |
| dark | `color.chart.6` | `color.brand.850` | graphic | `color.background.canvas` | 1.50:1 | 3:1 | Failed |

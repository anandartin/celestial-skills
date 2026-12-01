---
name: product-page-to-cart-experience
description: "Experience skill: Comparing options on a product page and adding to basket — the best-practice customer journey for a shopper (41), buying walking boots in Retail e-commerce on Responsive web. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "customer"
  persona: "Shopper (41), buying walking boots"
  domain: "Retail e-commerce"
  technology: "Responsive web"
  core: "1.6"
---

# Comparing options on a product page and adding to basket

A shopper picks the right size, colour and delivery option on one product page and adds it to the basket knowing the full price and when it will arrive.

**Outcome** — At least 60% of shoppers who choose an option add to basket, and fewer than 5% of those orders are returned for wrong size or variant.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Advisory — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Esperanza, Shopper (41), buying walking boots

> “Tell me if it fits, what it costs to my door, and when it gets here.”

Shops on a laptop in the evening; has red-green colour vision deficiency and cannot rely on colour swatches alone.

**Goals**
- Choose the right size first time
- Know the delivered price before the basket
- Compare two colours without guessing

**Pains**
- Colour swatches with no names
- Delivery cost revealed only at checkout
- Size picked, then told it is out of stock

**Behaviours**
- Reads the size guide and reviews about fit
- Zooms product photos
- Adds to basket to check the total, then decides

**Access needs**
- Colour vision deficiency — needs colour names in text
- Uses browser zoom at 150%

---

## Domain — Retail e-commerce

- The total price, including taxes and any unavoidable fees, is shown before the shopper commits (consumer price-indication rules)
- Reference or “was” prices are genuine prior prices and stated with their period
- Stock and delivery claims are accurate at the time of display; low-stock messages are real counts, not pressure tactics
- Reviews show how they were collected and whether incentivised reviews are included

Vocabulary to use: `variant`, `size guide`, `in stock / back order`, `delivery estimate`, `basket`, `RRP / was price`

## Technology — Responsive web

Inputs: Mouse and keyboard, Touch, Screen reader

- Variant stock fetched live when an option is selected
- Delivery estimate based on postcode, stored only in the session unless signed in
- Images lazy-load with fixed aspect ratios to avoid layout shift

---

## Journey (5 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Review product** | Understand what the product is and who it suits | `detail` | “Waterproof leather walking boot · £89 including VAT” |
| 2 | **Choose options** | Pick colour and size with stock shown per option | `form + chips` | “Colour: Moss green · Size: UK 9” |
| 3 | **Check fit** | Confirm the size using the guide and other buyers’ fit notes | `table + totals` | “Most buyers say this fits true to size” |
| 4 | **Delivery** | See delivered price and arrival date | `form` | “Free delivery · Arrives Thursday 30 October to SW9” |
| 5 | **Add to basket** | Add the chosen variant and know it worked | `confirmation` | “Added: Moss green, UK 9 · Basket total £89” |

### 1. Review product

- Price, key facts and rating above the fold
- Photos show scale and each colour
- **loading:** Reserve image and price space so the page does not jump
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the product heading; the gallery has Previous and Next buttons with alt text, and the layout reserves space so nothing jumps.
  - Announced (A11Y-S1): Announces the product name, then '£89 including VAT'; image alt text names the colour.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Say 'including VAT' in plain words and name colours in text.

### 2. Choose options

- Colour swatches always carry a text name
- Unavailable sizes shown and labelled, not hidden
- **empty:** Choose a size to see delivery dates
- **error:** UK 9 in Moss green is out of stock. UK 9 is available in Charcoal.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the colour group; options are radio buttons, arrow keys move within a group, and each shows its stock in text.
  - Announced (A11Y-S1): Announces the group label, the chosen colour and size, and 'out of stock' as text; stock is a polite status.
  - Errors (A11Y-E1): The out-of-stock message names the alternative, Charcoal, in text beside the group; selections stay.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Name the colour as text, such as Moss green, never just by swatch.

### 3. Check fit

- Size guide in the shopper’s units with a measure-your-foot tip
- Fit summary from reviews shows the number of reviews it is based on
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the size guide heading; the table has header cells, and fit notes are read as text.
  - Announced (A11Y-S1): Announces the table caption and each cell, then 'most buyers say it fits true to size'.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Give sizes in UK numbers and explain 'true to size'.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The shopper opens Check fit, or asks the AI assistant “will a 9 fit me?”.
  - Agent goal: Help the shopper choose the right size first time.
  - Agent actions: Says it is an AI assistant that summarises what buyers say about fit and can suggest a size, but the shopper chooses. Gives a fit summary such as “Most of 212 reviewers say true to size; some find it roomy at the toe”, with a link to every review. If asked for a size, it asks for the shopper’s usual size or foot length, shows the measurements and reviews it used, and marks its pick as suggested by the AI assistant; the shopper selects it or another size.
  - Agent tone: Specific and honest; no hype.
  - Agent type: Vertical shopping AI assistant; single.
  - Multi-agent handoff: AI assistant → reviews and size guide (read only); the shopper’s choice → live variant stock check.
  - Goal failure response: Low confidence (few fit reviews, or the shopper is between sizes): say so and show both sizes with reasons. Data unavailable (reviews not loading): show the size guide alone and say so. Ambiguous input (“normal fit?”): ask their usual size in another brand. Goal drift (suggested size out of stock in the chosen colour): say so and show which colours have it, never switching colour for them.
  - Failure handover trigger: The shopper asks for a person → customer service chat immediately, with the handover context package including the size and colour chosen.
  - Data needs: Fit-tagged reviews with their count, the size guide in the shopper’s units, live variant stock, the shopper’s usual size if given.
  - Agent memory: Short-term by default; the usual size is kept only if the shopper is signed in and agrees, and can be viewed, changed or deleted.
  - Regulatory classification: Consumer protection (honest review summaries and real stock claims); minimal AI risk; AI interaction disclosed.

### 4. Delivery

- Delivery cost and date shown before Add to basket
- Postcode remembered for the session
- **error:** We can’t find that postcode. Check it, or see standard delivery times.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the postcode field; Enter checks it, and the stored-in-session note is visible text.
  - Announced (A11Y-S1): Announces the label, then politely 'Free delivery, arrives Thursday 30 October'.
  - Errors (A11Y-E1): The postcode message sits next to the field with a link to delivery times; the typed postcode is kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Write the arrival date in full with the weekday and the cost.

### 5. Add to basket

- Confirmation repeats the variant chosen
- Offer “Go to basket” and “Keep shopping” equally
- **error:** Couldn’t add to basket. Your choices are saved — try again.
- **loading:** Button shows “Adding…” and blocks double taps
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus stays on the Add to basket button; the button reads 'Adding…' and blocks double taps.
  - Announced (A11Y-S1): Announces politely 'Added: Moss green, UK 9, basket total £89'; failure is announced assertively.
  - Errors (A11Y-E1): A failure is stated near the button with a Try again button; the chosen colour and size stay and the basket can be reviewed before paying.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Repeat the colour, size and total in text.

---

## Principles

1. Total price and delivery date known before the basket
2. Every option identifiable without colour
3. Show unavailable options rather than hiding them
4. Urgency messages only when true and specific
5. Confirm exactly what was added

## Do / Don't

**Do**
- Name every colour in text next to the swatch
- Show stock per size as soon as a colour is picked
- Repeat size and colour in the add-to-basket confirmation

**Don't**
- Use fake countdowns or invented “only 2 left” messages
- Pre-select add-ons such as insurance or gift wrap
- Reveal delivery fees for the first time at payment

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-P1: Option groups use radio semantics with a visible group label; arrow keys move between options (WCAG 1.3.1).
- A11Y-C2: Selected and unavailable states use text and shape, not colour alone (WCAG 1.4.1).
- A11Y-S1: The add-to-basket result is announced in a live region and focus stays on the button (WCAG 4.1.3).
- A11Y-R1: The page reflows at 400% zoom without horizontal scrolling (WCAG 1.4.10).
- A11Y-E1: Out-of-stock and postcode errors are text beside the field and selections are kept.
- A11Y-E2: The postcode and choices are not asked for again later in the basket.
- A11Y-L1: Colours are named in text and prices include VAT in plain words.

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Prices always say what is included: “£89 including VAT”
- Fit copy is specific: “Roomy at the toe — consider half a size down”
- Stock copy is factual: “3 left in UK 9” only when the count is real

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- The AI assistant says it is AI, and its fit summary states how many reviews it is based on, whether incentivised reviews are included, and links to all of them
- Any size the AI assistant recommends shows the measurements and reviews it used and is marked as suggested by the AI assistant; it is only selected when the shopper picks it, and the shopper can choose any size
- The AI assistant never adds anything to the basket, never pre-selects add-ons, never switches colour for the shopper, and says so when a suggested option costs more
- Nothing the AI assistant says uses urgency or stock claims beyond the real count
- A request for a person goes to customer service immediately with the handover context package

## Edge cases

- Variant sells out after it is added — warn in the basket and offer the nearest size or a back-in-stock alert
- Shopper outside delivery area — say so on the product page, not at checkout
- Price changes while the page is open — show the new price before adding
- Bundle or multi-buy offer — show the per-item and total price

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Shopper — session postcode, usual size (only with consent when signed in) · relates to Basket · personal data
- Product — name, key facts, price including VAT, was price and its period, rating, photos per colour · relates to Variant, Review
- Variant — colour name, size, stock count, back-order date · relates to Product, Basket item
- Review — rating, fit note, comfort note, date, incentivised, how it was collected, reviewer display name · relates to Product · personal data
- Fit summary — summary text, review count, link to reviews, made by the AI assistant, generated at · relates to Product, Review
- Size suggestion — size, measurements used, reviews used, made by the AI assistant, accepted by shopper · relates to Variant, Shopper · personal data
- Delivery estimate — postcode area, cost, arrival date · relates to Variant
- Basket item — variant, quantity, price, added by (shopper), added at · relates to Variant, Shopper

### Systems it touches

- Product catalogue — reads products, prices, was prices, photos · when down: Show a clear error and keep the shopper’s choices.
- Inventory — reads stock per variant, back-order dates · when down: Say stock can’t be checked and check again before adding to the basket.
- Delivery estimate service — reads postcodes, rates, dates · when down: Show standard delivery times and cost, labelled as standard.
- Reviews service — reads reviews, fit notes · when down: Show the rating and size guide without fit notes.
- Basket service — reads basket; writes basket items · when down: Say it couldn’t add, keep the choices and let the shopper try again.
- AI assistant service — reads reviews, size guide, variant stock; writes fit summaries and size suggestions marked as made by the AI assistant · when down: The size guide and reviews work unchanged; the AI assistant is simply not offered.

### Roles

- Shopper — choose colour and size, read the size guide and every review, accept or ignore a size suggestion, check delivery, add to basket, ask for a person
- Merchandiser — set prices and genuine was prices with their period, keep stock and delivery claims accurate, publish product facts and photos
- Customer service — answer product and fit questions, help with basket and stock problems
- AI assistant — summarise fit reviews with the count and a link, suggest a size showing the measurements used, show how to reach a person, works at most in Advisory mode

### Default targets (the product confirms or replaces them)

- Add-to-basket rate (option selected to added): at least 60% (range 50–70%)
- Wrong-size returns: under 5% (range 3–8%)
- Checkout price surprise: under 3% (range 1–5%)
- Out-of-stock dead ends: 50% fewer than baseline (range 30–60% fewer)
- Postcode kept: for the session only unless signed in (range session to the account’s saved address)

### Required inputs and configuration

- Product facts, photos for each colour and colour names
- Size guide for each range, in the shopper’s units
- How reviews are collected and whether incentivised reviews are included
- Delivery rates and dates by postcode area
- Was-price rules and the period each refers to
- Customer service contact route and hours

---

## Measures

| Measure | Target | How |
|---|---|---|
| Add-to-basket rate | ≥ 60% | Option selected → added, per session |
| Wrong-size returns | < 5% | Returns with reason “size” or “wrong item” |
| Checkout price surprise | < 3% | Survey: “The total was higher than I expected” |
| Out-of-stock dead ends | −50% | Sessions ending on an unavailable variant, vs baseline |

Research: Usability tests with colour-blind participants choosing variants; Return-reason analysis by product category; A/B test showing delivery date before vs after add to basket.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.

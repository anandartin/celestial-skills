---
name: hotel-booking-experience
description: "Experience skill: Searching, comparing and booking a hotel stay — the best-practice customer journey for a software tester (29), blind, travelling for a conference in Travel accommodation on Responsive web and mobile app. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "customer"
  persona: "Software tester (29), blind, travelling for a conference"
  domain: "Travel accommodation"
  technology: "Responsive web and mobile app"
  core: "1.6"
---

# Searching, comparing and booking a hotel stay

A traveller searches for a stay, compares options on the full price including taxes and fees, and books knowing the cancellation terms.

**Outcome** — The price on the results list matches the price paid in at least 99% of bookings, and 70% of searchers who pick a room complete booking.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Assistive — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Sven, Software tester (29), blind, travelling for a conference

> “Give me the real price and the cancellation rule without making me hunt through a map.”

Books a three-night stay in a city he hasn't visited; uses a screen reader on laptop and phone.

**Goals**
- Find a room near the venue
- Know the full price up front
- Confirm step-free and guide-dog access

**Pains**
- Prices that grow at checkout
- Map-only search with no list
- Accessibility info that is vague

**Behaviours**
- Navigates by headings and landmarks
- Filters hard, then reads every listing
- Saves a shortlist across devices

**Access needs**
- Blind — uses a screen reader
- Travels with a guide dog

---

## Domain — Travel accommodation

- Show total price including mandatory taxes and fees from the first price shown (drip pricing is not allowed)
- Cancellation and payment terms shown before booking, in plain words
- Card data handled to PCI DSS; never stored by the booking front end
- Accessibility information must be specific (step-free routes, door widths, assistance animals) and kept current
- Ranking that is paid for must be labelled

Vocabulary to use: `stay`, `room type`, `total price`, `free cancellation`, `check-in`, `deposit`

## Technology — Responsive web and mobile app

Inputs: Keyboard, Touch, Screen reader

- Live availability and price checked at selection and at payment
- List view equal to map view
- Price held for 15 minutes once a room is chosen, with notice

---

## Journey (5 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Search** | Enter place, dates and guests | `marketing hero` | “Where are you going?” |
| 2 | **Results** | Compare stays on total price | `list + filters` | “£486 total for 3 nights · taxes and fees included” |
| 3 | **Stay details** | Check room, access and terms | `detail` | “Free cancellation until 18:00 on Thursday 13 November.” |
| 4 | **Guest and pay** | Enter guest details and pay | `form` | “Pay £486.00 now” |
| 5 | **Booked** | Know it's booked and what to do next | `confirmation` | “You're booked at Harbourview House, 12–15 November. Confirmation 7QK-2219.” |

### 1. Search

- Dates typeable as well as pickable
- Guests and rooms in one control with clear labels
- **error:** Check-out must be after check-in — set the dates again
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the Where field; Tab moves through dates, guests and Search, dates can be typed as well as picked, and the guest control is a native group.
  - Announced (A11Y-S1): Page title is Search; suggestions are announced politely with their count, and the guests and rooms control is read with its label and values.
  - Errors (A11Y-E1): The date error is named beside the check-out field and linked to it; the place, dates and guests stay as entered.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Write dates in full, such as 12 November, and label guests and rooms in words.

### 2. Results

- Total for all nights shown first, per-night second
- Filters include accessibility features and free cancellation
- **empty:** No stays match — suggest removing a filter, named
- **loading:** Finding stays
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the results heading; each stay has its own heading, and Tab reaches filters before the list, with a text list in place of the map.
  - Announced (A11Y-S1): Result count changes are announced politely in a live region; each price is read in full, '£486 total for 3 nights, taxes and fees included'.
  - Errors (A11Y-E1): An empty result names the filter that can be removed and offers it as a button; the search and filters stay.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Show the total price first and write 'taxes and fees included' in full; avoid abbreviations such as 'pn'.

### 3. Stay details

- Accessibility section with specific facts and a contact route
- Cancellation deadline as a date and time
- **error:** Room no longer available — show similar rooms at this hotel
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the stay heading; the accessibility section has its own heading, and Tab reaches the contact link and Book button without being hidden by sticky bars.
  - Announced (A11Y-S1): Cancellation is read as a date and time, 'Free cancellation until 18:00 on Thursday 13 November'; the accessibility facts are read as a list.
  - Errors (A11Y-E1): An unavailable room is named in text with similar rooms offered; the dates and guests stay unchanged.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): State access facts specifically, such as 'step-free shower', and give the deadline with day, date and time.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The guest opens a stay and chooses Summarise reviews, or asks the AI assistant about a topic such as quiet rooms, access or breakfast.
  - Agent goal: Give a fair, sourced summary of what guests say, so the guest can judge the stay faster.
  - Agent actions: Says it is an AI assistant that summarises guest reviews and cannot quote prices or book. Gives a short summary for each topic asked, with the number of reviews, their date range and links to the reviews used, labelled as written by the AI assistant. For access it gives the hotel’s own facts first, such as door widths, then what reviews say, and flags any disagreement.
  - Agent tone: Neutral and specific; praise and complaints in fair proportion; no marketing words.
  - Agent type: Vertical travel AI assistant; single.
  - Multi-agent handoff: AI assistant → reviews store and hotel accessibility record (read only).
  - Goal failure response: Data unavailable (too few reviews on a topic): say so and show those reviews instead. Ambiguous input (“is it good?”): ask which topic matters. Constraint violation (asked for the price or to hold the room): say it can’t and point to the price breakdown from the booking system. Low confidence (reviews conflict): say they are mixed and give both sides with counts. Goal drift (summary leans on old reviews): limit to recent reviews and say which period.
  - Failure handover trigger: The guest asks whether a specific access need can be met, or asks for a person → customer service, who can ask the hotel, with the handover context package.
  - Data needs: Guest reviews with dates and topics, the hotel’s accessibility record with the date it was last checked.
  - Agent memory: Short-term only: topics asked in this session.
  - Regulatory classification: Consumer protection (reviews summarised fairly and never presented as hotel fact; no AI in prices); minimal AI risk; AI interaction and AI-written summaries disclosed.

### 4. Guest and pay

- Price breakdown visible next to the form
- Access requests sent to the hotel as a note
- **error:** Card declined — keep details, suggest another card
- **loading:** Confirming with the hotel
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the first guest field; Tab follows the form, the price breakdown is a table beside it, and the note to the hotel is a text area.
  - Announced (A11Y-S1): Page title is Guest and pay; each field has a visible label, and 'Confirming with the hotel' is a polite status.
  - Errors (A11Y-E1): A declined card is named beside the card field with another card suggested; guest details and notes stay, and a review of the total comes before paying.
  - Time limits (A11Y-W1): No time limit on the form; if the price is held, a warning appears at least 20 seconds before it expires with a button to extend.
  - Language (A11Y-L1): Say 'Pay £486.00 now' with the amount in full and explain any hold in one plain sentence.

### 5. Booked

- Confirmation number, address, check-in time and cancellation deadline
- Add to calendar and share options
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the confirmation heading; Tab reaches the confirmation number, address, Add to calendar and Share in order.
  - Announced (A11Y-S1): 'You're booked at Harbourview House, 12 to 15 November' is announced politely, and the confirmation number is read out character by character.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Give dates as 12 to 15 November, spell out the confirmation number, and write the check-in time and cancellation deadline in full.

---

## Principles

1. The first price you see is the price you pay
2. List and map are equal; nothing is map-only
3. Cancellation terms are a date, not a phrase
4. Accessibility facts are specific and verifiable
5. Price or availability changes are announced before payment

## Do / Don't

**Do**
- Show taxes and fees in the headline total
- Label sponsored results
- Offer a typed date entry

**Don't**
- Use fake scarcity like 'Only 1 left!' without real data
- Add fees on the payment step
- Rely on hover to show price breakdowns

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-P1: Meets WCAG 2.2 AA; results are a list with a heading per stay and prices read in full.
- A11Y-S1: Filter changes announce the new result count in a live region.
- A11Y-K1: The map has a full text-list equivalent, and no information appears only on the map.
- A11Y-F1: Focus is not hidden by sticky headers or price bars, and has a visible indicator.
- A11Y-E1: Date and card errors are named beside the field and linked, and the search and guest details are kept.
- A11Y-E3: Payment shows a price breakdown and total before confirming, and the cancellation deadline is shown as a date and time.
- A11Y-N1: The search dates are typeable and every field has a visible label.
- A11Y-W1: Any price hold is warned at least 20 seconds before it ends and can be extended.

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Price wording: '£486 total for 3 nights' not 'from £162'
- Cancellation: 'Free cancellation until 18:00 on Thursday 13 November'
- Accessibility: 'Step-free entrance; bathroom door 85 cm wide' not 'accessible'

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- The AI assistant says it is AI, and every review summary is labelled as written by the AI assistant, states how many reviews it draws on and links to the source reviews
- The AI assistant never shows, states or works out prices, fees or totals; every price comes from the booking system and is exact
- Access facts come from the hotel’s own record; a review summary about access never replaces them and says where reviews and the hotel record disagree
- The AI assistant takes no part in guest details or payment; the guest sees the total, dates and cancellation deadline before paying, and pays and does any bank check themselves
- Review summaries read in full by screen reader in heading order, and a request for a person goes to customer service immediately with the handover context package

## Edge cases

- Price changes between results and payment — show both prices and ask to continue
- Hotel overbooked after confirmation — rebook equivalent stay at no extra cost and notify immediately
- Guest's access request can't be met — hotel response shown before payment if possible
- Currency differs from card — show both and any conversion fee

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Guest — name, email, phone, access request note · relates to Booking · personal data
- Search — place, check-in date, check-out date, guests, rooms, filters · relates to Room offer
- Property — name, address, room types, accessibility facts, accessibility last checked, check-in time, sponsored placement · relates to Room offer, Review
- Room offer — room type, total price for the stay, price per night, taxes and fees, cancellation deadline, payment terms, price held until · relates to Property, Booking
- Booking — confirmation number, dates, guests, total paid, currency and any conversion fee, cancellation deadline, access request, hotel response, status · relates to Guest, Room offer, Payment · personal data
- Payment — amount, currency, method type, payment token, authentication outcome, status · relates to Booking · personal data
- Review — rating, text, stay date, review date, topic tags, reviewer display name · relates to Property · personal data
- Review summary — topic, summary text, review count, date range, source review links, made by the AI assistant, generated at · relates to Property, Review

### Systems it touches

- Availability and pricing service — reads rooms, rates, taxes and fees; writes price holds · when down: No prices are shown rather than old ones; the guest is told and can try again.
- Property content and accessibility record — reads descriptions, accessibility facts, photos · when down: The stay shows the last checked facts with their date and a contact route.
- Reviews store — reads reviews, ratings · when down: The overall rating shows without reviews or summaries.
- Hotel connection — reads confirmation, access request responses; writes bookings, access request notes · when down: Booking pauses before payment; if paid, the booking is confirmed or refunded and the guest is told at once.
- Payment provider — reads authentication outcome, payment status; writes payment token, charge, refund · when down: Pay is unavailable, no charge is made and the guest’s details are kept.
- Notification and calendar service; writes confirmation email, calendar entry · when down: The booking shows on screen and the email follows.
- AI assistant service — reads reviews, accessibility record; writes review summaries marked as made by the AI assistant · when down: Reviews show in full without summaries; booking is unchanged.

### Roles

- Guest — search, filter and compare stays, read reviews and summaries, send an access request, pay and authenticate, cancel by the deadline, ask for a person
- Hotel staff — keep accessibility facts current, answer access requests, confirm bookings
- Customer service — ask the hotel about access needs, rebook an overbooked stay at no extra cost, cancel and refund
- AI assistant — summarise reviews by topic with counts and links, repeat the hotel’s own access facts, show how to reach a person, works at most in Assistive mode

### Default targets (the product confirms or replaces them)

- Price consistency (paid price equals results price): at least 99% (range 99–100%)
- Select-to-book conversion: at least 70% (range 60–80%)
- Screen reader task success, search to booking: at least 90% (range 85–95%)
- Cancellation-related complaints: 30% fewer than baseline (range 20–40% fewer)
- Price held once a room is chosen: 15 minutes, with notice (range 10–20 minutes)
- Booking and payment records: the legal minimum for the jurisdiction (range set by tax and consumer law)

### Required inputs and configuration

- Live availability and rates with mandatory taxes and fees by location
- Cancellation and payment terms for each rate
- Property accessibility facts and how often they are checked
- How reviews are collected and moderated, and the minimum count for a topic summary
- Rules for labelling paid ranking
- Payment provider with bank authentication and currency conversion
- Overbooking rebooking policy and customer service contact route

---

## Measures

| Measure | Target | How |
|---|---|---|
| Price consistency | ≥ 99% | Bookings where paid price = results price |
| Select-to-book conversion | ≥ 70% | Room selected → booked |
| Screen reader task success | ≥ 90% | Moderated tests, search to booking |
| Cancellation-related complaints | −30% | Complaints about terms vs baseline |

Research: Moderated tests with screen reader users; Price transparency comparison against prior checkout; Survey on clarity of cancellation terms.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.

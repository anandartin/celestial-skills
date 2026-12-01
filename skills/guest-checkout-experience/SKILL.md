---
name: guest-checkout-experience
description: "Experience skill: Checking out as a guest on the web with address lookup and secure payment — the best-practice customer journey for a guest shopper (29), buying a gift in Payments and e-commerce on Responsive web. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "customer"
  persona: "Guest shopper (29), buying a gift"
  domain: "Payments and e-commerce"
  technology: "Responsive web"
  core: "1.6"
---

# Checking out as a guest on the web with address lookup and secure payment

A shopper pays without creating an account, with an address lookup, clear totals and strong customer authentication that does not lose their basket.

**Outcome** — At least 75% of guests who start checkout complete payment, in under four minutes, with no account required.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Assistive — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Lucía, Guest shopper (29), buying a gift

> “I’ll probably never shop here again. Just take the payment and send it.”

Blind since birth; shops on a laptop with a screen reader and keyboard only.

**Goals**
- Pay without making an account
- Send to a different address from her own
- Know the order went through

**Pains**
- Address lookups that cannot be used with a keyboard
- Payment pop-ups that trap focus or time out
- Forced sign-up before payment

**Behaviours**
- Navigates by headings and form fields
- Uses browser autofill
- Reads the order summary line by line before paying

**Access needs**
- Screen reader user, keyboard only
- Needs every error tied to its field

---

## Domain — Payments and e-commerce

- Card data is captured in a PCI DSS compliant hosted field; the merchant never stores the full card number or security code
- Strong customer authentication (PSD2 SCA) is completed in a way that returns the shopper to the same checkout with the basket intact
- The final button states the obligation to pay, e.g. “Pay £54.98” (EU Consumer Rights Directive)
- Marketing consent is opt-in, unticked, and separate from the order; guests are not required to create an account
- Only data needed to fulfil the order is collected (GDPR data minimisation)

Vocabulary to use: `guest checkout`, `billing address`, `delivery address`, `authentication`, `order confirmation`, `order number`

## Technology — Responsive web

Inputs: Keyboard, Screen reader, Browser autofill, Digital wallet

- Hosted payment fields in an iframe with an accessible name
- Address lookup with a manual-entry fallback that is always available
- Session kept for at least 30 minutes; basket survives a bank authentication redirect

---

## Journey (6 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Start** | Choose guest checkout without friction | `auth card` | “Continue as guest” |
| 2 | **Contact** | Give an email for the receipt and updates | `form` | “Email for your receipt” |
| 3 | **Address** | Find a delivery address quickly or type it | `form` | “Start typing a postcode or address” |
| 4 | **Review** | Check items, delivery and total | `table + totals` | “Total to pay £54.98 · includes £4.99 delivery” |
| 5 | **Pay** | Pay by card or wallet and pass bank authentication | `form` | “Pay £54.98” |
| 6 | **Confirm** | Know it is ordered and what happens next | `confirmation` | “Order RS-48213 confirmed. Receipt sent to your email.” |

### 1. Start

- Guest is a primary option, equal to sign in
- Explain an account can be made after the order, optionally
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the checkout heading; Tab goes to Continue as guest and Sign in, which are equal options, in visual order. Sign in, if chosen, accepts paste, password managers and passkeys, with no puzzle or memory test.
  - Announced (A11Y-S1): Title reads “Checkout”; both options are buttons with clear names, and the note that an account can be made later is read after them.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): No time limit; the basket is kept for at least 30 minutes and the person is warned before it expires.
  - Language (A11Y-L1): Say “guest” and “account” plainly, and explain that an account is optional and offered after the order.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The shopper opens the AI assistant at the start of checkout.
  - Agent goal: Explain the choices so guest checkout feels safe.
  - Agent actions: Says it is an AI assistant that can answer questions about the order, delivery and returns, but cannot fill in personal or payment details. If asked, explains that guest checkout is equal to signing in and an account can be made after the order; it never handles sign-in or passwords.
  - Agent tone: Friendly and brief.
  - Agent type: Vertical shopping assistant; single.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Ambiguous input ("do I need an account?"): answer no plainly and point to Continue as guest. Data unavailable (help content not loading): say so and link to the delivery and returns pages.
  - Failure handover trigger: The shopper asks for a person → customer service chat immediately, with the handover context package.
  - Data needs: Delivery and returns policy, basket summary.
  - Agent memory: Short-term only; nothing kept for a guest after the session.
  - Regulatory classification: Minimal risk; AI interaction disclosed when the assistant opens.

### 2. Contact

- Ask only email and, if the carrier needs it, phone
- Marketing opt-in unticked and below the field
- **error:** Enter an email address in the format name@example.com
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the Email field; Tab goes to optional phone, then the unticked marketing box, then Continue. Autofill (email) and paste work.
  - Announced (A11Y-S1): The field has a visible label “Email for your receipt”; a bad format is announced assertively on submit.
  - Errors (A11Y-E1): The error “Enter an email address in the format name@example.com” is beside the field, linked to it and listed in a summary; the email typed is kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Say why the email is needed in one sentence, and keep the marketing option separate and unticked.

### 3. Address

- Lookup results reachable by arrow keys
- “Enter address manually” always visible
- **empty:** No addresses found for “ZZ1 9QQ”. Enter it manually.
- **loading:** Searching addresses… announced once
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the address search field; arrow keys move through lookup results, Enter chooses one, Escape closes, and a visible Enter address manually link is always reachable.
  - Announced (A11Y-S1): The search field is a combobox; “Searching addresses” is announced once politely, and the result count is announced when results arrive.
  - Errors (A11Y-E1): The empty-result message “No addresses found” is text beside the field, offers the manual link, and the postcode typed is kept; field errors are listed in a summary.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Show the postcode example in full and say “Enter address manually” rather than “Use fallback”.

### 4. Review

- Every line, fee and tax itemised
- Edit links next to each section
- **error:** The price of one item changed. New total £56.98 — please review.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the Review heading; Tab goes through the Edit link for each section, then to Continue to payment.
  - Announced (A11Y-S1): The table has header cells; the total “£54.98 including £4.99 delivery” is read in full, and a price change is announced politely.
  - Errors (A11Y-E1): The price-change message is text next to the changed line, with the new total and a way to accept or edit; this review is the check before any payment is taken.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Write every price in full with the pound sign, itemise fees in words, and say what changed and by how much.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The shopper asks about a line, fee or price change on the review screen.
  - Agent goal: Help the shopper understand the order before paying.
  - Agent actions: Explains each line, fee and tax using the figures on screen, and explains a price change with the old and new amounts. It cannot change the basket; it points to the Edit link instead.
  - Agent tone: Clear and exact; prices written in full.
  - Agent type: Vertical shopping assistant; single.
  - Multi-agent handoff: AI assistant → basket and pricing service (read only).
  - Goal failure response: Data unavailable (pricing can't be read): say so and point to the on-screen total. Goal drift (the shopper asks to apply a discount): explain where codes are entered and that it can't apply them. Low confidence on a delivery date: say it isn't sure and show the latest date the system gives.
  - Failure handover trigger: The shopper disputes a price or asks for a person → customer service immediately, with the handover context package.
  - Data needs: Basket lines, prices, fees, tax, delivery estimate.
  - Agent memory: Short-term: the basket.
  - Regulatory classification: Consumer protection: the total shown before payment is authoritative; the assistant quotes it, never its own sum.

### 5. Pay

- Button names the amount
- Authentication failures return to this step with details kept
- **error:** Your bank declined the payment. No money was taken. Try another card.
- **loading:** Waiting for your bank — don’t close this page
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the Pay heading; Tab goes to the hosted payment frame (with a title), then the pay button naming the amount. Autofill and paste work in the card fields, and focus is not trapped.
  - Announced (A11Y-S1): “Waiting for your bank” is announced politely and a decline is announced assertively; after bank authentication focus returns to the pay button.
  - Errors (A11Y-E1): A decline message is shown in text beside the payment fields stating that no money was taken, and all earlier details are kept; billing same as delivery is a checkbox, so nothing is asked twice.
  - Time limits (A11Y-W1): No time limit; the basket survives the bank redirect and the session is kept for at least 30 minutes, with a warning before it ends and a way to extend.
  - Language (A11Y-L1): Say “Your bank declined the payment” and “No money was taken” in plain words and avoid error codes.

### 6. Confirm

- Order number, delivery date and address in large text
- Offer to save details as an account, optional and after the fact
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the Order confirmed heading; Tab reaches the optional Save my details option and Done.
  - Announced (A11Y-S1): The confirmation is announced politely with the order number and that a receipt was sent to the email address.
  - Errors (A11Y-E1): The optional account setup is a separate form with its own errors beside fields; nothing is required, and the details already given are kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Show the order number, delivery date and address in full text, and offer an account as optional and after the order.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The order is confirmed and the shopper opens the AI assistant.
  - Agent goal: Answer what happens next.
  - Agent actions: Answers questions about the delivery date, the cancel and returns window and the receipt, using the order record. Mentions the optional account only if asked, and shows how to reach a person or report a problem.
  - Agent tone: Reassuring and plain.
  - Agent type: Vertical shopping assistant; single.
  - Multi-agent handoff: AI assistant → order service (read only).
  - Goal failure response: Partial completion (paid, but the confirmation didn't load): show the order from the order service and say the receipt email will follow. Data unavailable (order not found yet): say so, never guess, and offer a person.
  - Failure handover trigger: Payment taken with no order shown, a payment problem, or the shopper asks → customer service immediately, with the handover context package, because money is involved.
  - Data needs: Order number, delivery date and address, receipt status.
  - Agent memory: Short-term; nothing kept after the session unless the shopper makes an account.
  - Regulatory classification: Minimal risk; order record kept for the legal period.

---

## Principles

1. No account required to buy
2. Ask only what is needed to deliver and charge
3. One clear total before the pay button
4. Never lose the basket or typed details on error or redirect
5. Say plainly whether money was taken

## Do / Don't

**Do**
- Support autofill with correct autocomplete attributes
- Offer a manual address route alongside lookup
- State the amount on the pay button

**Don't**
- Force account creation before payment
- Pre-tick marketing consent
- Clear the form after a payment decline

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-N1: Every field has a visible label and the correct autocomplete token, for example email, postal-code and street-address.
- A11Y-E1: Errors are listed in a summary at the top that links to each field, and are also shown beside each field; they are announced on submit.
- A11Y-K1: The payment frame has a title, does not trap focus, and authentication returns focus to the pay button.
- A11Y-E2: Billing same as delivery is a checkbox, and information entered earlier is not asked for again.
- A11Y-E3: A Review step shows every line, fee and total before payment, and each section has an Edit link.
- A11Y-W1: The session lasts at least 30 minutes, the basket survives the bank redirect, and a warning with an extend option appears at least 20 seconds before it ends.
- A11Y-S1: Searching, price changes and payment status are announced politely, and failures assertively.

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Decline copy says what happened and what to do: “Your bank declined the payment. No money was taken.”
- Field hints in plain words: “We’ll only call if there’s a delivery problem”
- Confirmation leads with the result: “Order confirmed” before any upsell

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- The AI assistant says it is AI when first opened and that it can explain the order but cannot fill in contact, address or payment details
- The AI assistant takes no part in contact, address or payment steps; the shopper types those and does bank checks themselves
- Every price the AI assistant quotes matches the order total on screen; when they differ, the on-screen total wins and the assistant says so
- The shopper is never pushed to sign in or create an account; the account offer stays optional
- Payment problems and a request for a person go to customer service straight away with the handover context package

## Edge cases

- Bank authentication times out — return to Pay with the basket and details intact, no charge made
- Double submission — idempotency key ensures one charge; show the existing order
- Address abroad or not in the lookup database — manual entry with country-appropriate fields
- Guest email already has an account — allow guest checkout anyway; mention sign-in once, not as a block
- Payment taken but confirmation page fails to load — email the receipt and show the order on reload

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Guest shopper — email, phone (only if the carrier needs it), marketing consent (separate, unticked by default) · relates to Order · personal data
- Basket — lines, quantities, prices, expiry time · relates to Order
- Address — delivery address, billing address or same-as-delivery, country · relates to Order · personal data
- Order — order number, lines, fees, tax, total, delivery date, status, idempotency key · relates to Guest shopper, Address, Payment · personal data
- Payment — amount, method type, payment token, authentication outcome, status · relates to Order · personal data
- AI assistant conversation — questions asked, answers given, handover if any, time · relates to Order · personal data

### Systems it touches

- Payment provider (hosted fields) — reads authentication outcome, payment status; writes payment token, charge · when down: Pay is unavailable; the basket and details are kept, no charge is made, and the shopper is told plainly.
- Address lookup — reads addresses by postcode · when down: Manual address entry is shown at once.
- Order service — reads basket, order status; writes orders · when down: Checkout pauses before payment; if paid, the receipt is emailed and the order shown on reload.
- Email service; writes receipts, order updates · when down: The order shows on screen; the receipt is retried and sent when the service is back.
- AI assistant service — reads basket, policies, order; writes answers · when down: Checkout works unchanged; the assistant is simply not offered.

### Roles

- Guest shopper — check out without an account, enter contact, address and payment details, pay and authenticate, make an account afterwards, ask for a person
- Customer service — see orders and payment status, fix delivery problems, cancel orders and refund
- AI assistant — explain the order, fees, delivery and returns, show how to reach a person, works at most in Assistive mode

### Default targets (the product confirms or replaces them)

- Checkout step response time: 1 second (range 0.5–2 seconds)
- Guest checkout completion time: under 3 minutes (range 2–4 minutes)
- Basket hold during checkout: 30 minutes (range 30–60 minutes, with a warning before expiry)
- Checkout availability: 99.95% (range 99.9–99.99%)
- Order and payment records: the legal minimum for the jurisdiction (range set by tax and consumer law)

### Required inputs and configuration

- Payment provider with hosted card fields and bank authentication
- Address lookup source and supported countries
- Delivery options, fees and tax rules
- Returns and cancellation policy text
- Customer service contact route and hours

---

## Measures

| Measure | Target | How |
|---|---|---|
| Checkout completion | ≥ 75% | Guest checkout started → payment confirmed |
| Time to pay | < 4 min | Median, start to confirmation |
| Authentication drop-off | < 5% | Sessions abandoned during bank authentication |
| Screen reader completion | 100% | Tasks completed in accessibility test rounds |

Research: Moderated tests with screen reader and keyboard-only users; Funnel analysis by step and payment method; PCI DSS and SCA flow review with the payment provider.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.

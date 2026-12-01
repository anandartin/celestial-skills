---
name: plan-upgrade-experience
description: "Experience skill: Upgrading or downgrading a subscription plan with prorated pricing — the best-practice customer journey for a owner of a two-person bakery (47), on a booking software plan in Subscriptions and billing on Web app, tablet and desktop. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "customer"
  persona: "Owner of a two-person bakery (47), on a booking software plan"
  domain: "Subscriptions and billing"
  technology: "Web app, tablet and desktop"
  core: "1.6"
---

# Upgrading or downgrading a subscription plan with prorated pricing

A subscriber changes plan and sees exactly what they will pay today, what changes next bill and what they gain or lose, before confirming.

**Outcome** — At least 95% of plan changes complete without a billing support contact, and fewer than 2% are reversed within 7 days.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Advisory — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Bao, Owner of a two-person bakery (47), on a booking software plan

> “I’ll pay for more if I need it — I just want to see the sum before you take it.”

Manages the business account on a tablet between shifts; English is her second language.

**Goals**
- Add more staff seats for the busy season
- Drop back down in January without losing bookings
- Know today’s charge and next month’s

**Pains**
- Proration figures with no explanation
- Losing data or settings on downgrade
- Being charged twice in one month

**Behaviours**
- Reads prices carefully and checks bank statements
- Uses a translation tool for long text
- Changes plans seasonally

**Access needs**
- Second-language reader — needs short sentences and plain numbers
- Uses a tablet with greasy hands — larger targets

---

## Domain — Subscriptions and billing

- The amount charged now, the credit applied and the next recurring amount are shown before the change is confirmed
- Downgrades state which features and data will be limited and when, before confirmation
- Invoices for business customers include the tax details required for VAT or sales tax
- Payment for an upgrade uses the stored payment token; SCA is triggered where the bank requires it (PSD2)

Vocabulary to use: `upgrade`, `downgrade`, `proration`, `credit`, `billing cycle`, `seat`

## Technology — Web app, tablet and desktop

Inputs: Touch, Mouse and keyboard, Browser translation

- Proration preview computed by the billing provider, not estimated in the client
- Plan state changes only after payment success webhook
- Downgrades scheduled for the end of the cycle by default

---

## Journey (5 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Current plan** | See the current plan, usage and limits | `dashboard · empty state` | “Starter · 2 of 2 staff seats used · Renews 1 November” |
| 2 | **Compare** | Compare plans by what matters to this account | `table + totals` | “Team · 5 staff seats · £29/month” |
| 3 | **Preview cost** | Understand today’s charge and future bills | `table + totals` | “Pay today £11.40 · From 1 November £29/month” |
| 4 | **Downgrade check** | Know what will be limited before downgrading | `form` | “On Starter you’ll have 2 seats. Choose which 3 staff lose access on 1 November.” |
| 5 | **Confirm** | Confirm and get a receipt | `confirmation` | “You’re on Team. We charged £11.40 to card ending 2280. Receipt sent.” |

### 1. Current plan

- Usage against limits shown in numbers
- “Change plan” button next to the limit reached
- **loading:** Show plan name and renewal date first; usage fills in after
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the plan heading; Change plan is a large button next to the limit, reachable in one Tab from the usage numbers.
  - Announced (A11Y-S1): The plan name and renewal date are read first; usage is announced politely when it loads, such as '2 of 2 staff seats used'.
  - Errors (A11Y-E1): No input on this step; a failed usage load is named in text with Try again.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Write 'staff seats' and 'renews on 1 November' in short sentences, and spell out the currency.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The subscriber opens the plan page and asks the AI assistant about usage or limits.
  - Agent goal: Explain where the account stands against its limits.
  - Agent actions: Says it is an AI assistant that can explain plans and prices and suggest a plan, but the subscriber decides. Explains usage against each limit in numbers, in short sentences that translate well.
  - Agent tone: Plain and short; no idioms.
  - Agent type: Vertical billing assistant; single.
  - Multi-agent handoff: AI assistant → account usage service (read only).
  - Goal failure response: Data unavailable (usage still loading): give the plan name and renewal date and say usage will follow. Ambiguous input ("why am I blocked?"): ask which feature, or show the limit reached.
  - Failure handover trigger: The subscriber asks for a person → billing support, with the handover context package.
  - Data needs: Current plan, limits, usage, renewal date.
  - Agent memory: Short-term only.
  - Regulatory classification: Minimal risk; AI interaction disclosed.

### 2. Compare

- Highlight the differences, not every feature
- Mark the current plan clearly
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the comparison table heading; the table has row and column headers, and each Choose plan button is named with its plan.
  - Announced (A11Y-S1): The table is read by plan and feature, with the current plan marked 'Your plan' in text; selection is announced politely.
  - Errors (A11Y-E1): No input beyond choosing; if no plan is chosen, a message beside the button says so, and nothing changes.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Show only the differences, and write prices as '£29 a month' in full.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The subscriber opens Compare, or asks which plan fits.
  - Agent goal: Suggest the plan that fits real usage.
  - Agent actions: Suggests a plan from the last three months of usage and shows the numbers behind it, marked as a suggestion from the AI assistant. Shows only the differences that matter to this account; the subscriber picks any plan, including the current one.
  - Agent tone: Honest; says when a cheaper plan would do.
  - Agent type: Vertical billing assistant; single.
  - Multi-agent handoff: AI assistant → usage service → plan catalogue.
  - Goal failure response: Low confidence (less than three months of usage, or a seasonal spike): say so and show two options with their reasons. Goal drift (suggests more than the subscriber asked for): re-align to the stated need, such as "five seats".
  - Failure handover trigger: The subscriber asks for a person → billing support, with the handover context package.
  - Data needs: Three months of usage, plan catalogue and prices.
  - Agent memory: Episodic: usage history. Procedural: seasonal pattern, only if the subscriber agrees it is kept.
  - Regulatory classification: Minimal risk; recommendation shown with its reasons.

### 3. Preview cost

- Show credit for unused days on the old plan as its own line
- Explain proration in one sentence
- **error:** We couldn’t calculate the price. Nothing has changed. Try again.
- **loading:** Calculating your price…
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the cost heading; the table of charges is read in order with headers, and Continue follows the totals.
  - Announced (A11Y-S1): 'Pay today £11.40, from 1 November £29 a month' is read in full; calculation is a polite status and the failure is assertive.
  - Errors (A11Y-E1): A failed price calculation says nothing has changed and offers Try again; the plan choice is kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Explain the credit for unused days in one sentence, and write amounts and dates in full.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The billing system returns the price preview.
  - Agent goal: Make today's charge and future bills clear.
  - Agent actions: Explains each line of the billing system's preview, including the credit for unused days, in one or two plain sentences. It never calculates or rounds its own figure.
  - Agent tone: Precise and patient.
  - Agent type: Vertical billing assistant; billing service behind it.
  - Multi-agent handoff: Billing service calculates → AI assistant explains.
  - Goal failure response: Data unavailable (price can't be calculated): say nothing has changed and offer to try again. Constraint violation (tax details missing for a business invoice): say what is needed before continuing.
  - Failure handover trigger: The preview looks wrong to the subscriber, or they ask → billing support immediately, with the handover context package, because money is involved.
  - Data needs: Price preview, credit, tax rate, billing cycle.
  - Agent memory: Short-term: the chosen plan.
  - Regulatory classification: Consumer and tax rules: the charge and next amount are shown before confirming.

### 4. Downgrade check

- Name what is affected and when
- Data is kept and returns on upgrade
- **error:** Choose 3 staff before continuing
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the seat list; each staff member is a checkbox, and the count chosen is read as '2 of 3 chosen'.
  - Announced (A11Y-S1): The step heading and 'On Starter you'll have 2 seats' are read first; the selected count is announced politely.
  - Errors (A11Y-E1): 'Choose 3 staff before continuing' is named beside the list, linked from a summary, and the choices made stay.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Say who loses access and on what date, and write that data is kept and returns on upgrade.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The subscriber chooses a lower plan.
  - Agent goal: Make clear what will be limited and help choose what to keep.
  - Agent actions: Names what is limited and from which date, and says data is kept and returns on upgrade. If asked, suggests which staff seats to keep based on recent activity, marked as a suggestion from the AI assistant; the subscriber chooses every seat and nothing is removed before they confirm.
  - Agent tone: Reassuring and exact.
  - Agent type: Vertical billing assistant; single.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Constraint violation (usage already above the lower plan's limit): say what to reduce first; never remove anything itself. Ambiguous input ("keep the main ones"): ask which staff. Low confidence on seat activity: say so and leave the choice blank.
  - Failure handover trigger: The subscriber asks for a person → billing support, with the handover context package.
  - Data needs: Seats, staff activity, lower plan limits.
  - Agent memory: Short-term: the seat choice.
  - Regulatory classification: Affects other people's access; staff activity used only to suggest, and the subscriber decides.

### 5. Confirm

- Confirmation repeats amount, card and next bill
- Undo available for 24 hours with full credit
- **error:** Your card was declined. You’re still on Starter. Update your card to try again.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the confirmation heading; Tab reaches the receipt link and an Undo button, with large targets for tablet use.
  - Announced (A11Y-S1): 'You're on Team, charged £11.40 to card ending 2280' is announced politely; a declined card is announced assertively.
  - Errors (A11Y-E1): A review of amount, card and next bill comes before paying; a declined card message keeps the old plan, and undo is available for 24 hours with full credit.
  - Time limits (A11Y-W1): No time limit; the undo window of 24 hours is stated in text on the page.
  - Language (A11Y-L1): Write the amount, card ending and next bill date in full, and say 'undo for 24 hours' plainly.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The subscriber reaches Confirm.
  - Agent goal: Change the plan once, for the right amount.
  - Agent actions: Shows the new plan, today's charge, the card ending, and the next bill exactly, and marks what the AI assistant prepared. The subscriber confirms and does any bank check themselves; the AI assistant steps back and never sees card details or codes. The receipt shows the 24-hour undo with full credit.
  - Agent tone: Calm and precise.
  - Agent type: Vertical billing assistant; billing and payment services behind it.
  - Multi-agent handoff: AI assistant prepares → billing service → payment provider after the subscriber confirms.
  - Goal failure response: Full task failure (card declined): say the plan is unchanged and how to update the card. Partial completion (charged, plan not switched): say what happened at once and hand over. Never retry a charge silently.
  - Failure handover trigger: Any charge problem, a doubled charge, or the subscriber asks → billing support immediately, with the handover context package.
  - Data needs: Chosen plan, price preview, stored payment token.
  - Agent memory: Episodic: the change joins billing history.
  - Regulatory classification: Payments: bank authentication by the subscriber; audit log of what the AI assistant prepared and what the subscriber confirmed.

---

## Principles

1. Show the exact charge today and the next bill before confirming
2. Explain proration in plain words with the numbers
3. Downgrades never delete data without warning and a choice
4. Plan only changes after payment succeeds
5. Easy to reverse a mistaken change

## Do / Don't

**Do**
- Itemise credit and charge as separate lines
- Schedule downgrades for the end of the billing period by default
- Offer a short undo window

**Don't**
- Show only a per-month price when a larger amount is charged today
- Remove features immediately on downgrade without saying so
- Make downgrading harder to find than upgrading

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-P1: The price preview is a table with headers and totals read in order by screen readers.
- A11Y-L1: Amounts and dates use the person's locale format, and currency is written as well as symbolised.
- A11Y-T1: Tap targets are at least 48 × 48 px on tablet layouts.
- A11Y-S1: Confirmation and error messages are announced, and focus moves to their heading.
- A11Y-E3: The upgrade shows amount, card and next bill before confirming, and can be undone for 24 hours with full credit.
- A11Y-E1: Downgrade and card errors are named beside the field, and the choices made are kept.
- A11Y-R1: The comparison table reflows at 200% zoom and 320px without losing a column's meaning.
- A11Y-H1: A help link appears in the same place on every step.

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Proration in one sentence: “You get £17.60 credit for unused days on Starter, so today you pay £11.40.”
- Short sentences under 20 words for translation
- Downgrade copy names consequences: “3 staff lose access on 1 November. Their bookings stay.”

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- The AI assistant says it is AI and shows the usage numbers behind any plan it suggests; the subscriber chooses
- Every price the AI assistant explains comes from the billing system; it never works out its own figure
- No plan change and no removal of staff access happens until the subscriber sees today's charge, the next bill and what changes, and confirms
- The subscriber does any bank check themselves; the AI assistant never sees card details or codes
- A failed or doubled charge goes to billing support straight away with the handover context package, and the 24-hour undo is always shown

## Edge cases

- Upgrade and downgrade in the same cycle — net the credits and show one clear figure
- Annual plan changed to monthly — explain the refund or credit rule before confirming
- Usage already above the lower plan’s limit — block the downgrade with what to reduce first
- Tax rate or currency differs by business location — preview includes tax with the rate stated
- Payment requires bank authentication — plan unchanged until it completes; return to the preview if abandoned

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Account — business name, billing contact, tax details, location · relates to Subscription, Seat · personal data
- Plan — name, price, billing cycle, limits, features · relates to Subscription
- Subscription — current plan, renewal date, status, pending change, undo deadline · relates to Account, Plan, Invoice
- Seat — staff member, role, last active, access end date · relates to Account · personal data
- Usage — measure, amount, period · relates to Account
- Invoice — amount, credit applied, tax rate and amount, card ending, date · relates to Subscription · personal data

### Systems it touches

- Billing service — reads plans, subscription, proration rules; writes plan changes, invoices, credits · when down: No price is shown and nothing changes; the subscriber is told and can try again.
- Payment provider — reads authentication outcome; writes charges, refunds · when down: The plan stays as it is and the subscriber is told no charge was made.
- Usage service — reads usage by measure, staff activity · when down: Plans are shown without usage-based suggestions.
- AI assistant service — reads usage, plans, price preview; writes suggestions marked as made by the AI assistant · when down: Plan changes work fully by hand.

### Roles

- Account owner — change plan, choose which seats stay, confirm and pay, undo within 24 hours, ask for a person
- Staff member — use the product within their seat, see notice before their access ends
- Billing support — see plans, invoices and charges, correct charges, issue credits and refunds
- AI assistant — explain usage and prices, suggest a plan and seats with reasons, prepare a change for the owner to confirm, works at most in Advisory mode

### Default targets (the product confirms or replaces them)

- Price preview response time: 2 seconds (range 1–3 seconds)
- Plan change completion time: under 2 minutes (range 1–3 minutes)
- Undo window: 24 hours with full credit (range 24–72 hours)
- Billing availability: 99.9% (range 99.5–99.95%)
- Invoice records: the legal minimum for the jurisdiction (range set by tax law)

### Required inputs and configuration

- Plan catalogue with prices, limits and billing cycles
- Proration and credit rules, including annual-to-monthly changes
- Tax rates and invoice requirements by business location
- Payment provider with stored tokens and bank authentication
- Billing support contact route and hours

---

## Measures

| Measure | Target | How |
|---|---|---|
| Self-service plan changes | ≥ 95% | Changes completed without a billing contact |
| Reversed changes | < 2% | Plan changes undone within 7 days |
| Proration understood | ≥ 85% | Test users correctly explain today’s charge |
| Billing disputes | −50% | Disputes about plan-change charges vs baseline |

Research: Comprehension tests of the price preview with second-language readers; Billing support ticket analysis by reason; Usability tests of seasonal downgrade with small business owners.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.

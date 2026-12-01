---
name: rental-application-experience
description: "Experience skill: Applying to rent a home with fair, published criteria — the best-practice customer journey for a prospective tenant (26), relocating for work in Housing · lettings on Responsive web. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "customer"
  persona: "Prospective tenant (26), relocating for work"
  domain: "Housing · lettings"
  technology: "Responsive web"
  core: "1.6"
---

# Applying to rent a home with fair, published criteria

A prospective tenant sees the criteria before applying, adds references and consents to checks, and receives a decision with reasons.

**Outcome** — An applicant sees every criterion before paying or sharing data and receives a decision with stated reasons within 5 working days.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Advisory — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Lin, Prospective tenant (26), relocating for work

> “I don't mind being checked. I mind not knowing what you're checking or why I was turned down.”

Moving cities for a new hospital job; has no local rental history and a new employment contract.

**Goals**
- Know before applying whether she meets the criteria
- Show income through her new contract
- Get a fast, fair answer

**Pains**
- Hidden fees and vague criteria
- Being asked for a previous landlord she doesn't have
- Silence after sharing sensitive documents

**Behaviours**
- Applies to several homes in one week
- Applies on her phone between shifts
- Saves documents in one folder to reuse

**Access needs**
- Colour vision deficiency — status must not rely on colour

---

## Domain — Housing · lettings

- Publish all screening criteria (income ratio, checks, pets, occupancy) before the applicant provides data or pays anything
- Apply the same criteria to every applicant; never screen on protected characteristics under fair housing and equality law
- Show all fees and deposits up front and follow local limits on application fees and holding deposits
- Get explicit consent before credit, identity or reference checks, naming who runs each check
- If declined because of a check, give the reason and how to see or dispute the report (adverse action notice)

Vocabulary to use: `application`, `reference`, `guarantor`, `holding deposit`, `income ratio`, `adverse action notice`

## Technology — Responsive web

Inputs: Touch, Camera for document photos, Keyboard

- Reference requests sent by email with a secure single-use link
- Documents encrypted at rest and deleted 6 months after an unsuccessful decision
- Integrates with a credit-check provider only after recorded consent

---

## Journey (6 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Criteria** | See what is checked and what it costs before applying | `detail` | “To rent here, household income should be about 2.5× the rent: £3,000 a month” |
| 2 | **Your details** | Give household, income and move date | `form` | “When would you like to move in?” |
| 3 | **References** | Add people who can vouch for you | `form + chips` | “Who can we ask for a reference?” |
| 4 | **Checks consent** | Agree to the checks with full knowledge | `form` | “I agree to a credit check by Fairline Checks Ltd” |
| 5 | **Submit** | Send the application and know the timeline | `confirmation` | “Application sent. You'll have a decision by Wednesday 29 October” |
| 6 | **Decision** | Hear the outcome and the reasons | `inbox` | “We can't offer this home because the income criterion wasn't met. Here's how to ask about it” |

### 1. Criteria

- All criteria and fees on one screen
- Alternatives stated: guarantor, larger deposit where lawful
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the heading; criteria and fees are one list in reading order, with alternatives as a separate headed list, and Apply is the last control.
  - Announced (A11Y-S1): Title is the home name; "income about 2.5 times the rent, 3,000 pounds a month" is read in full, and fees are listed as text.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Write the rule in plain words, such as "3,000 pounds a month", and explain "guarantor" in one sentence.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The applicant opens a home's criteria or asks the AI assistant whether they qualify.
  - Agent goal: Help the applicant understand every criterion and cost before sharing data or paying.
  - Agent actions: Says it is an AI assistant that can explain criteria and help fill in the form, and that a person decides. Explains each criterion and fee as published and works out the income amount if asked, saying it is an indication only; it names lawful alternatives such as a guarantor.
  - Agent tone: Factual and even-handed.
  - Agent type: Vertical lettings assistant; single.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Ambiguous input: ask what the applicant wants to check. Constraint violation (asked about the other applicants or how to get ahead): say the same rules apply to everyone.
  - Failure handover trigger: The applicant thinks a criterion is unlawful or asks for a person: the letting team, with the handover context package.
  - Data needs: Published criteria, fees and deposits, tie-break rule.
  - Agent memory: Short-term.
  - Regulatory classification: Housing; AI interaction disclosed; no screening; fair housing and equality law apply.

### 2. Your details

- Ask only what the criteria use
- Accept an offer letter or contract as income evidence
- **error:** Enter a date after today
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the move-in date; the date field has a typed alternative to the picker, and the income evidence uploader is a native button.
  - Announced (A11Y-S1): Title "Your details" is read; each field reads its visible label, and a date error is announced assertively via the summary.
  - Errors (A11Y-E1): "Enter a date after today" is written in text beside the date field and linked to it, listed in a summary at the top; what was typed is kept.
  - Time limits (A11Y-W1): No time limit; progress is saved between visits.
  - Language (A11Y-L1): Ask for the date in a clear format, such as "day, month, year", and explain accepted income evidence in plain words.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The applicant starts the form or reuses details from an earlier application.
  - Agent goal: Collect only what the criteria use, without retyping.
  - Agent actions: Fills household, income and move date from the applicant's saved details or offer letter, each marked as filled by the AI assistant until accepted; the applicant checks and changes each. It never asks about family plans, religion, nationality or other protected characteristics.
  - Agent tone: Brisk and respectful.
  - Agent type: Vertical lettings assistant; document-reading service behind it.
  - Multi-agent handoff: AI assistant → document-reading service → suggested fields shown to the applicant.
  - Goal failure response: Low confidence reading an income document: leave the field empty and ask. Constraint violation (a field the criteria don't use): don't collect it. Goal drift (filled the wrong move date): follow what the applicant typed.
  - Failure handover trigger: The applicant disputes how income is counted, for example a housing benefit, or asks for a person: the letting team, with the handover context package.
  - Data needs: Applicant's saved details, income evidence, criteria fields.
  - Agent memory: Episodic: saved details reused across applications only with the applicant's choice, viewable and deletable.
  - Regulatory classification: Housing; personal and financial data; collect only what the criteria use; no protected characteristics.

### 3. References

- Offer reference types: previous landlord, employer, character
- Show each reference's status as it changes
- **empty:** No previous landlord? Add an employer or a guarantor instead
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the first reference type; types are chips as buttons, each reference shows a status as text, and Add person opens a labelled form.
  - Announced (A11Y-S1): Each reference reads its name, type and status in words, such as "waiting for reply", and status changes are announced politely.
  - Errors (A11Y-E1): A missing email is written in text beside the field and linked to it; typed details are kept. The empty state suggests an employer or guarantor.
  - Time limits (A11Y-W1): Reference links are single-use and expire; the date is stated and the person is told at least 20 seconds, or a day, before, with a resend button.
  - Language (A11Y-L1): Say "reference" with an example, and describe each status in plain words alongside its icon.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The applicant adds references.
  - Agent goal: Get suitable referees added and responding.
  - Agent actions: Suggests reference types that fit (an employer or guarantor if there's no previous landlord); the applicant picks each referee and confirms before any request is sent. Shows each reference's status and drafts one reminder for the applicant to send.
  - Agent tone: Encouraging and practical.
  - Agent type: Vertical lettings assistant; reference service.
  - Multi-agent handoff: AI assistant → the applicant confirms → reference service sends a secure single-use link.
  - Goal failure response: Data unavailable (referee email bounced): say so and ask for another address. Partial completion (one reference back): show which are done. A referee never replies after one reminder: suggest swapping the referee.
  - Failure handover trigger: References block the decision past the stated date: the letting team, with the handover context package.
  - Data needs: Referee names and emails, reference status.
  - Agent memory: Short-term: this application's references.
  - Regulatory classification: Housing; referees' personal data used only for this reference.

### 4. Checks consent

- Each check named with provider and what it shows
- Consent is a separate, unticked choice
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the first check; each check is named with its provider and what it shows, and consent is a separate unticked checkbox for each.
  - Announced (A11Y-S1): Title "Checks consent" is read; each checkbox reads its full text, and the unticked state is announced.
  - Errors (A11Y-E1): Missing consent is named in text beside the checkbox and linked to it; other answers are kept, and consent can be withdrawn later.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Say what each check shows in plain words, and avoid the term "soft search" without explanation.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The applicant reaches the checks consent step.
  - Agent goal: Make sure the applicant understands each check before they choose.
  - Agent actions: Explains who runs each check and what it shows; the applicant ticks each consent themselves, and the AI assistant steps back and never ticks, records or sees identity documents for the checks. Says consent can be withdrawn later.
  - Agent tone: Neutral and clear; no pressure.
  - Agent type: Vertical lettings assistant; single.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Constraint violation (asked to consent for them): say only the applicant can. Ambiguous input: explain the check again with an example.
  - Failure handover trigger: The applicant is unsure about a check or asks for a person: the letting team, with the handover context package.
  - Data needs: Check names, providers and what each shows.
  - Agent memory: Short-term.
  - Regulatory classification: Explicit consent required before credit, identity or reference checks; data protection law applies.

### 5. Submit

- Restate fee paid, references pending and decision date
- Explain how to withdraw
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the "Application sent" heading; fee paid, references pending and the decision date follow, then Withdraw as a normal button.
  - Announced (A11Y-S1): "Application sent, decision by Wednesday 29 October" is read as the heading, and the fee is read in pounds in full.
  - Errors (A11Y-E1): Submit shows a review of details, fee and consent first; Withdraw shows a confirm step and says what is deleted.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): State the decision date and fee in full, and explain how to withdraw in a short sentence.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: All sections are done and the applicant moves to submit.
  - Agent goal: Send exactly the application the applicant intends, with the timeline clear.
  - Agent actions: Shows details, fee, references pending, consents and decision date, highlighting anything still marked as filled by the AI assistant; the applicant submits themselves. Says a person applies the published criteria, any fee is paid by the applicant, and how to withdraw.
  - Agent tone: Plain and steady.
  - Agent type: Vertical lettings assistant; lettings application system.
  - Multi-agent handoff: AI assistant prepares the summary → the applicant submits → lettings application system starts the checks.
  - Goal failure response: Constraint violation (unaccepted fields): ask the applicant to accept or change them. Full task failure (system down): don't submit, keep the draft, say so. Constraint violation (home let to someone else): stop, explain any refund, delete data on request.
  - Failure handover trigger: Submit fails twice or a fee problem occurs: the letting team immediately, with the handover context package, because money is involved.
  - Data needs: Application, fee, consents, decision date.
  - Agent memory: Episodic: the application joins the applicant's history.
  - Regulatory classification: Tenancy decision is a significant decision: the applicant is told before any automated check affects it; a person decides; audit record kept.

### 6. Decision

- Declines state the criterion not met and how to dispute
- Approvals give next steps and deadlines
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the decision heading; the reason, how to dispute and next steps follow in reading order.
  - Announced (A11Y-S1): The decision is read as the heading with the criterion not met; a dispute form's confirmation is announced politely.
  - Errors (A11Y-E1): A dispute form shows its errors in text beside the field, linked and summarised, keeping what was typed.
  - Time limits (A11Y-W1): Approval deadlines are stated as full dates, with a reminder sent well before.
  - Language (A11Y-L1): Name the criterion not met in plain words, and avoid legal or credit terms without a short explanation.

---

## Principles

1. Criteria visible before data or money
2. Same rules for every applicant, applied the same way
3. Consent before every check
4. Every decision comes with a reason
5. Keep and delete data on a published schedule

## Do / Don't

**Do**
- Show the income ratio as an actual amount
- Offer alternatives to a landlord reference
- Tell the applicant when each reference responds

**Don't**
- Ask about family plans, religion or nationality beyond legal right-to-rent checks
- Charge a fee before showing criteria
- Decline without a reason

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-C2: Reference status is shown with text labels and icons, not colour alone
- A11Y-N1: Consent checkboxes are separate, labelled with visible text, and unticked by default
- A11Y-K1: Document upload works by keyboard and screen reader, and dates have a typed alternative
- A11Y-E1: Focus moves to the first error and a linked error summary lists each one, keeping what was typed
- A11Y-E3: Submit shows a review of details, fee and consent first, and withdrawal is available with a confirm step
- A11Y-L1: Criteria, fees and decisions are written in plain words with amounts and dates in full
- A11Y-H1: Help and contact details sit in the same place on every step

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Name every party: “Fairline Checks Ltd will see your credit file”
- Give money as amounts: “Holding deposit: £230, returned if…”
- Decisions are factual and respectful: “The income criterion wasn't met” not “You failed”

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- The AI assistant says it is an AI assistant, that it can explain criteria and help fill in the form, and that it takes no part in screening or deciding
- A person applies the published criteria and decides every application; AI screening of tenants is high-risk under the EU AI Act and is not used for the decision
- Anything the AI assistant fills in is marked until the applicant accepts it, and it never asks about protected characteristics
- Consent to each check is given by the applicant themselves; nothing is submitted until they see the exact details, fee and consents and confirm
- A decline names the criterion not met, how to see or dispute any report, and how to ask a person to review it; withdrawal is one confirmed action

## Edge cases

- Reference never replies — remind once, then let the applicant swap the referee
- Two applicants meet criteria — published tie-break rule (e.g. first complete application) applied and stated
- Applicant uses a housing voucher or benefit — treat as income where the law requires
- Applicant disputes a credit report — pause decision and explain how to correct it
- Home let to someone else mid-application — stop, refund any lawful fee, delete data on request

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Applicant — name, contact details, move date, income, income evidence · relates to Application, Reference · personal data
- Home — address, rent, published criteria, fees and deposits, tie-break rule · relates to Application
- Application — reference, household size, status, submitted date, decision date, filled by AI assistant flags · relates to Applicant, Home, Check consent, Decision · personal data
- Reference — type, referee name, referee email, status, response · relates to Application · personal data
- Check consent — check type, provider, consent given, date, withdrawn date · relates to Application · personal data
- Decision — outcome, criterion not met, decided by, date, dispute route · relates to Application · personal data
- Guarantor — name, contact details, income evidence · relates to Application · personal data

### Systems it touches

- Lettings application system — reads criteria, application status, decision; writes application, withdrawal · when down: The draft is kept; submission waits and the applicant is told.
- Reference request service — reads reference status; writes reference requests, reminders · when down: Requests are queued and the decision date moves; the applicant is told.
- Credit and identity check provider — reads check results; writes check requests after consent · when down: The decision waits; the applicant is told the new date.
- Payment service — reads fee status; writes application fee, refunds · when down: No fee is taken and the application is not submitted until it is back.
- Document store — reads income evidence; writes uploaded documents, scheduled deletion · when down: Uploads pause; other sections can be completed.

### Roles

- Applicant — view criteria, fill and accept details, add referees, give or withdraw consent, submit, withdraw and dispute
- Letting decision-maker — apply the published criteria, decide applications, give reasons, review disputes
- Referee or guarantor — respond to a reference request
- AI assistant — explain criteria and fees, fill details from the applicant's documents, marked until accepted, suggest reference types, explain decisions and draft disputes for the applicant to send, hand over to a person, works at most in Advisory mode

### Default targets (the product confirms or replaces them)

- AI assistant response time: under 3 seconds (range 1–5 seconds)
- Decision time: 5 working days (range 2–10 working days)
- Reference reminder: one reminder after 3 working days (range 2–5 working days)
- Document deletion after an unsuccessful decision: 6 months (range the legal maximum for the jurisdiction or less)
- Application fee and holding deposit: the legal limit for the jurisdiction (range set by law)

### Required inputs and configuration

- Published screening criteria per home
- Fees, deposits and local legal limits
- Check providers and what each shows
- Tie-break rule
- Adverse action notice and dispute route
- Accepted income evidence including benefits where the law requires
- Retention and deletion schedule

---

## Measures

| Measure | Target | How |
|---|---|---|
| Criteria viewed before applying | 100% | Applications where criteria screen was shown first |
| Decision time | ≤ 5 working days | Median, submit → decision |
| Declines with reasons | 100% | Decline notices that name the criterion |
| Applicant trust | ≥ 80% | Post-decision question “The process was fair”, including declined applicants |

Research: Interviews with renters who have thin or no rental history; Fair housing legal review of criteria and decline copy; Usability test of reference and consent steps on phones.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.

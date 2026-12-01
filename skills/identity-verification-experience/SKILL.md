---
name: identity-verification-experience
description: "Experience skill: Verifying identity with a document and selfie for a regulated service — the best-practice customer journey for a graduate (26), opening an account with a new savings provider; deaf in Regulated identity checks (KYC / AML) on Mobile app and mobile web, with a desktop-to-phone handoff. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "customer"
  persona: "Graduate (26), opening an account with a new savings provider; deaf"
  domain: "Regulated identity checks (KYC / AML)"
  technology: "Mobile app and mobile web, with a desktop-to-phone handoff"
  core: "1.6"
---

# Verifying identity with a document and selfie for a regulated service

A customer opening an account with a regulated service photographs an identity document and takes a selfie, understands why and how the data is used, and gets a clear decision or a human alternative.

**Outcome** — At least 80% of genuine customers are verified automatically within five minutes, every rejection offers a human route, and no biometric data is kept longer than stated.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Assistive — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Aroha, Graduate (26), opening an account with a new savings provider; deaf

> “I'm happy to prove who I am. I just want to know who sees my passport and what happens if the camera won't work.”

Recently moved country; her document is from abroad and her proof of address is new. Uses a mid-range phone in a dim flat.

**Goals**
- Open the account in one sitting
- Know her document and face data are protected
- Have an option if automatic checks fail

**Pains**
- Camera screens with spoken instructions only
- Rejections with no reason
- Being asked to phone a helpline she can't hear

**Behaviours**
- Reads captions and on-screen text
- Researches a provider before giving documents
- Retries a few times before giving up

**Access needs**
- Deaf — needs visual instructions and non-phone support (chat, email, text relay)
- Low light at home

---

## Domain — Regulated identity checks (KYC / AML)

- Identity checks are required by anti-money-laundering rules before the account can be used; say so plainly at the start
- Biometric data is special-category data (GDPR Article 9): get explicit consent, state the purpose, processor and retention, and offer a non-biometric alternative
- Delete selfie and liveness images once the check completes, within a stated period, keeping only the result and audit record
- A person can ask for a human review of an automated rejection (GDPR Article 22)
- Never tell a customer they were flagged on a sanctions or fraud list; give a neutral outcome and next step

Vocabulary to use: `identity check`, `photo ID`, `selfie`, `liveness check`, `manual review`, `proof of address`

## Technology — Mobile app and mobile web, with a desktop-to-phone handoff

Inputs: Rear and front camera, Touch, File upload as fallback

- Capture works in low light with guidance; auto-capture with a manual shutter option
- Images encrypted on device before upload
- Supports documents from many countries, including non-Latin scripts

---

## Journey (5 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Why** | Understand why ID is needed and how data is handled | `onboarding` | “We're required by law to check your identity. Your selfie is deleted within 30 days.” |
| 2 | **Document** | Photograph a valid identity document | `progress` | “Place your passport photo page inside the frame” |
| 3 | **Selfie** | Take a selfie for the liveness check | `progress` | “Look at the camera and slowly turn your head when you see the arrow” |
| 4 | **Checking** | Wait for a decision with a clear expectation | `progress` | “Usually under 2 minutes. You can close the app — we'll notify you.” |
| 5 | **Outcome** | Know the result and the next step | `confirmation` | “You're verified. Your account is ready.” |

### 1. Why

- Purpose, data kept, who checks it and for how long, in five lines
- Explicit consent checkbox for biometric processing, with an alternative
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the heading; the five lines are a list, consent is a native checkbox that is unticked, and a non-camera route is a link before Continue. Switch access reaches every control.
  - Announced (A11Y-S1): Title "Why we check your identity" is read; the checkbox reads its full purpose and the alternative route is announced in order.
  - Errors (A11Y-E1): If consent is missing, the message is text beside the checkbox and linked to it; nothing else is lost.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Say "biometric" once with its meaning, and state the 30-day deletion in full words.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The person reaches the identity check or asks why it is needed.
  - Agent goal: Help the person understand why the check is needed and how their data is used.
  - Agent actions: Says it is an AI assistant that can explain the check, and that it does not see documents or selfies. Answers questions about purpose, who checks the data, retention and the 30-day selfie deletion, in text. Shows the non-camera alternative. The person ticks consent themselves; the AI assistant never ticks it.
  - Agent tone: Plain, honest and calm.
  - Agent type: Vertical identity-check assistant; single.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Ambiguous input ("is this safe?"): answer what is kept, by whom and for how long. Constraint violation (asked to skip the check): explain it is required by law and offer the alternative route.
  - Failure handover trigger: The person declines biometric consent or asks for a person: the manual review route or support by chat, email or text relay, with the handover context package.
  - Data needs: Purpose statement, data retention schedule, processor names held by the product, alternative routes.
  - Agent memory: Short-term only.
  - Regulatory classification: Data protection: explicit consent for special-category biometric data; AI interaction disclosed.

### 2. Document

- Visual frame and text guidance; no audio-only cues
- Show a preview and let them retake
- **error:** Too much glare on the photo. Tilt the passport slightly and try again.
- **loading:** Checking the photo is clear…
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the instruction text; auto-capture runs, but a manual shutter button is always reachable in tab order and by switch access, with a preview and Retake after.
  - Announced (A11Y-S1): Guidance is read from a polite live region, such as "Move the passport up", and the result is read; failures are announced assertively with no sound-only cues.
  - Errors (A11Y-E1): A failed photo is explained in text beside the preview, such as glare, and Retake keeps the same document type chosen.
  - Time limits (A11Y-W1): No time limit to start; if auto-capture waits, it tells the person and the shutter button stays available.
  - Language (A11Y-L1): Name the document and the photo page in plain words and avoid terms such as "MRZ".
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The person asks which document to use or capture keeps failing.
  - Agent goal: Help the person choose a valid document and get past capture problems.
  - Agent actions: Answers which documents are accepted, including documents from abroad and non-Latin scripts. Offers upload or a manual review route after failed attempts. The person photographs the document themselves; the AI assistant never sees the image.
  - Agent tone: Encouraging; one short instruction at a time.
  - Agent type: Vertical identity-check assistant; single.
  - Multi-agent handoff: None for the AI assistant; the document service checks the image.
  - Goal failure response: Data unavailable (document type not supported): route to manual review with upload, not a dead end. Ambiguous input (name differs after marriage): ask for the name on the document and accept a supporting document.
  - Failure handover trigger: Capture fails three times, or the person asks: support by chat, email or text relay with the handover context package, immediately because identity is involved.
  - Data needs: Accepted document list, capture status only.
  - Agent memory: Short-term.
  - Regulatory classification: Anti-money-laundering identity checks; no document images reach the AI assistant.

### 3. Selfie

- Instructions as on-screen text and icons, with vibration as a cue
- Tips for light and glasses; no time limit to start
- **error:** We couldn't see your face clearly. Move closer to a light and try again.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the instruction text; a Start button is the first control, a manual alternative to head-turn prompts is offered, and a vibration with on-screen text marks each cue.
  - Announced (A11Y-S1): Instructions are read from a polite live region and every cue is also text and an arrow icon with a label; errors are assertive.
  - Errors (A11Y-E1): A failed selfie is explained in text with a suggested fix and Try again; nothing already captured is lost.
  - Time limits (A11Y-W1): No time limit to start; once started, a pause option and a restart are offered.
  - Language (A11Y-L1): Describe turning the head in short sentences with a picture alternative, and avoid the word "liveness".

### 4. Checking

- Say how long it usually takes
- Allow leaving the app; notify when done
- **loading:** Checking your details…
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the heading and stays; Leave and notify me is a native button, and the page needs no input.
  - Announced (A11Y-S1): "Checking your details" is announced politely once, then the result is announced politely; a delay is stated in text.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): The check usually takes under 2 minutes; the person can leave and is notified, so nothing times out.
  - Language (A11Y-L1): Say "usually under 2 minutes" in words, and say how they will be notified.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The check is running, or the person asks how long it will take.
  - Agent goal: Set a clear expectation while the person waits.
  - Agent actions: Says it usually takes under 2 minutes, that they can close the app, and how they will be told. Answers questions in text.
  - Agent tone: Calm and brief.
  - Agent type: Vertical identity-check assistant; single.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Data unavailable (the check is slower than usual): say so, give a new time and confirm they will be notified.
  - Failure handover trigger: The check passes its time limit: manual review, and the person is told the new time.
  - Data needs: Check status.
  - Agent memory: Short-term.
  - Regulatory classification: Minimal risk for status information.

### 5. Outcome

- Verified: go straight to the account
- Not verified: plain reason category, retry and a human review option by chat or email
- **error:** We couldn't verify your document automatically. A specialist will review it within 1 working day.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the outcome heading; the next action is a single button, and a human review by chat or email is a link in tab order.
  - Announced (A11Y-S1): "You're verified" or "We couldn't verify your document" is read as the heading, with the reason and review time announced politely.
  - Errors (A11Y-E1): A failed check gives a plain reason category in text, with Retry and Review by chat or email; the earlier uploads are kept.
  - Time limits (A11Y-W1): The specialist review takes up to 1 working day; the person is told and notified, with no action needed.
  - Language (A11Y-L1): Give the reason in a plain category and say "1 working day" in full.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The result is returned.
  - Agent goal: Make the result and next step clear, with a human route.
  - Agent actions: On success, takes the person straight to the account. Otherwise gives the plain reason category, a retry and a review by a person by chat or email, with the review time. Never reveals screening details.
  - Agent tone: Respectful and neutral; never blames.
  - Agent type: Vertical identity-check assistant; single.
  - Multi-agent handoff: AI assistant reads the outcome from the verification service.
  - Goal failure response: Constraint violation (asked why a fraud or sanctions hold happened): give a neutral next step only. Low confidence result from the check: it has already gone to a trained reviewer; say so and give the time.
  - Failure handover trigger: Rejection, low confidence, facial difference or religious covering, or the person asks: a trained reviewer immediately with the handover context package.
  - Data needs: Outcome, reason category, review time.
  - Agent memory: Episodic: the outcome, for follow-up questions.
  - Regulatory classification: The check itself is one-to-one biometric verification, which the EU AI Act excludes from high-risk biometric identification. It is still a decision with legal effect: automated-decision safeguards (human review) and anti-money-laundering tipping-off rules apply.

---

## Principles

1. Explain the legal reason and data use before the camera opens
2. Guidance is visual and textual, never audio only
3. Every automated rejection has a human route
4. Collect the minimum and delete biometrics on schedule
5. Outcomes are neutral and never reveal screening details

## Do / Don't

**Do**
- Offer a phone handoff via a code when the person starts on desktop
- Accept a range of document types and countries
- Offer support by chat, email and text relay, not phone alone

**Don't**
- Store selfies after the check is complete
- Show a raw rejection code or blame the person
- Make the camera the only way to proceed

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-S1: Camera guidance is shown as text and announced through a polite live region for screen reader users
- A11Y-C2: No information is given by sound alone; haptic and visual cues accompany every capture prompt
- A11Y-T1: The manual shutter button is at least 48 by 48px and works as an alternative to auto-capture
- A11Y-K1: A non-camera route, such as upload or a video-assisted or in-person check, is offered, and every control works by switch access and keyboard
- A11Y-E1: Failed captures are explained in text with a fix, and earlier uploads are kept
- A11Y-H1: Help by chat, email or text relay sits in the same place on every step
- A11Y-L1: Consent text names each use of biometric data in plain sentences with an alternative

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Say why first: “We're required by law to check your identity before you can save with us”
- Retry guidance is specific: “Too much glare — tilt the passport slightly”
- Neutral outcome wording: “We need to check a few more details” rather than “Failed”

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- The AI assistant says it is AI, and that it does not see documents or selfies, before the person starts
- Consent to biometric processing is given by the person alone, with a non-biometric alternative shown before the camera opens
- Document and selfie capture are done by the person; the AI assistant takes no part and never receives the images
- Every automated rejection or low-confidence result is reviewed by a trained person, and the person can ask for human review by chat, email or text relay
- Outcomes are neutral: the AI assistant never reveals a fraud or sanctions match, and gives a reason category and a next step
- All AI assistant help is in text, never audio only

## Edge cases

- Document from a country the system can't read — route to manual review with upload, not a dead end
- Name on document differs from the application (e.g. after marriage, transliteration) — ask for the document name and accept a supporting document
- Facial difference, prosthetic or religious covering — offer an alternative check with a trained reviewer in private
- Possible fraud or sanctions match — show a neutral pending message and escalate internally; do not disclose the reason
- Person under the minimum age — stop and explain the age requirement plainly; delete the captured data

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Person — name, date of birth, nationality, contact preference (chat, email, text relay) · relates to Verification · personal data
- Consent — biometric consent given, date, alternative chosen · relates to Verification · personal data
- Identity document — type, issuing country, image, extracted name and date of birth, expiry · relates to Verification · personal data
- Selfie and liveness capture — images, liveness result, face match result, delete by date · relates to Verification · personal data
- Verification — outcome, reason category, automated or by a person, reviewer, date · relates to Person, Review case · personal data
- Review case — reason, requested by, reviewer, outcome, due by · relates to Verification · personal data
- Audit record — what happened, when, by whom or which system, data deleted on · relates to Verification · personal data

### Systems it touches

- Document verification service — reads document images; writes document result, extracted fields · when down: Offer upload for manual review and tell the person the review time.
- Liveness and face-match service — reads selfie images, document photo; writes liveness and match results · when down: Offer the non-biometric or video-assisted route.
- Fraud and sanctions screening — reads identity details; writes screening result · when down: Show a neutral pending message with a time; nothing is approved until screening completes.
- Case management for manual review — reads checks and images; writes review outcomes · when down: Queue the case and keep the promised review time; tell the person if it slips.
- Device handoff service; writes handoff codes · when down: Let the person continue on the device they are using with upload.
- Notification service; writes outcome messages · when down: Show the outcome in the app; retry messages.

### Roles

- Person being verified — give or refuse biometric consent, capture their own document and selfie, choose a non-biometric route, ask for human review by chat, email or text relay
- Trained reviewer — review rejections, low-confidence results and alternative checks, decide the outcome with a recorded reason
- Financial crime analyst — review screening matches without telling the person the reason
- Compliance officer — run and review bias tests each quarter, set accepted documents
- Data protection officer — set retention and deletion, audit biometric deletion
- AI assistant — explain the check and data use, help choose a document, explain status and outcomes, route to a person, works at most in Assistive mode; never sees images

### Default targets (the product confirms or replaces them)

- AI assistant reply time: Under 3 seconds (range 1–5 seconds)
- Automated decision: Under 2 minutes (range Up to 5 minutes)
- Manual review: 1 working day (range Same day to 2 working days)
- Selfie and liveness image deletion: Within 30 days of the check (range Immediately to 30 days, as stated to the person)
- Service availability: 99.9% (range 99.5–99.95%)
- Verification result and audit record kept: The legal minimum for the jurisdiction (range Set by anti-money-laundering law)

### Required inputs and configuration

- Legal reason for the check, in plain words
- Accepted documents and countries
- Biometric consent wording and processor
- Retention and deletion schedule
- Non-biometric and in-person alternatives
- Manual review time
- Support routes (chat, email, text relay)
- Bias test plan and pass-rate threshold

---

## Measures

| Measure | Target | How |
|---|---|---|
| Automatic pass rate | ≥ 80% | Genuine applicants verified without review |
| Time to decision | < 5 min | Median, start → outcome, automatic route |
| Pass-rate gap | < 3 points | Difference across demographic and document groups in bias tests |
| Biometric deletion | 100% within 30 days | Audit of storage against retention schedule |

Research: Usability sessions with deaf, blind and low-vision participants using their own phones; Bias and accuracy testing across demographics and document types; Compliance and data-protection review (DPIA) of the full flow.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.

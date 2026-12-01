---
name: telehealth-visit-experience
description: "Experience skill: Joining a video consultation as a patient — the best-practice customer journey for a patient (34), hard of hearing in Healthcare · telehealth on Mobile and desktop web (no install), with native app optional. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "customer"
  persona: "Patient (34), hard of hearing"
  domain: "Healthcare · telehealth"
  technology: "Mobile and desktop web (no install), with native app optional"
  core: "1.6"
---

# Joining a video consultation as a patient

A patient checks their device, waits in a clear virtual waiting room, talks to a clinician with captions available, and leaves knowing exactly what happens next.

**Outcome** — A patient joins their video visit on time with working audio and video at least 95% of the time, and leaves with a written summary and next steps within one hour.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Advisory — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Greta, Patient (34), hard of hearing

> “If I can't follow what the doctor says, the appointment is wasted. Give me captions and the plan in writing.”

Works rotating shifts at a distribution centre; books video visits for a long-term skin condition so she doesn't lose a half day of pay.

**Goals**
- Join from her phone on a break without installing anything
- Follow everything the clinician says
- Get the treatment plan and prescription in writing

**Pains**
- Audio-only instructions she can't hear clearly
- Not knowing whether she is in the right queue or forgotten
- Links that expire or ask for a password she never set

**Behaviours**
- Joins from a parked car or a quiet break room
- Uses live captions on every call
- Screenshots important information

**Access needs**
- Hard of hearing — live captions and text chat
- Lip-reading — clinician video must stay on and well lit
- Uses hearing aids paired by Bluetooth

---

## Domain — Healthcare · telehealth

- Confirm patient identity (name and date of birth) at the start of every visit before any clinical discussion
- Confirm the patient's current location; clinicians may only consult where they are licensed, and location is needed for emergency services
- Health data is special-category (GDPR) / PHI (HIPAA): video is not recorded unless the patient gives explicit, separate consent
- Video service must use end-to-end or transport encryption and a signed business associate / processor agreement
- Urgent symptoms reported in pre-visit questions route to emergency guidance, not the waiting room

Vocabulary to use: `video visit`, `waiting room`, `clinician`, `visit summary`, `follow-up`, `consent to record`

## Technology — Mobile and desktop web (no install), with native app optional

Inputs: Camera and microphone, Touch and keyboard, Text chat during the call, Screen reader

- Works on 3G-class connections with automatic drop to audio-only
- Browser permissions requested only on the device-check step
- Join link is single-use, tied to the appointment and expires 2 hours after the slot

---

## Journey (5 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Pre-visit check** | Answer a few questions and confirm details before the day | `form` | “Is anything worse since you booked?” |
| 2 | **Device test** | Check camera, microphone and connection before joining | `progress` | “We need your camera and microphone so the clinician can see and hear you” |
| 3 | **Waiting room** | Know you are in the queue and roughly how long the wait is | `progress` | “Dr Okafor is running about 8 minutes late. You can stay here or we'll text you” |
| 4 | **Visit** | Talk with the clinician and follow everything said | `detail` | “Turn on captions” |
| 5 | **Follow-up** | Leave with the plan, prescriptions and next appointment in writing | `confirmation` | “Your visit summary is ready” |

### 1. Pre-visit check

- Ask only what the clinician will use, max 6 questions
- Urgent-symptom answers show emergency guidance immediately
- **error:** Keep all answers; say which question needs attention and why
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the first question; Tab follows the questions in order, up to 6, and answers are native radios or text fields.
  - Announced (A11Y-S1): Page title is Pre-visit check; emergency guidance is announced assertively as soon as an urgent answer is chosen, and progress is polite.
  - Errors (A11Y-E1): The question needing attention is named in text beside it with why, linked from a summary; all answers are kept.
  - Time limits (A11Y-W1): No time limit; answers are saved so the form can be finished later.
  - Language (A11Y-L1): Ask in plain words, such as 'Is anything worse?', and explain why each question is asked.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The patient opens the pre-visit questions before the day.
  - Agent goal: Help the patient answer the clinician's questions and spot anything urgent.
  - Agent actions: Says it is an AI assistant that can explain the questions and help with set-up, and that it can't give medical advice. Explains questions when asked; the patient answers every one, and any urgent-symptom answer shows emergency guidance at once.
  - Agent tone: Calm and plain; explains why before asking.
  - Agent type: Vertical telehealth assistant; single.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Ambiguous input (unclear whether something is worse): ask the patient to describe it in their own words for the clinician. Constraint violation (asks what a symptom means): say it can't advise and that the clinician will see the answer.
  - Failure handover trigger: Urgent symptoms, or the patient asks for a person: emergency guidance and the clinical team immediately, with the handover context package.
  - Data needs: Pre-visit questions, urgent-symptom rules, appointment details.
  - Agent memory: Short-term: answers until submitted to the clinical record.
  - Regulatory classification: Health data, special-category under data protection law; AI interaction disclosed; no clinical advice.

### 2. Device test

- Request permissions here, with a plain reason first
- Offer audio-only and phone fallback if a check fails
- **error:** Your microphone is blocked. Here's how to allow it in your browser
- **loading:** Checking your connection…
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the permission explanation; Allow camera and microphone is a button after the reason, and the audio-only option is the next stop.
  - Announced (A11Y-S1): 'Checking your connection' is a polite status; each check passes or fails in text, and a blocked microphone is announced assertively.
  - Errors (A11Y-E1): The blocked microphone is named in text with steps for the browser; audio-only and phone fallback are offered and settings are kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Give the reason for each permission in one sentence and avoid terms such as 'bandwidth'.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The patient opens the device test.
  - Agent goal: Get camera, microphone and connection working before the clinician's time starts.
  - Agent actions: Explains why each permission is needed; the patient grants access in the browser themselves. Runs the checks and suggests fixes step by step, and recommends audio-only or the phone fallback if a check still fails; the patient chooses.
  - Agent tone: Patient and practical; never blames the patient.
  - Agent type: Vertical telehealth assistant; single.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Constraint violation (microphone blocked): give browser steps; never try to change settings itself. Data unavailable (connection too weak): recommend audio-only. Full task failure: offer the phone fallback.
  - Failure handover trigger: Checks fail after two tries or the patient is stuck: the clinic's support line, with the handover context package, so the clinician can call instead.
  - Data needs: Device check results, connection quality.
  - Agent memory: Short-term: this device's results.
  - Regulatory classification: Minimal risk for device checks; permissions are granted by the patient.

### 3. Waiting room

- Show position or expected wait, updated at least every minute
- Text the patient if the clinician is running more than 10 minutes late
- **loading:** Connecting you to the waiting room…
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the waiting heading; Leave the queue and Text me are buttons, and nothing grabs focus when the wait updates.
  - Announced (A11Y-S1): Wait updates are polite and at most once a minute, such as 'about 8 minutes late'; the heading is read first.
  - Errors (A11Y-E1): No input beyond choosing to stay or be texted; the choice is kept and can be changed.
  - Time limits (A11Y-W1): The wait time updates every minute; a message warns before the room closes, at least 20 seconds ahead, and the person can stay or be texted.
  - Language (A11Y-L1): Say 'about 8 minutes late' and write times in full; explain the text option in one line.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The patient enters the waiting room.
  - Agent goal: Make sure the patient knows they are in the queue and how long the wait is.
  - Agent actions: Shows the expected wait and updates it at least every minute, and offers a text when the clinician is ready; the patient chooses to stay or be texted. If the patient types an urgent symptom in chat it shows emergency guidance and alerts staff.
  - Agent tone: Reassuring and brief.
  - Agent type: Vertical telehealth assistant; waiting-room service behind it.
  - Multi-agent handoff: Waiting-room service → AI assistant → notification service if the patient chose a text.
  - Goal failure response: Data unavailable (queue status lost): say so and confirm the patient is still in the queue with staff. Ambiguous input in chat: ask one question or pass it to staff.
  - Failure handover trigger: Urgent symptoms, a wait past the clinic's limit, or the patient asks for a person: staff immediately, with the handover context package.
  - Data needs: Queue position, clinician status, patient's text preference.
  - Agent memory: Short-term.
  - Regulatory classification: Health context; urgent symptoms alert a person at once.

### 4. Visit

- Captions toggle and chat visible without opening a menu
- Identity and location confirmed in the first minute
- **error:** Connection lost. Rejoining… If this fails, Dr Okafor will call 07700 900123
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the captions button; the call controls follow in order: mute, camera, captions, chat, leave, and the clinician's video stays on.
  - Announced (A11Y-S1): Captions are on by default if the profile asks, and 'Captions on' is a polite status; connection loss is assertive.
  - Errors (A11Y-E1): Leave asks for confirmation so it cannot be pressed by accident; a lost connection says Dr Okafor will call and the chat stays.
  - Time limits (A11Y-W1): No time limit for the visit; a warning appears at least 20 seconds before any session limit with a button to extend.
  - Language (A11Y-L1): Use 'captions' and 'chat' with the phone number written in full as 07700 900123.

### 5. Follow-up

- Summary written in plain language within one hour
- Prescription and referral status shown with what happens next
- **empty:** Summary not ready yet — we'll notify you when Dr Okafor signs it off
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the summary heading; Tab reaches the plan, prescriptions and the next appointment in order.
  - Announced (A11Y-S1): 'Your visit summary is ready' is announced politely; prescription and referral statuses are read in text.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Write the plan in plain language, explain medicine names, and give dates in full.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The clinician has signed the visit summary, or the patient asks about next steps.
  - Agent goal: Help the patient understand the written plan and what happens next.
  - Agent actions: Explains the signed summary in plain words, where each prescription or referral is and how to book a follow-up; it works only from what the clinician signed and nothing unsigned reaches the patient. Clinical questions go to the clinician.
  - Agent tone: Clear and warm.
  - Agent type: Vertical telehealth assistant; a separate clinician-side drafting tool prepares summaries for the clinician to edit and sign.
  - Multi-agent handoff: Clinician-side drafting tool → clinician edits and signs → AI assistant explains the signed summary to the patient.
  - Goal failure response: Data unavailable (summary not signed yet): say it isn't ready and that the patient will be told when it is. Constraint violation (asks whether to change a dose): say it can't advise and offer to message the clinician.
  - Failure handover trigger: A clinical question, a worsening symptom or the patient asks for a person: the clinician or clinical team immediately, with the handover context package; urgent symptoms get emergency guidance first.
  - Data needs: Signed visit summary, prescription and referral status, follow-up slots.
  - Agent memory: Episodic: the visit joins the patient's history, viewable by them.
  - Regulatory classification: Health data; clinical content comes only from the signed summary; no medical advice.

---

## Principles

1. Test the device before the clinician's time is used
2. Never leave a patient in a silent queue
3. Spoken information is always also available as text
4. Fail over to audio or phone rather than end the visit
5. The patient ends with a written plan

## Do / Don't

**Do**
- Show the expected wait and update it
- Offer captions and chat on every visit
- Keep a phone fallback number on screen during the call

**Don't**
- Ask for permissions on page load
- Record the visit without separate explicit consent
- Require an account password to join a single visit

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-P1: Meets WCAG 2.2 AA; captions are on by default when the patient's profile requests them.
- A11Y-K1: Call controls are at least 48×48px and reachable by keyboard in a logical order: mute, camera, captions, chat, leave.
- A11Y-S1: Waiting-room updates are announced through a polite live region, at most once a minute, not every second.
- A11Y-E3: The Leave button needs confirmation so it cannot be pressed by accident.
- A11Y-E1: Questions that need attention are named beside the field and listed in a summary, and all answers are kept.
- A11Y-C2: Urgent guidance and connection states use text and icons, never colour alone, and do not rely on audio.
- A11Y-W1: Any waiting-room or session time limit is warned at least 20 seconds before and can be extended.
- A11Y-H1: A help link and a phone fallback appear in the same place on every step.

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Name the clinician and the time: “Dr Okafor will see you at 14:20”
- Explain why before asking: “We need your camera so the clinician can see your skin”
- Never blame the patient for technical problems: “The connection dropped” not “You lost connection”

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- The AI assistant says it is an AI assistant, that it helps with set-up, waiting and the written plan, and that it never gives medical advice
- Any urgent symptom in a pre-visit answer or the waiting-room chat shows emergency guidance and alerts staff immediately
- The patient grants camera and microphone access, confirms identity and location, and gives any consent to record themselves; the AI assistant never does these for them
- The AI assistant takes no part in the consultation; captions are labelled as machine-generated and can be flagged
- After the visit the AI assistant explains only the clinician-signed summary; clinical questions go to the clinician, and a request for a person is handed over immediately

## Edge cases

- Patient joins from a different country — pause, explain the clinician can't consult there, offer to rebook
- Patient reports chest pain in the waiting room chat — show emergency guidance and alert staff
- Clinician's connection fails — patient is told within 60 seconds and offered a call-back
- Someone else answers on the patient's device — clinician confirms identity before continuing
- Interpreter needed — add a third participant with patient consent

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Patient — name, date of birth, contact details, caption preference, current location for the visit · relates to Appointment, Visit summary · personal data
- Appointment — date and time, clinician, single-use join link, link expiry · relates to Patient, Pre-visit answers, Visit · personal data
- Pre-visit answers — question, answer, urgent flag · relates to Appointment · personal data
- Device check — camera, microphone, connection quality, fallback chosen · relates to Appointment
- Visit — identity confirmed, location confirmed, recording consent, duration, mode (video, audio, phone) · relates to Appointment · personal data
- Visit summary — plan, prescriptions, referrals, follow-up, signed by, signed date · relates to Visit, Patient · personal data

### Systems it touches

- Clinical appointment system — reads appointment, clinician, join link; writes pre-visit answers, waiting status · when down: The clinic calls the patient at the appointment time.
- Video consultation service — reads device checks, connection status; writes call state · when down: The visit drops to audio-only, then to the clinician calling the patient's phone.
- Electronic health record — reads signed visit summary; writes pre-visit answers, summary · when down: The summary is sent when the record is back; the patient is told it is delayed.
- Live captioning service — reads call audio; writes machine-generated captions · when down: Text chat stays available and the clinician is told captions are down.
- Notification service — reads queue and summary status; writes texts and app messages · when down: The waiting room shows status on screen and staff phone if needed.

### Roles

- Patient — answer pre-visit questions, grant device permissions, confirm identity and location, consent or refuse recording, read the summary
- Clinician — run the consultation, confirm identity and location, edit and sign the summary, answer clinical questions
- Clinic staff — manage the waiting room, respond to urgent alerts, rebook or call back
- Interpreter — join the visit with the patient's consent
- AI assistant — explain questions and set-up, run device checks and suggest fixes, show wait updates, explain the signed summary, hand over to a person, works at most in Advisory mode

### Default targets (the product confirms or replaces them)

- AI assistant response time: under 2 seconds (range 1–3 seconds)
- Urgent symptom alert to staff: immediately (range no delay allowed)
- Waiting-room update: at least every minute (range 30–60 seconds)
- Patient told of a clinician connection failure: within 60 seconds (range 30–60 seconds)
- Signed summary available: within 1 hour (range 1–24 hours)
- Clinical record retention: the legal minimum for the jurisdiction (range set by law)

### Required inputs and configuration

- Pre-visit questions and urgent-symptom rules agreed by clinical safety
- Emergency guidance for the patient's location
- Clinician licensing locations
- Phone fallback number per appointment
- Caption and chat settings
- Recording consent wording
- Summary templates and sign-off rules

---

## Measures

| Measure | Target | How |
|---|---|---|
| Joined on time | ≥ 95% | Patients in waiting room by slot start / all visits |
| Visits completed by video | ≥ 90% | Visits not switched to phone or rebooked for tech reasons |
| Summary delivered | < 1 hr | Median from visit end to summary sent |
| Patient understood the plan | ≥ 90% | Post-visit question “I know what happens next” |

Research: Remote usability tests on patients' own phones and connections; Sessions with deaf and hard-of-hearing participants on captions and chat; Clinical safety review of pre-visit triage questions.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.

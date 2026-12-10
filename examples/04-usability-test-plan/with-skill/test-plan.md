# Usability Test Plan: Acme Projects Sign-up Page (`index.html`)

**Goal:** Before launch, find out where real people get stuck, hesitate, or misunderstand something on the sign-up page, and fix the worst of those problems.

**What this is not:** a survey about whether people *like* the page, or a study that gives statistically reliable numbers. We watch a handful of people try to sign up, write down what goes wrong, and fix the most serious problems first. Five people will show us more problems than we can fix in three weeks.

**Cost:** close to zero. Volunteers, a video-call tool we already have, and a small thank-you.

---

## 1. Timeline (launch is ~3 weeks out)

Today is Thu 10 Dec 2026. Launch is around Thu 31 Dec, and the holidays will make recruiting harder, so **start recruiting today**.

| When | What | Who |
|---|---|---|
| **Thu 10 – Fri 11 Dec** | Recruit participants (§3). Host the page at a URL participants can open (§4). Choose the facilitator and note-taker. | Whole team |
| **Mon 14 Dec** | **Pilot session** with a colleague who hasn't seen the page. Fix any problems with the script or setup, not the page. | Facilitator |
| **Tue 15 Dec (morning)** | **Round 1:** 4 sessions of 30 min, with 15-min breaks. Same-day debrief over lunch (§8). | Facilitator, note-taker, as many observers as possible |
| **Wed 16 – Fri 18 Dec** | Fix the top problems from the debrief. | Owners from the debrief |
| **Mon 21 Dec (morning)** | **Round 2:** 3 sessions with *new* people, to check that the fixes worked and didn't break anything else. Debrief at lunch. | Same as Round 1 |
| **Tue 22 – Wed 23 Dec** | Last fixes (small ones only). | Owners |
| **Thu 24 Dec onward** | Freeze. Ship. | — |
| **After launch** | Keep testing on a fixed slot (e.g. 3 people on the third Thursday of every month). Watch sign-up completion in analytics. | — |

If Round 2 can't happen, Round 1 is still worth far more than no test. Don't cancel a round because the "perfect" participants weren't found (§3).

---

## 2. Roles

Nobody needs prior experience. Read this plan and the script, and do the pilot.

- **Facilitator (1):** sits with the participant (or runs the call). Reads the script word for word, gives the tasks, and otherwise stays quiet. Pick the most patient, calm listener on the team. **Not** the person who designed or built the page, because it's too hard for them not to help.
- **Note-taker (1):** writes down what happens, with timestamps, on the observation sheet (Appendix C). Doesn't speak to the participant.
- **Observers (everyone else):** watch live from another room or on a muted call, with cameras off. Invite designers, engineers, the PM, marketing, and managers. Seeing a real person struggle convinces people faster than any report. Observers never talk to the participant. They send questions to the facilitator in a private chat, to ask at the end.

---

## 3. Participants

**How many:** 4 in Round 1 and 3 in Round 2, all different people. Recruit 1–2 extra people, because someone always cancels.

**Who:** people who could plausibly sign up for a project-management tool: anyone who works with others on projects (office workers, team leads, freelancers, agency staff, small-business owners). Aim for a mix:

- At least **2 people on a phone** per round. On screens narrower than 960 px, the page hides the left panel ("14-day free trial", features, quote), and the plan cards stack, so phone users get a noticeably different page.
- At least **1 person who works alone or has no company email** (freelancer, student, someone between jobs). The form asks for *Work email*, *Company*, and *Team size*, all required.
- At least **1 person who isn't very tech-savvy.**
- Some variety in age is welcome.

**Who not to use:** anyone who has worked on this product or seen the page, and ideally nobody from our company. Friends and family of the team are fine, and so are friends of friends. Recruit loosely: if someone isn't a perfect match, test them anyway. When they struggle, ask in the debrief: *"Would our real users have this problem too?"*

**Where to find them for free:** personal and LinkedIn networks ("I need 30 minutes of your time to try a web page; there are no right or wrong answers"), local co-working spaces, existing customers of other products, or partners' staff.

**Thank-you:** if there's any discretionary money, a $20–30 gift card each (~$200 total) is the best spend in this plan: it gets more people to say yes and to actually show up. If there's none, send a handwritten thank-you, take them out for coffee or lunch, or make a small donation in their name. Send a calendar invite with the call link, plus a reminder the day before.

---

## 4. Setup

### The page
- Host `index.html` at a URL participants can open on their own device (a staging server or any static hosting). Check it on a laptop **and** a phone.
- The page currently **fakes the sign-up request**: no account is created and no email is sent. That's fine for this test. Tasks end at the "Check your inbox" screen, and the facilitator says so (see the script).
- The fake backend has two built-in triggers we use:
  - The email `taken@example.com` makes the page answer "An account with this email already exists" (Task 3).
  - Going offline makes it show the network error. We **don't** test that with participants; check it yourselves.
- Reload the page between participants so it starts clean.

### Remote sessions (recommended: free and easy to recruit for)
- Use the video tool the team already has (Zoom, Meet, Teams). The participant opens the URL on their own device and **shares their screen**.
- For phone participants, the simplest option is joining the call from the phone and sharing the phone's screen. Taps aren't visible that way, so the note-taker should listen closely for think-aloud. If someone can join from a laptop *and* point its webcam at the phone they're using, that's even better, because observers can see fingers and taps.
- Record screen and audio, **only with consent** (Appendix A).

### In-person sessions (if easier)
- Use a quiet room with the participant's own phone or a clean laptop. Share the screen to a second room for observers. A cheap document camera or a phone on a stand pointed at the participant's phone works for mobile.

### Privacy
- Tell participants to **make up a new password** rather than use a real one. The *Show* button and the recording could expose it.
- They may use a real or a made-up name, email, and company. Nothing is sent anywhere, but they don't have to share real details.
- Store recordings in a team-only folder and delete them after the post-launch round.

---

## 5. What we want to learn

These are **questions**, not conclusions. During sessions we only record what people actually do and say. In the debrief we only discuss problems someone was observed having.

1. **Can people complete sign-up without help?** Where do they slow down, go back, or hit errors?
2. **Do they understand the plan they end up with?** Pro is selected by default. Do people notice there's a choice? Do they understand what "14-day free trial" means for them, what happens after 14 days, and that "$12 / user / mo" means per person?
3. **Do people without a company or work email know what to do** with *Work email*, *Company*, and *Team size*?
4. **Password:** are the requirements clear? Does the strength meter ("Fair", "Good") make people change a password that's already acceptable?
5. **Errors:** when they submit with something missing or wrong (often the terms checkbox), do they see what's wrong and fix it? If the email is already registered, do they know what to do next?
6. **Phone number (optional):** do they fill it in? Does it worry anyone?
7. **After submitting:** do they understand they need to open their email to finish?
8. **Phone vs. laptop:** do phone users miss anything that laptop users see (e.g. the free-trial and no-credit-card messages)?

---

## 6. Session structure (30 minutes)

The sign-up page is short, so sessions are 30 minutes, not the usual hour.

| Min | Part |
|---|---|
| 0–4 | Welcome and consent (script below) |
| 4–6 | Background questions |
| 6–9 | First look at the page (no typing or clicking yet) |
| 9–22 | Tasks 1–3 |
| 22–27 | Follow-up questions (only now, never during tasks) |
| 27–30 | Wrap-up and thank-you |
| *break* | **Each observer writes their top 3 problems** (Appendix D) before the next session |

---

## 7. Facilitator script

Read it **word for word**. The wording is deliberately neutral, and reading it keeps every session the same.

### 7.1 Welcome (~4 min)

> Hi, [name]. Thanks so much for helping us today. My name is ___, and I'm going to walk you through this session.
>
> I'll read from a script so I say the same thing to everyone.
>
> We're asking people to try a web page we're working on, to see whether it works the way it should. The session will take about half an hour.
>
> First, the most important thing: we're testing the *page*, not you. You can't do anything wrong here. If something is confusing, that's exactly what we need to know, because it means we need to fix it.
>
> As you go, please **think out loud**: say what you're looking at, what you're trying to do, and what you're thinking. That's the most useful thing you can do for us.
>
> Please be completely honest. You won't hurt anyone's feelings, because we want to improve this.
>
> If you have questions while you're working, go ahead and ask them, but I may not answer right away. We want to see how people manage on their own. I'll answer any questions at the end.
>
> If you need a break at any time, just say so.
>
> A few colleagues are watching so they can learn from this session. They can't interrupt.
>
> With your permission, we'll record the screen and what you say. The recording is only for our team, to help us improve the page. *[Get consent: Appendix A.]*
>
> One practical thing: this is a test version, so nothing you type is really sent anywhere and no account is created. When you're asked to make a password, **please make up a new one**, not one you really use. You can use your real details or made-up ones, whichever you prefer.
>
> Do you have any questions before we start?

### 7.2 Background questions (~2 min)

Listen; don't evaluate. These are warm-ups.

> - What do you do for work?
> - How do you and the people you work with keep track of projects or tasks today?
> - Have you signed up for any work apps or online tools recently? Which ones?

### 7.3 First look (~3 min)

*[Have them open the URL.]*

> Please look at this page and tell me what you make of it. What is it, who is it for, and what can you do here? You can scroll around, but please don't type or click anything yet.

*Follow-up only if they don't mention it:*

> If you were to use this, what do you think it would cost you?

### 7.4 Tasks (~13 min)

Read each task aloud **and** paste it in the chat (remote) or hand it over on a card (in person). Don't use words that appear on the page. For example, say "get started", not "Create account", "plan", or "trial".

**Task 1: Sign up the way you really would**

> Imagine your team has decided to try Acme Projects to organize your work. You've been asked to get things set up. Go ahead and do whatever you'd do to get started, using details that fit your real situation. Please remember to make up a new password.

*Ends when:* they reach the "Check your inbox" screen, they say they're done, or they're clearly stuck and frustrated (more than about 3 minutes with no progress).

*When they reach the "Check your inbox" screen:*

> Thanks. If this were real, what would you expect to happen next?

*Then:*

> In this test version no email is actually sent, so we'll stop that task here.

**Task 2: Look back at what you chose**

> Without going back to the form, tell me, in your own words, what you've just signed up for. What will you be paying, if anything, and when?

*Don't confirm or correct their answer. Write it down word for word.* (The note-taker compares it with the plan shown on the success screen.)

**Task 3: An address that's already in use**

*[Reload the page.]*

> Now imagine you're trying to get started again, but this time use the email address **taken@example.com**. Everything else can be whatever you like. Again, please make up a password.

*Ends when:* they decide what to do once the page responds, or they get stuck.

*Then:*

> What would you do now?

### 7.5 What to say during tasks

**Only these prompts:**

- "What are you thinking?"
- "What are you looking at?"
- "What are you trying to do?"
- "What did you expect to happen?"
- *(when asked for help)* "What would you do if I weren't here?"
- *(when they ask "Is this right?")* "What do you think?"

**Never:**

- Point at the screen, or hint at where to look ("Maybe check the bottom?").
- Explain the page ("That's the plan selector…").
- Say "Good", "Right", or "Perfect". Say "OK" or "Mm-hm" instead.
- Ask leading questions ("Was that confusing?" or "Did you notice the trial?"). Ask "How did that go?" instead.
- Defend the design.

**When to stop a task:** they finish it, they get really frustrated, or we're no longer learning anything new by watching. Saying "Thanks, that's really helpful. Let's move on." is fine.

### 7.6 Follow-up questions (~5 min, only after all tasks)

Ask about specific moments you saw, plus questions the observers sent in. Use neutral wording:

> - Earlier, when you [paused on / went back to / said "hmm" at] ___, what was going through your mind?
> - Was there anything on the page you weren't sure about?
> - Was there anything you expected to see that wasn't there?
> - Is there anything you'd have wanted to know before getting started?
> - *(If they didn't notice the plan choice)*: There were a few options on that page. What did you make of them? *(Ask this only at this point, never during tasks.)*

If they suggest a new feature, ask *"How would that work for you?"* and write it down. Don't promise anything.

### 7.7 Wrap-up (~3 min)

> That's everything. Thank you, this was really useful. Do you have any questions for me now?
>
> *[Answer their questions; explain anything they got stuck on if they want to know.]*
>
> *[Give the thank-you and say how it will be delivered.]* Thanks again, and have a great day.

---

## 8. Same-day debrief (~1 hour, over lunch)

Hold it right after the last session of each round while it's fresh. Invite everyone who watched. Bring the observers' top-3 sheets (Appendix D).

**Ground rule: we discuss only problems someone was seen having today.** No "I think users might…", no redesign debates, and no blaming participants ("they just didn't read it"). If someone missed it, it wasn't visible enough.

1. **Collect (15 min, no discussion).** Go around the room. Each person reads their top problems, and the scribe writes them on a whiteboard or in a shared doc. When someone else saw the same problem, add a ✓ instead of a duplicate entry.
2. **Pick the top 10 (5 min).** Start with the problems that have the most ✓s. Use a quick show of hands if needed.
3. **Rank 1–10 (10 min).** Order them from most to least serious. Use this scale:
   - **Blocker:** someone couldn't finish signing up, or signed up for something they didn't intend to (e.g. didn't realize they had chosen a paid trial).
   - **Major:** slowed several people a lot or caused errors they recovered from.
   - **Minor:** brief hesitation, quick recovery.
   - Not a problem: people went the wrong way but noticed right away, recovered alone, and weren't bothered. Leave these alone.
4. **Plan fixes (25 min).** Start at #1. For each problem:
   - Name the likely cause: **people don't get what it is or what it means**, **the words they look for aren't there**, or **too much is going on, so they miss it**.
   - Sketch the *smallest* fix that would make it stop being a serious problem. **Try removing or simplifying something before adding help text or tips.**
   - Assign an owner.
   - **Stop when the fix capacity before the next round is full.** Fixing #1–#3 properly beats half-fixing #1–#10.
5. **Quick wins list.** Separately, list small changes one person can make in under an hour (a word change, spacing) without anyone's approval.

The output is the **ordered fix list** (Appendix E). No long report is needed. Optionally, a 2–3 minute clip of the worst moment is the best way to share results with anyone who didn't attend.

---

## 9. Round 2: checking the fixes

- Use the same script and tasks with **new** participants.
- Before the sessions, remind observers what was changed and what problem each change was meant to solve.
- In the debrief, first check every fix: **did the problem go away? Did the fix cause a new one?** Then run the usual top-10 process.
- Anything left after Round 2 goes on the post-launch list for the first monthly session.

---

## 10. After launch (free, ongoing)

- **Keep a fixed monthly slot** (e.g. the third Thursday morning, 3 participants, debrief at lunch). A slot on the calendar is what keeps testing happening.
- **Measure** with analytics we likely already have: page views → "Create account" clicks → successful sign-ups → confirmed emails. Also track which validation errors fire most often and which plan people end up on. The numbers tell you *where* people drop off, and the monthly sessions tell you *why*.

---

## Appendix A: Consent form (keep it short)

> **Acme Projects: website feedback session**
>
> I agree to take part in a session to try a web page under development.
>
> - I understand the session is about testing the page, not me.
> - I agree that my screen and voice may be **recorded**. The recording will only be seen by the Acme Projects team, used only to improve the product, and deleted by [date, e.g. 31 Mar 2027].
> - I understand that others from the team may be watching live.
> - I can stop at any time, for any reason, and still receive the thank-you.
> - I won't enter real passwords or sensitive personal information.
>
> Name: ____________ Date: ________ ☐ I agree (remote: say "I agree" on the recording)

## Appendix B: Session checklist (facilitator)

**Day before:** send a reminder with the link and time · test the URL on a laptop and a phone · test the recording · prepare the task cards or chat snippets.

**Before each session:** open a fresh tab and reload the page · start the observer stream with observers muted · have the script open · have a timer ready.

**After each session:** stop the recording · give observers 5 min for their top 3 · reload the page · reset the timer.

## Appendix C: Observation sheet (note-taker, one per participant)

```
Participant: P__   Device: laptop / phone   Date:      Round: 1 / 2
Background (job, how they track work today):

First look: what they said the page is / who it's for / what it costs:

TASK 1: Sign up
  Completed?  yes / with difficulty / no      Approx. time: __ min
  Plan selected:            Changed default?  yes / no
  Fields they hesitated on or got errors on:
  Password: changes made, comments about strength meter:
  Phone filled?  yes / no   Comments:
  Error summary appeared?  yes / no   Fields listed:      Recovered how:
  Expected next step after "Check your inbox" (their words):

TASK 2: What did you sign up for (their exact words):
  Matches what they selected?  yes / partly / no

TASK 3: Existing email
  Noticed the message?  yes / no   What they decided to do:

Timestamped notes (what they did / said, quote where possible):
  mm:ss  ...
  mm:ss  ...

Follow-up answers:
```

## Appendix D: Observer "Top 3" sheet (fill in after each session)

```
Observer:            Participant: P__

The 3 most serious problems I SAW in this session
(what happened and where; not a solution, not a guess):

1.

2.

3.
```

## Appendix E: Debrief output: ordered fix list

| # | Problem observed (who) | ✓ | Severity | Likely cause | Smallest fix | Owner | Done by |
|---|---|---|---|---|---|---|---|
| 1 | | | | concept / words / noise | | | |
| 2 | | | | | | | |
| 3 | | | | | | | |
| … | | | | | | | |

**Quick wins (< 1 hour, no approval needed):**

-
-

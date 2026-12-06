# Usability Test Plan: Acme Projects Sign-up Page

**What we're testing:** `index.html`, the new sign-up page (launch in about 3 weeks)
**Budget:** none. Everything below can be done with a laptop, a phone, a video-call tool and your colleagues' time.
**Experience needed:** none. This plan is written for a team running its first test. Follow it step by step and read the script out loud word for word.

---

## 1. What this test is (and what it isn't)

We'll watch a few people, **one at a time**, try to sign up using the page while they say what they're thinking. Then we fix the worst problems we saw.

- **It is** a way to find where people get confused, hesitate, or make mistakes on *this* page, with *this* wording.
- **It is not** a survey, a focus group, or a vote on whether people like the product or would pay for it. We don't ask "Do you like it?" and we don't count percentages. Four people is plenty to find the serious problems. You'll see more problems in one morning than you can fix before launch.
- **The output** is a short ranked list of fixes with an owner for each. There's no long report.

### What we want to learn

1. Can people sign up without help, and how long does it take?
2. Do they pick the plan they meant to pick, and do they understand what they signed up for (trial vs. free, price, what happens when the trial ends)?
3. Do they understand every field, especially **Workspace name**, and do the error messages help them recover?
4. Do they know what to do next on the "Check your inbox" screen?
5. Does the page work as well on a phone? The phone layout is quite different: the left-hand panel with the perks and the "No credit card required" line is hidden.

---

## 2. Timeline (3 weeks to launch)

Two rounds: one to find problems, one to check that the fixes worked. The dates assume launch is around Dec 21–26. Move them if your date is different, and keep the gaps between steps.

| When | What | Who |
|---|---|---|
| **Mon Dec 7 – Tue Dec 8** | Pick the facilitator. Start recruiting right away (Section 4). Host the page (Section 5). Print the sheets in Section 10. | Whole team |
| **Wed Dec 9** | **Pilot run** with a teammate who hasn't seen the page. Practise the script and check the recording and screen sharing. Fix the plan, not the page. | Facilitator + 1 observer |
| **Thu Dec 10 (morning)** | **Round 1:** 4 sessions of 30 minutes each (3 on a laptop, 1 on a phone) | Facilitator, observers |
| **Thu Dec 10 (lunch)** | **Debrief** (Section 9). Leave with a ranked fix list. | Everyone who watched |
| **Fri Dec 11 – Wed Dec 16** | Make the fixes from the list | Owners |
| **Thu Dec 17 (morning)** | **Round 2:** 3–4 *new* people, same tasks, on the fixed page | Same |
| **Thu Dec 17 (lunch)** | Debrief: did the fixes work? Anything new and serious? | Same |
| **Fri Dec 18 → launch** | Only small, low-risk fixes. Freeze the page. | Owners |

> Recruit **now**. December holidays make scheduling harder every week. If you can't get 4 people, test with 2 or 3. **Never cancel a round because the recruits aren't perfect.**

After launch, keep going: one morning a month with 3 people (or 2 people every two weeks) on whatever you're building next.

---

## 3. Roles

| Role | Who | Job |
|---|---|---|
| **Facilitator** (1) | Someone patient and calm who listens well. Preferably **not** the person who designed or built the page, because it's hard to stay quiet while someone struggles with your own work. | Reads the script, gives tasks, keeps the participant talking, **doesn't help**. |
| **Observers** (as many as possible) | Designers, developers, PM, marketing, and especially managers and decision-makers | Watch from another room or on the video call with mic and camera **off**. Take notes. Write their Top 3 problems after each session. |
| **Note-taker** (1, optional) | One of the observers | Writes a timestamped log of what happened (Section 10, sheet B). |
| **Recruiter / host** (1) | Anyone | Books participants, sends reminders, greets them, handles the thank-you gift. |

Observers never interrupt and never talk to the participant during the session. They send questions to the facilitator in writing (chat or a note) for the probing part at the end.

---

## 4. Recruiting participants (with no budget)

**How many:** 4 per round (3 minimum). Use **different people** in round 2.

**Who:** people who might plausibly sign up for a project-management tool, meaning they coordinate work with others (team leads, freelancers, office managers, students running group projects, small-business owners). Be relaxed about this. Most serious sign-up problems are ones *anyone* would hit, so 1 out of 4 people from outside the target group is fine, and even useful.

**Who to exclude:** anyone who worked on this page or has seen it, and people on the product team.

**Where to find people for free:**
- Colleagues in **other departments** (sales, finance, HR, support). Support staff are great because they know where real customers get stuck.
- Friends and family of the team who fit the loose profile above
- Existing customers, beta users or a waitlist, if you have them
- A post in a local community, a coworking space, or a professional group you belong to

**Thank-you:** offer something even without a budget: a coffee or lunch, a small gift card paid out of pocket, company swag, or a donation. It shows respect for their time and reduces no-shows.

**Device mix:** at least **1 phone session per round**. If you have analytics showing most of your traffic is mobile, make it 2.

**Recruiting message template:**

> Hi! We're building a new sign-up page for a work tool and would love 30 minutes of your time on [date]. You'd try using the page while telling us what you think. There's no preparation and no right or wrong answers. We're testing the page, not you. [In person at ___ / Over video call]. As a thank-you we'll [___]. Would any of these times work? [9:00 / 9:45 / 10:30 / 11:15]

**One day before:** send a reminder with the time, place or link, and a phone number to call if they're running late.

---

## 5. Logistics and setup

### Hosting the page
The page has to load from a URL the participant can open (or on the facilitator's laptop for in-person sessions):
- **In person:** open `index.html` from the facilitator's laptop. For the phone session, serve the folder on the local network (for example `python3 -m http.server 8000`, then open `http://<laptop-ip>:8000` on the phone) or host it internally.
- **Remote:** put it on an internal or unlisted staging URL. Don't share the link outside the test.

### Things to know about the prototype (tell observers)
- **Submitting doesn't send anything.** The page fakes a 1-second "Creating account…" delay and then shows "Check your inbox". **No email arrives.** If a participant goes to check their email, let them try, then say: *"In this test version the email won't arrive. What would you expect it to say?"*
- Nothing typed is stored or sent anywhere, but the screen **is recorded**. Ask participants to **make up a password** rather than use one they really use, because the "Show" button reveals it on the recording. A real or made-up name and email are both fine.
- **Reload the page between participants** so the form starts empty and **Pro** is selected again, as it would be at launch.

### Rooms and equipment
| Item | Notes |
|---|---|
| Quiet room for the participant | Facilitator sits next to them, slightly behind |
| Separate room for observers *or* a video call | Share the participant's screen live. Observers keep their mics muted. |
| Laptop with a normal mouse | Use a regular browser window at a normal size, not full-screen dev tools |
| Phone (participant's own if possible) | For the phone session, point a second phone or webcam **at the screen** from above so observers can see taps and fingers. Plain screen-mirroring hides them. |
| Recording | The video tool's built-in recording, or OBS (free). Screen plus audio is enough. |
| Printed script (Section 7), consent forms, observer sheets (Section 10) | |
| Water, snacks for observers | Seriously, it helps attendance |

### Remote sessions
Remote works fine. Participant joins a video call, opens the staging URL, and shares their screen. The facilitator follows the same script. For remote phone sessions, ask them to join the call from a laptop and hold the phone up to the laptop camera, or skip phone testing remotely and do it in person.

---

## 6. Session plan (30 minutes)

| Min | Part | Purpose |
|---|---|---|
| 0–4 | Welcome and consent | Put them at ease; explain think-aloud |
| 4–6 | Background questions | Warm up; see how comfortable they are online |
| 6–9 | First look (no clicking) | Do they understand what the page and product are? |
| 9–22 | Tasks 1–3 | The main event |
| 22–27 | Follow-up questions (probing) | Ask about what we saw, plus observers' questions |
| 27–30 | Wrap-up | Thank, give the gift, show out |
| +10 | **Break** | Observers write their Top 3. Reset the page. |

Book sessions about 45 minutes apart (for example 9:00, 9:45, 10:30, 11:15) and debrief at 12:00.

---

## 7. Facilitator script (read it word for word)

> Text in quotes is read aloud. *Italics* are instructions for you.

### Welcome (≈4 min)

"Hi, [name]. Thanks so much for coming. I'm [your name], and I'll be guiding you through this session. I'm going to read from a script so I tell everyone the same thing.

We're working on a web page and we'd like to see how people actually use it. The session takes about half an hour.

The first thing I want to make clear: **we're testing the page, not you.** You can't do anything wrong here. If something is confusing, that's exactly what we need to find out, and it's the page's fault, not yours.

As you go, please **think out loud**: tell me what you're looking at, what you're trying to do, and what you're thinking. That's the most helpful thing you can do for us.

Please be completely honest. I didn't design this page, so you won't hurt my feelings, and honest reactions are what help us improve it.

If you have questions while you're working, go ahead and ask, but I may not answer right away. We want to see how people manage on their own. I'll be happy to answer anything at the end.

You can take a break at any time. Just say so.

Some of my colleagues are watching from another room [/ on the call] so they can learn from this too. With your permission, we'll record the screen and our voices. The recording is only used by our team to improve the page. Could you sign this form? *(Hand over the consent form, Section 10A.)*

One more thing: when you're asked to create a password today, **please make one up**. Don't use a password you really use.

Any questions before we start?"

### Background questions (≈2 min)

*Listen, nod, don't judge. These are just for warming up.*

"What do you do for work?"
"Roughly how much time do you spend online in a day, for work and otherwise?"
"Do you work on projects with other people? How do you keep track of who's doing what?"
"Have you signed up for any work tools or apps recently? Which ones?"

### First look (≈3 min)

*Page is loaded but untouched. On the phone, hand it over now.*

"I'm going to show you a page. **Please don't click on anything yet.** Just look around, scroll if you want, and tell me what you make of it. Whose page is this? What is it for? What could you do here? What would you do first?"

*Let them talk. Neutral prompts only: "Anything else?" / "What makes you say that?"*

### Tasks (≈13 min)

*Read each task, then hand them a printed card with the same text. After that, stay quiet apart from neutral prompts.*

**Allowed prompts (use only these):**
- "What are you thinking?"
- "What are you looking at?"
- "What are you trying to do?"
- "What would you expect to happen?"

**If they ask you for help:** "What would you do if I weren't here?"
**If they ask "Is this right?":** "What do you think?"

**Stop the task when:** (a) they finish, (b) they're clearly frustrated, or (c) they're stuck and nobody is learning anything new. Then say: *"That's really helpful. Let's move on."* Never say "you got it wrong."

---

**Task 1: Sign up**

> "Imagine your team has decided to try Acme Projects to organise a real project you're working on, or one you've worked on recently. Please get your team set up on it, choosing whatever options make sense for you. Use any name and email you like, and remember to make up the password. Tell me when you think you're done."

*Don't mention plans, trials, workspace, or any field name. Let them choose. Silently note:*
- *Which plan they ended up with. Did they notice Pro was already selected? Did they choose on purpose?*
- *What they typed in **Workspace name**, and whether they hesitated*
- *Whether they filled in or skipped **Team size***
- *Any errors they hit, whether the message helped, and how long recovery took*
- *How they reacted to the password strength label*
- *Whether they read the Terms checkbox or ticked it automatically*
- *What they said when they saw "Check your inbox"*
- *Total time from first click to the success screen*

---

**Task 2: Fix a mistake**

*Only after they reach the "Check your inbox" screen.*

> "Let's say you just realised you typed your email address wrong. Please sort that out."

*Note: do they find "use a different email"? How long does it take? Are they surprised that the password field is now empty?*

---

**Task 3: Find the cost**

> "Your manager [or business partner] asks: 'How much will this cost us once we're actually using it?' Using only this page, work out what you'd tell them. Say your answer out loud."

*Let them pick their own team size. Note: what answer they give, whether they understand "per user", and what they think happens after the free trial. Don't confirm or correct the answer.*

---

### Follow-up questions (≈5 min)

*Only now may you ask about specific things. Start general, then ask about moments you saw. Ask the observers' written questions too.*

"Overall, how did that go for you?"
"Was there any moment where you weren't sure what to do?" *(Then refer to specific moments: "I noticed you paused at ___. What was going through your mind?")*
"Which plan did you end up on? Was that what you intended?"
"What do you think happens after the 14 days?" *(only if the trial came up)*
"What did 'Workspace name' mean to you?"
"What do you expect to happen next, after this screen?"
*(Then observers' questions)*

*If they suggest a new feature, ask: "How would that work for you?" Don't promise anything.*

### Wrap-up (≈3 min)

"That's everything. This was really helpful, thank you. Do you have any questions for me now?" *(Answer what they asked earlier.)*
"Here's [the thank-you]. [Host] will show you out."

*Stop the recording. Reload the page. Observers fill in their Top 3 sheet **before** they talk to each other.*

---

## 8. What observers should watch for

These are **hunches from reviewing the page, not facts**. The test exists to confirm or rule them out. The facilitator must **never** steer participants toward them.

| Area | Possible problem | Why we suspect it |
|---|---|---|
| Plan choice | People end up on a **Pro trial** without choosing it, or feel pushed | Pro is preselected and the button says "Start free Pro trial" |
| Trial clarity | People don't know what happens after 14 days (charged? downgraded?) | The page says "No card needed" but doesn't say what happens when the trial ends |
| Price | People misread "$12 / user / mo" as a flat $12 | Per-user pricing is easy to skim past |
| Workspace name | Confusion over what a workspace is, or whether to use a personal or company name | Product-specific term; the hint is small grey text |
| Password | A valid password shows "Fair" and people keep changing it | The strength meter grades beyond the actual rules |
| Phone | "No credit card required", the perks and the testimonial are hidden; the form is long | The phone layout hides the left-hand panel |
| Success screen | People don't realise they still need to confirm by email | The next step is only in the body text |
| Fixing the email | People can't find "use a different email", or are annoyed at retyping the password | It's a small link, and the password field is cleared |
| Errors | Error summary at the top ("2 fields need attention") isn't enough to find the fields | Errors are shown per field, but people may scan the top first |

**When someone struggles, ask which of three things went wrong:**
1. **They didn't get the concept.** They misunderstood what something is (for example, what a "workspace" is, or what "trial" means here).
2. **The words they wanted weren't there.** We used different words from theirs, or left out what they needed (for example, what happens after the trial).
3. **Too much going on.** The answer was on screen but they missed it. The fix is usually to remove clutter around it or make it stand out more, *not* to add more text.

And ask: *"Would our real users have this problem, or only someone who doesn't know what our users know?"*

---

## 9. Same-day debrief (over lunch, about 60 minutes)

Do it **the same day**, while memories are fresh. The rule is to **fix the most serious problems first.**

**Step 1: Collect (15 min, no discussion).** Go around the room. Each person reads their Top 3 problems from each session. Write each problem once on a whiteboard and add a check mark ✓ every time someone else says "me too." Only list things **actually seen in the sessions**. "I bet users would…" is out.

**Step 2: Choose the Top 10 (10 min).** Start with the problems with the most check marks. Do a quick show-of-hands vote to settle the rest.

**Step 3: Rank them 1–10 (10 min).** 1 is the worst. A problem that **stops people signing up, or signs them up for something they didn't intend** outranks anything cosmetic.

**Step 4: Plan fixes (25 min).** Go through the list from #1:
- Sketch the *smallest* change that stops it being a serious problem. Try removing or rewording something before adding instructions.
- Assign one owner and a deadline before round 2.
- **Stop when the team's capacity before round 2 is full.** Whatever is left waits.

**Also keep:**
- A **quick wins** list: non-serious tweaks one person can do in under an hour without needing approval.
- An **ignore** list: if everyone who went off track noticed quickly and recovered on their own without being bothered, leave it alone.
- Participants' feature requests go on a separate list. Only act on one if the room reacts with "why didn't we think of that?"

**Round 2 debrief:** for each fix, did it work (problem gone), partly work, or create a new problem? Then repeat steps 1–4 for anything new and serious.

---

## 10. Templates

### A. Consent form

> **Usability session: consent**
>
> I agree to take part in a session testing a web page. I understand that:
> - The page is being tested, not me.
> - My screen and voice will be recorded, and team members will watch live.
> - The recording will only be used internally to improve the product and will not be shared publicly.
> - I can stop or take a break at any time.
>
> Name: ____________________  Signature: ____________________  Date: ________

### B. Session log (note-taker)

| Participant # / device: ____ | Date/time: ____ |
|---|---|
| **First look:** what they said the page/product is | |
| **Task 1** start time / end time / completed? (Y / with difficulty / N) | |
| Plan chosen, and was it intentional? | |
| Workspace name typed / hesitation? | |
| Errors hit → recovered how / how long? | |
| Reaction to the success screen | |
| **Task 2** completed? time? | |
| **Task 3** cost answer given (exact words) | |
| Notable quotes (with timestamps) | |

### C. Observer Top 3 (fill in after *each* session, before talking)

> **Participant #___   Observer: ________**
>
> The 3 most serious problems I saw this session:
> 1. ______________________________________________
> 2. ______________________________________________
> 3. ______________________________________________

### D. Debrief fix list

| Rank | Problem (as observed) | Seen in # of sessions | Rough fix | Owner | Due |
|---|---|---|---|---|---|
| 1 | | | | | |
| 2 | | | | | |
| 3 | | | | | |
| … | | | | | |

**Quick wins (< 1 hr):** ____________________
**Not fixing (kayak problems / out of capacity):** ____________________

### E. Task cards (print one set per participant)

> **Task 1.** Imagine your team has decided to try Acme Projects to organise a real project you're working on, or one you've worked on recently. Please get your team set up on it, choosing whatever options make sense for you. Use any name and email you like, and make up the password. Tell us when you think you're done.

> **Task 2.** You just realised you typed your email address wrong. Please sort that out.

> **Task 3.** Your manager asks: "How much will this cost us once we're actually using it?" Using only this page, work out what you'd tell them. Say your answer out loud.

---

## 11. Facilitator cheat sheet

**Do**
- Read the script word for word
- Stay quiet and let silences happen
- Use neutral prompts: "What are you thinking?"
- Answer requests for help with: "What would you do if I weren't here?"
- Reassure them: "This is really helpful"

**Don't**
- Explain the page or point at anything
- Name fields or options in a task ("pick a plan…")
- Say "right," "correct," or "you missed it"
- Ask "Do you like it?" or "Would you pay for it?"
- Defend the design

**Common first-timer mistakes:** helping too early (wait longer than feels comfortable), asking leading questions in the middle of a task ("Did you see the Free option?"), observers chatting out loud on the call, and skipping the Top 3 sheets between sessions.

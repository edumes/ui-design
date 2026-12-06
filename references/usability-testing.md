# DIY Usability Testing & UX Governance

Executable protocols for ending subjective UI debates, running continuous low-cost usability tests, moderating neutral one-hour sessions, diagnosing core failures, running 4-step debriefs, and winning organizational buy-in.

## Resolving Team Conflicts and Scoping UX

### TEST-01: End Subjective UI Debates With Context-Specific Testing `[DMMT-C08-01]`
- **IF** a design, engineering, or stakeholder meeting loops on personal preferences ("everyone hates dropdowns" / "users love carousels") **→ THEN** reject abstract generalizations and the myth of the "Average User". Reframe the question concretely: *"Does THIS specific control, with THIS wording, in THIS context on THIS page work for our users?"*
- **IF** disagreement persists after applying clarity principles **→ THEN** build a rough version (even a sketch or quick prototype) and test it with real people instead of continuing meetings.
- **Anti-pattern:** Settling UX decisions via endless internal debates, hierarchy/executive edicts, or blanket rules detached from page context.

### TEST-02: Separate Marketing Validation (Useful/Desirable) From UX Testing `[DMMT-C09-10, DMMT-C10-01]`
- **IF** scoping research for a product or mobile app **→ THEN** keep marketing viability separate from interface usability:
  - **Pre-project (Marketing):** Validate whether the concept is *useful* and *desirable* using interviews, focus groups, and surveys **before** UI design starts. Focus groups (5–10 people talking about opinions, past experiences, reactions to concepts) are good for that, in the planning stage.
  - **Throughout the build (Usability):** Usability tests watch one person at a time try to do typical tasks, to find what confuses or frustrates them (*learnable*, *effective*, *efficient*; also *memorable* and *delightful* for apps). Use them through the entire process.
- **Anti-pattern:** Using focus groups as a substitute for watching individuals perform real tasks, using usability tests to judge whether something is desirable, or waiting until late UI testing to question core product utility.

## DIY Testing Cadence, Scope & Recruiting

### TEST-03: Run Lightweight Monthly or Agile DIY Testing Continuously `[DMMT-C09-01, DMMT-C09-02]`
- **IF** establishing a UX testing practice without dedicated lab budget or time **→ THEN** adopt the **Do-It-Yourself (DIY)** qualitative model instead of heavy traditional lab studies:
  - **Standard cadence:** Reserve **1 fixed morning per month** (pick a day, e.g., the third Thursday, instead of tying tests to slipping milestones) to test **3 participants** in a quiet room (observers watch live in another room via screen sharing), record screen + audio for optional clip review, debrief over lunch the same day, and commit fixes before next month's round.
  - **Agile cadence:** Increase frequency while keeping the exact same principles (e.g., **2 participants every 2 weeks**); a fixed schedule is what matters.
  - **Observers:** Invite as many people as possible—team, stakeholders, managers, executives (good snacks help); watching users live is what convinces people that users aren't like them.
  - **Facilitator:** Almost anyone can facilitate with a little practice; pick someone patient, calm, empathetic, and a good listener.
  - **Output:** The deliverable is the debrief's ordered fix list (`TEST-09`), not a long written report.
  - **Mindset:** Treat DIY testing as qualitative discovery generating actionable insights—not statistical proof. One tested user is 100% better than zero, one user early beats 50 near the end, and you will always uncover more problems in half a day than a team can fix in a month.
- **Anti-pattern:** Delaying testing until 2 weeks before launch, or demanding large samples for "statistical significance" when the goal is finding and fixing problems.
- **When NOT to apply:** If dedicated budget exists to hire an experienced usability professional, do so—they will likely run an even stronger study.

### TEST-04: Recruit Loosely, Compensate Fairly, or Use Unmoderated Remote `[DMMT-C09-01, DMMT-C09-09]`
- **IF** strict target-audience screening threatens to delay or cancel scheduled test rounds **→ THEN** recruit loosely and "grade on a curve"—maintaining frequent monthly/biweekly rounds matters more than matching exact buyer personas on every session. When someone struggles, ask: "Would our users have that problem, or only someone who doesn't know what our users know?"
- **IF** composing each round **→ THEN** always include some participants from outside the target audience: most serious problems are ones anybody hits, experts are rarely insulted by clarity, and you usually need to support novices too.
- **IF** paying participants **→ THEN** offer a little more than the going rate, since it shows you value their time (travel included) and improves show-up rates.
- **IF** in-person recruiting is hard **→ THEN** use **remote testing** via screen sharing (widens the pool to almost anyone) or **unmoderated remote testing** services (send tasks + URL/prototype, receive think-aloud recordings within about an hour, no real-time interaction).
- **Anti-pattern:** Canceling scheduled test days because "we couldn't find three exact enterprise CFOs this month."
- **When NOT to apply:** If the site requires specific domain knowledge (specialized terminology or workflows), recruit some participants who have it—but not all of them need to.

### TEST-05: Test Existing Products Before Redesigning and Test Early Artifacts `[DMMT-C09-01]`
- **IF** starting a project, even before designing **→ THEN** test competitive sites (or sites with the style, organization, or features you plan to use): 3 participants doing typical tasks on 1–2 such sites teaches you what works without building anything.
- **IF** redesigning an existing site or app **→ THEN** test the current version **before** designing changes so you identify both what is broken (must fix) and what already works well (must not break).
- **IF** building new flows **→ THEN** test continuously across every fidelity stage: rough sketches (ask what they think it is) → wireframes → page comps → interactive prototypes → live production pages.
- **Anti-pattern:** Designing a full redesign in isolation without baseline testing, accidentally breaking working flows while polishing visuals.

## Task Design, Mobile Logistics & Neutral Moderation

### TEST-06: Write Open Tasks With Participant-Chosen Details and Explicit Credentials `[DMMT-C09-03]`
- **IF** authoring test scenarios (enough to fill ~35 minutes, expecting some participants to finish faster) **→ THEN**:
  1. Let participants choose realistic personal details inside the task goal so they bring genuine emotional investment and personal domain knowledge.
  2. Supply every piece of required context they do not possess—such as explicit demo account usernames and passwords.
- **Anti-pattern:** Over-specifying artificial constraints unrelated to the participant's real interests, or forgetting to include test login credentials in the scenario prompt.
- **Contrast:** `Bad: "Find a cookbook for under $14." → Good: "Find a book you want to buy, or a book you bought recently."`

### TEST-07: Execute the 60-Minute Neutral Moderation Protocol `[DMMT-C09-04, DMMT-C09-06]`
- **IF** facilitating a single DIY usability session (about one hour) **→ THEN** follow this structure and read the prepared test script verbatim, since its wording is carefully chosen:
  1. **Welcome (~4 min):** Explain how the test works and its ~1-hour length; stress that you are testing the site, not them, and they can't do anything wrong; ask them to think out loud; say they can take a break anytime; warn that you may not answer questions during tasks because you need to see how people cope alone (nothing personal, you'll answer afterward); get permission to record via a simple consent form and mention the observers.
  2. **Background questions (~2 min):** A few easy questions about their occupation and Internet use to put them at ease and gauge how Web-savvy they are; listen like a good listener, not an expert.
  3. **Home page tour (~3 min):** Ask them to look at the Home page and say what they make of it—whose site it is, what it's for, what they can do there—scrolling but not clicking yet.
  4. **Tasks (~35 min; keep all tasks within about 45 min):** Keep the participant thinking aloud with neutral prompts only (`"What are you thinking?"`, `"What are you looking at?"`, `"What are you doing now?"`). Never lead or give clues unless they're hopelessly stuck or extremely frustrated; if asked for help, reply: `"What would you do if I wasn't here?"`. Stop a task when:
     - (a) the participant completes it;
     - (b) the participant becomes really frustrated; or
     - (c) the team stops learning anything new from watching them muddle through.
  5. **Probing (~5 min):** Only *after* all tasks end, ask about anything that happened during the test and questions sent from the observation room.
  6. **Wrap-Up (~5 min):** Thank the participant, pay them, and show them out.
  7. **Observer capture (break after each session):** Every observer writes down the **3 most serious usability problems** noticed in that session (9 candidates per observer across 3 sessions).
- **IF** testing on mobile devices **→ THEN** keep the same process (tasks, think-aloud, quiet facilitator, probing at the end, live observers) and change only logistics: let participants hold the device naturally, point a camera attached to the device at the screen so observers see **both screen and finger gestures** (plain screen mirroring hides taps and gestures), skip the face camera, and run the recording on the observation-room computer.
- **Anti-pattern:** Improvising introductions, coaching stuck users prematurely, asking leading questions mid-task, or letting observers skip writing their Top 3 list between sessions.

## Problem Diagnosis, Debriefing & Momentum

### TEST-08: Diagnose the Three Recurring Usability Failure Modes `[DMMT-C09-05, DMMT-C09-07]`
- **IF** a participant stumbles during testing **→ THEN** classify the root cause against the three most common failure modes before jumping to solutions:
  1. **Users don't get the concept:** They either cannot tell what the page/product is about, or they think they understand it—incorrectly.
  2. **The words they're looking for aren't there:** Either you failed to anticipate what they want, or you named it using vocabulary different from theirs.
  3. **There's too much going on:** The right element is on screen, but they miss it → reduce surrounding visual noise and/or "turn up the volume" on the target element's prominence.
- **Anti-pattern:** Blaming the participant ("they just didn't look closely enough") when a control already exists on screen.

### TEST-09: Run the Same-Day 4-Step Debrief Over Lunch `[DMMT-C09-08]`
- **IF** the morning's 3 sessions finish **→ THEN** gather the whole team and interested stakeholders immediately over lunch while observations are fresh, guided by one maxim: **Focus ruthlessly on fixing the most serious problems first.**
  1. **Build a collective list (zero discussion):** Go around the room collecting each observer's 3 worst problems from their Top 3 sheets; add checkmarks for "Me, too" overlaps. Accept **only observed problems** from the sessions—block all debate.
  2. **Pick the Top 10:** Use informal voting starting from the highest checkmark counts.
  3. **Rank 1 to 10:** Order them from worst (`1`) to least severe (`10`) on a fresh sheet with space under each item.
  4. **Create the ordered fix plan:** Starting from `#1`, sketch a rough fix (often just a tweak sufficient to remove it from "serious problem" status), assign an owner, and list needed resources. **STOP** as soon as next month's available fix capacity is full.
- **Anti-pattern:** Spending debrief time debating theoretical issues never observed in the test, or deferring a serious blocker while fixing dozens of trivial cosmetic issues instead.

### TEST-10: Apply Fix Guardrails and Publicize Quick Wins `[DMMT-C09-08, DMMT-C13-03]`
- **IF** deciding what to change after a debrief **→ THEN** enforce four guardrails:
  1. **Separate low-hanging fruit:** Maintain a side list strictly for non-serious tweaks one person can fix in **< 1 hour** without outside permission.
  2. **Take away before adding:** Resist the reflex to add explanations or instructions when users miss something—first remove what is obscuring the meaning.
  3. **Filter "new feature" requests:** Treat participant feature suggestions skeptically; during probing, ask them to describe how it would work—only adopt ideas that trigger an immediate *"Why didn't we think of that?!"*
  4. **Ignore "kayak" problems:** If everyone who goes astray notices quickly, recovers without help, and isn't fazed, leave it; if users' second guess is always right, that's good enough.
- **IF** building UX buy-in inside a skeptical organization **→ THEN**:
  - Get your boss (and their boss) to watch even one test **live**; if they can't come, show short highlight clips (under 3 minutes).
  - Do the first test on your own time with volunteers: pick an easy target with at least one serious, fast-to-fix flaw (e.g., a poorly labeled button driving support calls), test it, fix it, measure the improvement if you can, and publicize it.
  - Test the competition: everyone loves learning about competitors, and no one's own work is on the line.
- **Anti-pattern:** Bloating the UI with participant-requested features or helper text after every test round instead of subtracting friction.

## DIY vs. Traditional Testing Comparison

| Dimension | Traditional / Discount Lab Test | Recommended DIY Model |
| :--- | :--- | :--- |
| Cadence & Timing | Rare; often "too little, too late" before launch | 1 morning/month (or 2 users every 2 weeks in Agile), continuously |
| Participants | Many, for statistically significant results | 3 users (loose recruiting acceptable to keep cadence) |
| Facilities & Staff | Usability lab with one-way mirror and cameras; paid professional | Quiet office + observation room with screen sharing; anyone can facilitate |
| Analysis & Output | Formal study | Same-day lunch debrief producing an ordered fix list |
| Direct Cost | `$20,000`–`$50,000` (lab) or `$5,000`–`$10,000` (discount) per round | A few hundred dollars per round, less with volunteers |

## Domain Audit Checklist
- [ ] Team UI disagreements are framed around concrete page context and routed to testing rather than committee opinion.
- [ ] A fixed recurring test slot is scheduled (1 morning/month with 3 users, or 2 users every 2 weeks in Agile) with loose recruiting if needed.
- [ ] Tasks let participants choose realistic details and include explicit demo credentials; moderation uses a verbatim script (welcome, questions, Home page tour, tasks, probing, wrap-up), neutral prompts, and post-task probing only.
- [ ] Debrief happens the same day using the 4-step observed-only ranking, stopping once monthly capacity is allocated.
- [ ] Fixes prioritize removing obscuring noise before adding UI text or participant-suggested features; kayak problems are ignored.

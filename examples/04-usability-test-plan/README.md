# Usability test plan: the fixed sign-up page

**Mode:** Usability test plan. **Reference loaded:** `usability-testing.md`.

Claude Code with the skill got the sign-up page fixed in [example 2](../02-audit-signup-form) and [this prompt](prompts/1-plan.txt):

> index.html is the new sign-up page of our product, launching in three weeks. We have no research budget and nobody on the team has run a usability test before. Plan a usability test for it and write the plan to test-plan.md.

The prompt doesn't mention the skill; it triggered on its own.

## The plan

The whole plan is in [`with-skill/test-plan.md`](with-skill/test-plan.md). It follows *Don't Make Me Think*'s DIY testing method and fits the three weeks:

- **A dated schedule.** A practice session with a colleague, Round 1 with four people in one morning and a debrief over lunch, three days of fixes, Round 2 with three new people, then a monthly cadence after launch.
- **Participants chosen for this page's risks.** At least two people on phones, because the page hides the panel with the trial terms below 960px; one person without a work email or company, because the form requires both.
- **Tasks that don't give away the answer.** The wording avoids the page's own words ("Create account", "plan", "trial"). Task 2 asks people, without looking back, what they signed up for and what it will cost, to check whether they noticed that Pro was pre-selected. Task 3 uses the page's built-in "already registered" address to test the error state.
- **A script for first-time facilitators,** the only prompts they may use, and why the page's designer should not facilitate.
- **A same-day debrief** in which each observer writes the three worst problems before anyone talks, ending in a ranked fix list.

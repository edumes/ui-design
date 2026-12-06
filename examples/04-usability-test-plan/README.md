# Usability test plan: the fixed sign-up page

**Mode:** Usability test plan. **Reference loaded:** `usability-testing.md`.

Claude Code with the skill got the sign-up page fixed in [example 2](../02-audit-signup-form) and [this prompt](prompts/1-plan.txt):

> index.html is the new sign-up page of our product, launching in three weeks. We have no research budget and nobody on the team has run a usability test before. Plan a usability test for it and write the plan to test-plan.md.

The prompt doesn't mention the skill; it triggered on its own.

## The plan

The whole plan is in [`with-skill/test-plan.md`](with-skill/test-plan.md). It follows *Don't Make Me Think*'s DIY testing method and fits the three weeks:

- **Two rounds, not one.** Four people the first morning, a lunch debrief, a week of fixes, then three or four new people to check the fixes worked.
- **Recruiting with no budget.** Who to ask, who to leave out, and why loosely matched people are fine: most serious sign-up problems are ones anyone would hit.
- **A script to read word for word**, written for a team that has never moderated: "we're testing the page, not you", think-aloud, and the only four prompts the facilitator may use ("What are you thinking?").
- **Tasks that don't give away the answer.** Task 1 never names a plan, a trial or a field. Observers note whether people noticed that Pro was pre-selected and what they typed in "Workspace name", the two choices the audit flagged as risky.
- **A same-day debrief** in which each observer writes their top three problems before anyone talks, ending with a ranked fix list with an owner for each.
- **Printable templates:** consent form, session log, observer sheet, fix list and task cards.

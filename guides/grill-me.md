# Guide: grill-me

A long-form walkthrough of the [`grill-me`](../skills/grill-me) skill. The `SKILL.md` is what the agent reads; this guide is for the human.

## When to use this skill

Reach for `/grill-me` when you need *thinking*, not *executing*. Concrete situations:

- **Coding.** "I'm about to refactor X" — before you write the code, get grilled on whether the refactor is the right shape, what's actually broken, and what you'd ship instead.
- **Marketing.** "I want to launch X campaign" — before you write copy, get grilled on who it's for, what they currently believe, and what you're betting will change.
- **Personal branding.** "I should post about Y" — before you write the post, get grilled on whether Y is something you actually want to be known for.
- **SOPs / process design.** "We need a process for Z" — before you write steps, get grilled on what the process is *protecting against*, who owns it, and what happens when it's violated.
- **Tough business decisions.** "Should we do A or B?" — before you decide, get grilled on what each option costs you, what the second-best path is, and what would have to be true for each to be wrong.

The pattern: any time you're about to *commit to an action* that's hard to reverse, run a grill first.

## When NOT to use this skill

- **Routine tasks with a known answer.** Don't grill yourself on "should I rename this variable to X?".
- **When you're already past the decision.** If you've shipped, grilling becomes second-guessing. Use `/grill-me` *before* the action, not after.
- **When you don't have time for ~10 questions.** The skill is engineered to ask more questions than feels comfortable. If you have 30 seconds, you'll cut it short and lose the value.
- **When the right tool is research, not interrogation.** "What's the right HTTP status code here?" is a question to look up, not to grill on.

## Walkthrough: a real session

Sample input:

> /grill-me I'm planning to launch a paid course on AI tooling for solo founders.

A grilled session might look like:

1. *Agent:* "What does winning look like 6 months out — not for the course, for *you*? Recommended answer: 'recurring monthly revenue I can rely on without selling time.' Tell me if that's wrong."
2. *User:* "Yeah, recurring revenue. But also some kind of authority signal."
3. *Agent:* "Two answers blended into one. Drilling in: which matters more — the revenue or the authority? If you had to pick one and lose the other, which?"
4. *User:* "Honestly, the authority. Revenue follows."
5. *Agent:* "If authority is the goal, the course is the wrong format — courses commoditize the creator. What's the second-best alternative you considered? Recommended: a free, public body of work (essays, videos, open-source tools) with the course as a back-end product."
6. *User:* "I hadn't really thought about it that way."
7. *Agent:* "Then the question isn't 'how do I launch this course' — it's 'what's the body of work that *earns* the right to sell a course'. Walk me through the 12-month-from-now failure mode for the course-first approach…"

Notice what's happening:

- The agent is **drilling the last answer**, not moving sideways.
- It **strawmanned** when the user gave a vague answer ("authority signal").
- It **pushed back** on a contradiction (two goals blended into one).
- It **reframed** when the user's answer revealed the question itself was wrong (course vs. body of work).

The session would continue until the agent has enough to draft something — at which point it writes the log to `<cwd>/.grill/launching-paid-course.md` and proceeds.

## Pitfalls

- **You give up too early.** The first 3-5 questions feel productive. Questions 8-15 are where the real work happens. If you tap out at 5, you've missed the value. The skill is built to push past 5; resist the urge to short-circuit.
- **You answer with what sounds smart instead of what's true.** The skill works best when you answer honestly, including "I don't know" and "I changed my mind from my last answer". The strawman pattern is built for this — react to the strawman, including disagreeing with it.
- **You skip the log.** The session log at `<cwd>/.grill/<slug>.md` is the artifact you take into the next session. Don't let it get skipped because you're eager to start the actual work.
- **You use it for execution, not decision.** If the grill becomes a series of "how do I implement X?" questions, the agent has drifted out of `grill-me` and into normal coding. Either redirect or `/exit` and start fresh with a clearer prompt.

## Tips

- Start the grill with a one-sentence framing of the decision. The wider the framing, the deeper the grill goes.
- If the agent feels like it's wrapping up early, type "ask me three more before stopping". The skill is supposed to do this on its own; the prompt is a safety net.
- For business decisions, name a stakeholder explicitly in your first message ("…for our enterprise customers", "…for the founder personally"). Audience-anchored grilling produces sharper questions.
- Re-read the session log a week later. The most useful insights tend to be the ones that surprised you in the moment but seemed obvious afterward — those are the assumptions you didn't know you held.

## FAQ

**Q: Can I run multiple grills on the same topic?**
Yes. Each writes to a separate slug under `.grill/`. Re-grilling after a week of thinking often surfaces new constraints that weren't visible the first time.

**Q: Does the skill work outside coding?**
Yes — that's the point. Run it from any working directory. The `.grill/` log is created relative to wherever you launched the agent.

**Q: How do I disable the log?**
Right now there's no flag for this. If you need it, open an issue. The log is intentionally hard to skip because the un-logged grill tends to evaporate.

**Q: Can I edit a session log after the fact?**
Yes. They're plain markdown — edit, version-control, share, whatever. The skill writes them; nothing reads them automatically.

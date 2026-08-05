---
name: discovery-prep
description: Build a one-page brief before a discovery call from public signal and prior state, with the question set that produces the cost of inaction - use when a call is booked and the user wants to prepare, or asks what to ask.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# discovery-prep

Thirty minutes of work that changes what the call is.

An unprepared discovery call becomes a presentation, because the practitioner has nothing to ask so they talk. A prepared one is an interrogation of a hypothesis you wrote down beforehand, which means you can be wrong in public and find out something.

The brief is for you. It never goes to the client, and nothing on it is read out.

## Reads

Sections 2 and 4 of `PRACTICE.md`.

```bash
awk '/^## 2\./{f=1} /^## 4\./{f=0} f' PRACTICE.md
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
```

Plus everything already recorded on the prospect: the row, `buyer`, `blocker`, `route`, `signal`, `screen`, `screen_flags`, `referred_by`, every `touch` line, and `engine_log`.

Do not read section 5. No number is decided in this skill and walking in with a fee in your head changes the questions you ask. Do not read section 8 either, except one specific claim if you already know you will need it, and then only that row with its source.

## Preconditions

1. `screen` has run and the decision was `proceed`. If there is no `screen:` line in the notes, run it first. Preparing for a call you should not be taking is the second most expensive thing in this stage.
2. A call is booked, with a date.
3. `buyer` is recorded with an exact title.

## Step 1 - The 90-day sweep

What has changed at them since the signal that started this. Twenty minutes, seven sources, and it is the only research step.

1. **Their own newsroom and results commentary.** Read the commentary, not the numbers.
2. **Statutory filings.** Appointments, resignations, charges, accounts filed since the signal date.
3. **Trade press, last 90 days, by organisation name.**
4. **Job postings, live now.** What they are hiring for names the problem they think they have, and the wording names how they think it gets fixed.
5. **Anything the buyer has said in public since the first contact.** A post, a talk, a panel, a podcast, a comment.
6. **The blocker's public position on anything relevant.** They are why deals stall at month two and you will never be in a room with them.
7. **One competitor.** What a direct peer has just done that they now have to answer for.

With Agent-Reach installed, forums, video and social are reachable too. Without it, plain web search covers 1 to 4 completely. Record which sources you could not reach and say so on the brief. See `INTEGRATIONS.md`.

Delegate the sweep to the researcher agent (`agents/researcher.md`) with a brief naming the organisation, the buyer and blocker titles, the signal date as the window start, and the seven sources. It returns a sourced table and writes nothing.

## Step 2 - Write two hypotheses

Before the call, write down what you think is actually wrong. Two hypotheses, each one falsifiable by a question you will ask.

```
H1: the margin gap is in changeover time, not input prices.
    Falsified if: their changeover minutes have been stable for two years.

H2: the new ops director has been given a number to hit and no decomposition
    of it.
    Falsified if: finance already produces a line-level margin cut.
```

This is the part people skip and it is the part that makes the call good. A written hypothesis does three things: it gives you questions with a purpose, it lets you be visibly wrong which buys more credibility than being vaguely right, and it stops you asking the twelve generic questions that make you sound like everybody else.

Two. Not five. If you have five you do not have a hypothesis, you have a checklist.

## Step 3 - The question set

Nine questions, in this order. The order matters: the cost question only works after they have described the consequence themselves.

**Opening - what changed**

1. "What made this something you are dealing with now rather than last year?"

The single best opening question in this stage. It surfaces the trigger, which is the thing that decides whether this is a real deal or a browse. If the answer is "nothing really, we have been meaning to look at it", you are in a browse and everything after this should be shorter.

**The history**

2. "What have you already tried?"
3. "What did that produce?"

Two questions, not one. Everyone answers the first. The second is where you learn what failure looks like to them, and your proposal has to be visibly different from that thing.

**The consequence**

4. "If nothing changes, what does this look like in twelve months?"
5. "What is that worth, roughly, per quarter?"

Question 5 is the one the whole call exists for. Ask it plainly and then stop talking. The silence after it is uncomfortable and you have to sit in it, because the number they say out loud is worth several times any number you calculate for them. It becomes the anchor for the fee, and `proposal` cannot work properly without it.

If they cannot answer, ask it a different way once: "if you had to defend this spend to your board, what number would you put next to it?" If they still cannot, that is the finding. Record it as `UNKNOWN` and read the honesty rule in `discovery-debrief`.

**The personal stake**

6. "What happens to you if this does not get fixed?"

Asked once, quietly, and only if the conversation has earned it. This is the question that surfaces the problem underneath the stated one. The stated problem is usually organisational. The real one is usually that somebody has to stand up in front of somebody else in four months.

**The decision**

7. "Who else has to be comfortable with this?"
8. "What has to happen internally between agreeing and starting?"

Question 8 is the one that saves you six weeks. Procurement, legal, a budget cycle, a board date. Ask it now, not after they say yes, because after they say yes it sounds like doubt.

**The close of the call**

9. "What would have to be true in six months for you to say this was worth doing?"

Their answer is the result statement in your proposal, in their words. Write it down verbatim.

**Do not ask more than nine.** Do not bring a discovery questionnaire. Do not ask anything you could have answered from step 1, because asking what they do tells them you did not look.

## Step 4 - What would make you decline

One block, written before the call. Two or three lines.

`screen` already scored the tells you could see. This is the list of things that are only visible in conversation and that would end it:

- The budget holder is a person nobody has named yet
- The result they want is not one you can produce
- They want you to do the work rather than diagnose and design it
- The timeline is driven by a date you cannot hit
- They describe the problem as somebody else's behaviour throughout

Writing this down before the call is what makes it possible to act on it during the call. Nobody walks away from a conversation on instinct at minute fifty. They walk away because they wrote the condition down at minute zero.

## Output format

One page. Write it to `briefs/<prospect-id>-prep-<YYYY-MM-DD>.md`.

```markdown
# Discovery prep - <Organisation> - <YYYY-MM-DD>

**Call:** <date and time> - <channel>
**Them:** <buyer name, exact title, in post since>
**Not in the room but decides:** <blocker name, title>
**Route in:** <route> - <the evidence>
**Screen:** fit <n>/12, nightmare <n> - flags: <list>

## What has changed in 90 days

- <fact> (<date>, <source>)
- <fact> (<date>, <source>)
- <fact> (<date>, <source>)

Could not check: <sources, or none>

## What they have already tried

<Two lines, from public evidence. What it was and what it produced.>

## Two hypotheses

H1: <one line>. Falsified if: <one line>.
H2: <one line>. Falsified if: <one line>.

## The nine questions

1. What made this now rather than last year?
2. What have you already tried?
3. What did that produce?
4. If nothing changes, what does this look like in twelve months?
5. What is that worth, roughly, per quarter?
6. What happens to you if this does not get fixed?
7. Who else has to be comfortable with this?
8. What has to happen internally between agreeing and starting?
9. What would have to be true in six months for you to say this was worth it?

<Replace any of 1, 2, 3 with a sharper version specific to what step 1 found.
Never replace 5, 7 or 8.>

## The number I need to leave with

<What the cost of inaction is likely to be about, and the two figures from
their public data that would let you sanity-check whatever they say.>

## What would make me decline

- <condition>
- <condition>

## What I must not do

- Present. Talk less than a third of the time.
- Quote anything. No number leaves my mouth on this call.
- Fill the silence after question 5.
```

## Update state

- `stage`: stays `04`
- `next_action`: `Take the call, then run discovery-debrief within 2 hours`
- `due`: the call date
- `last_touch`: unchanged. The call is the touch.
- Notes: `prep: briefs/<file> (<YYYY-MM-DD>)`

## Rules

- Thirty minutes, hard. A two-hour prep for a ninety-minute call is over-delivery aimed at yourself. `ETHOS.md` principle 2.
- Never send the brief to the client. Not a summary of it, not an agenda derived from it.
- Never bring slides. A deck turns a discovery call into a pitch and you stop learning anything the moment you open it.
- Never write a fee, a rate or a fee range on this brief.
- Never ask a question you could have answered in step 1.
- Never record a fact on the brief without a date and a source. It will end up in a proposal and it has to survive being checked.
- If the sweep finds nothing at all in 90 days, say so on the brief. A silent organisation is itself information about whether anything is forcing this.

## Judgement the user has to make, not you

- Whether question 6 has been earned by minute forty. Sometimes it has not and asking it lands badly.
- Which two hypotheses. This is sector knowledge and it is the whole value of the brief.
- Whether to replace questions 1 to 3 with sharper versions. Sharper is better and only they can tell if it is sharper.
- Whether to walk out of the call. The conditions are written down beforehand precisely so this decision is theirs and already made.

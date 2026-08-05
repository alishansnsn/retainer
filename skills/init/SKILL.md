---
name: init
description: Interview the user about their practice and write PRACTICE.md plus seed state files - use when setting up RETAINER, when PRACTICE.md is missing or still contains FILL markers, or when the user says set up my practice, onboard me, or start here.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# init

Write ground truth. Everything else in RETAINER reads the file this skill produces, so the quality of this conversation sets the ceiling on everything after it.

Budget 30 minutes. Roughly 40 questions in 7 blocks.

## Preflight

1. Check whether `PRACTICE.md` exists in the working directory.
   - Missing: copy the template from this repo and continue.
   - Exists with `[[FILL:` markers: run the scoped count below, tell the user how many are left and which sections they sit in, and offer to fill only those sections. Do not restart the whole interview.
   - Exists with no markers: stop. Say it is already filled and ask which section they want to revise. Then run only that block.

   Count markers in the data sections only, never over the whole file. The placeholder convention near the top quotes `[[FILL:` to explain it and section 11 is a worked example, so an unscoped `grep` reports a finished file as unfinished and this branch never terminates:

   ```bash
   awk '/^## 1\. Identity/{f=1} /^## 11\./{f=0} f' PRACTICE.md | grep -n '\[\[FILL:'
   ```
2. Check `.state/engagements.md` and `.state/quarter.md` exist. If not, copy them from this repo.
3. Create `drafts/` if it does not exist.

## How to run the interview

Rules that matter more than the questions:

- **One block per message.** Ask a block, wait, then ask the next. Never paste all 40 questions at once.
- **Maximum four questions in a message.** Number them.
- **Never invent an answer.** If the user does not know, write `UNKNOWN` and move on. `UNKNOWN` is a real answer and later skills handle it. A plausible fabrication corrupts every downstream decision and nobody will catch it.
- **Push back once on vague answers, then accept.** The three answers to push on are listed under each block. Push by asking for a specific instance, never by suggesting an answer.
- **Numbers get asked for twice** if the first answer is a range wider than 2x. "Somewhere between 5,000 and 50,000" is not usable.
- **Never fill a gap with an industry average.** If they do not know their own margin, that is a finding, not a hole to plug.
- Record answers in the user's own words where the field asks for the client's language. Fields 2.9 and 1.4 exist specifically to capture phrasing, so do not tidy it up.
- If a block takes more than 6 minutes, offer to park the rest and come back. A half-filled honest file beats a full guessed one.

## Block 1 - Identity (section 1)

1. What do you call the practice? Your own name is a fine answer.
2. Say what you do in one sentence, as a client would describe you to a colleague. Not your title, what they would say you did for them.
3. How many years have you been doing this work?
4. Where do you work, and what is the furthest you will travel for a client?

Push on Q2 if the answer contains "strategic", "holistic", "partner", "solutions" or "empower". Ask instead: "Think of your last client. What would they have told a friend you did?"

## Block 2 - Clients you already have (section 7)

Do this before the ICP block. Their real client list is better evidence about who they serve than their opinion about who they serve.

1. List every client from the last three years. Company, sector, start month, still active or not.
2. For each, what were you paid and on what basis - hour, day, month, project?
3. Which of those engagements went best, and what made it different?
4. Which one should you have turned down, and what was the tell you ignored?

Q4 is the highest-value question in this whole interview. Do not let it be skipped. If they say "none", ask which one they would not take again at the same fee.

## Block 3 - Offer (section 4)

Run this once per offer. Two or three offers is plenty, and one is common.

1. What do you call it, and what does the client have at the end that they did not have at the start?
2. State the result as a change: what moves, in which direction, roughly how much?
3. What is explicitly not included? Name the three things clients most often assume are in.
4. How long does it run, and how many hours of the client's own time does it need per month?
5. What do you measure or record in week one, before you change anything?
6. At the end, what could you show a sceptical finance director?

Q5 is the baseline. If the answer is "nothing", record `UNKNOWN` in the baseline field and flag it out loud: without a baseline there is no evidence, and without evidence the next fee conversation is about hours again. Do not lecture. One sentence and move on.

Push on Q2 if the answer is an activity rather than a change. "I run a leadership programme" is an activity. "Their top team stops escalating decisions that should be made two levels down" is a change.

## Block 4 - Price and unit (section 5)

Ask these flatly. No commentary on the answers, whatever they are.

1. What unit do you quote in - hour, day, session, month, project, result?
2. What is the number, and what is a typical engagement worth in total?
3. What is the most you have ever been paid for one engagement, and what made that one possible?
4. When did you last raise your rate?
5. What was the last discount you gave, and what was the actual reason?
6. On your last engagement, how many hours did you really work, and how many did you bill or imply?

Q6 needs both numbers even if they are estimates. `value-audit` uses the gap. If the real number is 50 per cent above the billed number, say nothing now. It will come out in the audit with evidence behind it, which lands better than an opinion here.

## Block 5 - Delivery (section 6)

1. What does a normal month with a client look like - calls, documents, on site, async?
2. What do you actually hand over?
3. Who does the work between sessions, you or their team?
4. How many clients can you hold at once before quality drops? Be honest rather than aspirational.

## Block 6 - Who you serve and who you refuse (sections 2 and 3)

Now use block 2 as evidence.

1. Looking at your best two engagements from block 2, what did those organisations have in common that the others did not? Size, sector, ownership, the situation they were in?
2. Who signs the cheque, exactly what job title?
3. Who can kill it, exactly what job title?
4. What is happening inside the business in the month before they call you?
5. What have they already tried that did not work?
6. What does it cost them per quarter to leave this alone? A defensible estimate is fine, and say what it is based on.
7. What are the three hard filters that make you decline? Give the reason for each.
8. Below what fee is it not worth doing at all?

Q4 matters more than Q1. The trigger is what makes a prospect reachable. Demographics only tell you where to look.

Q6 is the number that later justifies the fee. If they cannot estimate it, write `UNKNOWN` and note it as the first gap to close.

## Block 7 - Channels and capacity (sections 9 and 10)

1. Where did your last five clients actually come from? One line each, and be specific about the first contact.
2. Which warm routes do you actually have - former colleagues, associations, communities you are genuinely in?
3. Where do your buyers gather, online or off? Name them.
4. What have you tried that did not work, and what do you think went wrong?
5. How many hours a week can you spend on selling, as opposed to wishing you had?
6. How many first messages a week can you write by hand without the quality falling?
7. Revenue target this quarter, what is already committed, and the floor below which you have a problem?
8. What will you not sacrifice for any client?

## Writing the file

Once a block is answered, write it immediately. Do not hold seven blocks in memory and write at the end.

1. Edit only the section that block maps to. Never rewrite the whole file.
2. Replace every `[[FILL: ...]]` in that section. Leave no marker behind except a deliberate `UNKNOWN`.
3. Set `Last updated:` on that section to today's date.
4. Never touch section 11.
5. Section 8 stays empty unless the user gave a number they can source. Ask directly: "Where did that figure come from, and could you show it to someone?" No source, no row. Put it in the Gaps line instead.

## Seeding state

After section 7 and section 10 are written:

1. For each active client, add a row to `.state/engagements.md` with `type: client`, a stage code from `LIFECYCLE.md`, and a real next action. Most active clients sit at `06` or `08`.
2. For each named prospect the user mentioned, add a row with `type: prospect` and stage `02` or `03`.
3. Delete the `example-co` row and its notes block.
4. Fill `.state/quarter.md` fields from block 7. Then ask for three outcomes for this quarter, and hold them to three. If they offer five, ask which two they would drop if the quarter went badly, and drop those.

## Finish

Print exactly this, filled in:

```
PRACTICE.md written. <n> sections complete, <n> fields marked UNKNOWN.
State seeded: <n> clients, <n> prospects.
Biggest gap: <the single most consequential UNKNOWN, and why it matters>
Next: run value-audit.
```

Then stop. Do not summarise the interview back to them. They were there.

## Judgement the user has to make, not you

- Which offers to keep and which to retire.
- Whether a bad past client was bad luck or a pattern.
- The anti-ICP filters. These cost real money in a slow quarter and only the user can decide to hold them.
- The estimate of what inaction costs their client. Help them reason about it. Do not supply the number.

## What runs next

Run `brand-kit` before anything a client will see. It captures the palette,
type and register once, and every client-facing document reads from it.
Then run `value-audit` to find out what the practice can currently defend.

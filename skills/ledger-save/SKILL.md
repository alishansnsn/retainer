---
name: ledger-save
description: Save a run that worked as replayable steps rather than a prose summary, and refuse to save anything that is not deterministic, parameterised and re-runnable - use straight after a skill run the user would plausibly repeat.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# ledger-save

A prose summary tells you what happened. It does not let you do it again. Six weeks later you read "LinkedIn search plus the trade association directory worked well" and you still have to rebuild the search, because the summary recorded the outcome and threw away the method.

This skill writes the method down as steps precise enough to re-run, so the next run replays instead of rediscovering.

Run it while the transcript of the run is still in front of you. A ledger entry written from memory a week later is a prose summary wearing a different hat.

## Reads

- `ledger/README.md` in full. That file is the schema. This skill implements it. It does not extend it.
- `ls ledger/` for the existing entry names, so a new entry does not collide with one already there.
- The transcript of the run being saved.

Nothing from `PRACTICE.md` and nothing from `.state/`. Entries are methods. Practice truth and client data live elsewhere and stay there.

## Step 0 - The entry condition

`ledger/README.md` states it: nothing goes in the ledger unless it produced a result the user was willing to act on.

Ask once:

> Did you act on the output of this run, or would you have?

If the answer is no, stop here and say so. A run that did not work is a candidate for the failure note described in step 6, not for an entry.

## Step 1 - The savable test

Three parts. All three have to pass. Apply them before writing anything.

**1. Deterministic.** Running the same steps on the same input would produce output of the same shape. The method does not depend on a conversation that cannot be reconstructed, a reply somebody happened to send, or a page that existed for one week.

- Passes: a register search with a stated filter, a directory read, a scoring rule applied to a list.
- Fails: "the ops director I know from the conference told me who to call".

**2. Parameterised.** There is at least one named thing you could swap and the steps would still make sense. The sector, the organisation, the measure, the geography, the role title.

- Passes: "UK chilled food manufacturers" is swappable for any sector with a trade body.
- Fails: a method that only works because of one specific company's unusual public reporting.

**3. Re-runnable.** Every step is a command, an exact search string, a URL, or an instruction with no ambiguity left in it. Nothing depends on state that has since disappeared: an open browser tab, a temporary file, a chat thread, a login somebody completed interactively and did not record.

- Passes: `https://example-association.org/members`, filter on the `Manufacturer` category field.
- Fails: "look at the association website for members".

Then one more question, which is about worth rather than form:

> Will you plausibly do this again inside a year?

Four yeses and you write the entry. Any no and you refuse, using the wording in the **Refusing** section below.

## Step 2 - What never gets saved, whatever the test says

Copied from `ledger/README.md` because it is the rule most likely to be broken in a hurry:

- A named individual, an email address, a phone number, or a client's confidential figures. Entries are methods. Data stays in `.state/` and `PRACTICE.md`.
- One-off tasks that will not recur.
- A run that failed with no diagnosed cause.

Strip personal data before writing, not after. If a step only works because it names a person, the step is not a method, it is a contact, and the entry does not get written.

Credentials, tokens, session cookies and env file contents never appear in an entry, are never read to check, and are never referenced. See `INTEGRATIONS.md`.

## Step 3 - Name the entry

```
ledger/<stage>-<skill>-<slug>/
```

Lifecycle code from `LIFECYCLE.md`, then the skill name exactly as its directory is spelled, then a short hyphenated slug describing the specific case. Lowercase throughout.

```
ledger/02-icp-find-uk-chilled-manufacturers/
ledger/04-objections-capex-committee/
```

If the name already exists, this is a replay rather than a save. Stop and point the user at `ledger-replay`.

## Step 4 - Write RUN.md

Ten lines. The H1 is the directory name. Then the nine fields, in this order, no extra fields, no reordering.

```markdown
# <stage>-<skill>-<slug>

- skill: <skill name>
- stage: <two-digit lifecycle code>
- ran: <YYYY-MM-DD>
- input: "<the exact input the run was given, in quotes>"
- output: <what came out, with a count>
- worked: yes
- cost: <rough wall-clock time, and whether any paid tool was used>
- reusable_for: <the class of case this replays on>
- do_not_reuse_for: <the case where it quietly produces nothing>
```

Two fields carry most of the value and both are usually written lazily.

**`reusable_for`** is the field `ledger-replay` matches on. Write the class, not the instance. "Any UK manufacturing sub-sector with a trade association" is a class. "Chilled food" is an instance and will never be found again.

**`do_not_reuse_for`** is the one that saves an hour. Name the case where the method runs to completion and returns nothing useful, because that is the failure that wastes time. A method that errors is cheap. A method that returns a confident empty answer is not.

`output:` carries a count wherever a count exists. The replay verification in `ledger-replay` compares against it, so "34 named organisations, 22 passed the anti-ICP filter" is usable and "a good list" is not.

## Step 5 - Write steps.md

The rules are in `ledger/README.md` and they are not negotiable: numbered and in order, every step a command or an exact search string or an unambiguous instruction, judgement steps say so and record the rule, every step names its output, and the last step is a verification step.

Use this shape for an ordinary step:

```
4. Open the trade association member directory at `https://example-association.org/members`.
   Filter to members with `Manufacturer` in the category field. Copy company name and town
   into a table. Output: a table of members. Expect 60 to 120 rows.
```

That is the good step from `ledger/README.md`. It survives replay because it names where, names the filter, names what to keep, names the output, and states the range that means it worked. Compare the bad step from the same file, "look at the industry association website for members", which contains no filter, no output and no expectation, and therefore cannot be checked part-way or verified at the end.

Use this shape for a step that needed the user's judgement:

```
7. JUDGEMENT: decide whether a member is in scope.
   Rule used: in scope if the site or the directory entry names own-site production.
   Contract manufacturers with no own site are out. Output: the filtered list.
```

The `JUDGEMENT:` prefix is how the step says so, and `ledger-replay` looks for that prefix to know where to stop and ask. Say the rule in a form somebody else could apply without you in the room. "I used my judgement" is not a rule.

Write parameters inline, in angle brackets, in the step that uses them:

```
2. Search `"<SECTOR>" trade association members directory` and take the first result
   that is an association rather than a vendor list. Output: one directory URL.
```

`RUN.md` records the value this run used in `input:`. The step records the shape. That is the whole of parameterisation and it needs no field of its own.

Three habits that make a replay work six months later:

- Record the filter that removed the noise, not only the search that found the candidates. The filter is the part nobody remembers.
- Record what you looked at and rejected, in one line, where rejecting it was a real decision.
- Record the dead end, if one cost more than ten minutes. The next run will otherwise walk into it.

## Step 6 - Write the verification step

The last numbered step in `steps.md` says how you knew the run worked. It is the step `ledger-replay` uses to decide whether a replay actually succeeded, so it has to be checkable by someone who was not there.

A usable verification step has a count, a spot check, or both:

```
9. Verify: the table has between 20 and 40 rows, and three rows picked at random each
   have a working source URL that names the company. Output: verified list, or a stop.
```

"Verify: the list looks right" is not a verification step and an entry that ends with one is not finished.

**Failures with a diagnosed cause.** `ledger/README.md` allows one exception to `worked: yes`: a failure you understood. Save it the same way, set `worked: no`, and make `do_not_reuse_for` carry the diagnosis in full. A failure with a cause stops you repeating it. A failure without one is noise and does not get an entry.

## Step 7 - output/, if there is an artefact

Optional. The thing the run produced, unedited, so a replay has something to compare against. Strip personal data first, on the same rule as step 2. If stripping it leaves nothing, there is no `output/` directory and the entry is still complete.

## Output format

```
Saved: ledger/<stage>-<skill>-<slug>/
  RUN.md      <n> fields, worked: <yes|no>
  steps.md    <n> steps, <n> judgement steps, verification step present
  output/     <present|none>

reusable_for: <the line as written>
do_not_reuse_for: <the line as written>

Next: run ledger-replay on this entry the next time <the class of case> comes up.
```

## Refusing

When the savable test fails, say which part failed and stop. Do not write a thinner entry instead.

```
Not saving this run.

Failed: <deterministic|parameterised|re-runnable|worth repeating>
Why: <one line, specific to this run>

What would make it savable: <one line, or "nothing, this was a one-off">
```

A refusal is a correct outcome. A ledger with six entries that replay is worth more than one with forty that do not, because trust in the ledger is the thing being protected. An entry that does not replay costs more than no entry, since somebody will follow it.

## Rules

- Never write an entry from memory. If the transcript is gone, the method is gone.
- Never save a prose summary under a steps.md filename. If it has no numbers, it is not steps.
- Never save a step you have not seen work in this run.
- Never invent an expected range. Take it from what this run actually returned.
- Never include a person, an address, a phone number, a client figure, or anything that could be used to log in as anybody.
- Never edit `ledger/README.md`. If the schema needs a field it does not have, say so and stop.
- Never quote a saving figure as a promise. `ledger/README.md` cites published work on step reuse in agent systems; treat what is written there as a working figure to be replaced by what this practice actually observes.

## Judgement the user has to make, not you

- Whether the run is worth repeating inside a year. You can see the method. They know their own pipeline.
- What `do_not_reuse_for` should say. This is sector knowledge and it is the field that pays for the entry.
- Whether a judgement step has a stateable rule or was genuinely intuition. If it was intuition, they have to decide whether to write the rule now or accept that the replay will stop there and ask them.
- Whether an artefact is safe to keep in `output/` once stripped.

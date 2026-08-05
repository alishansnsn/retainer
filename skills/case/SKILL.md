---
name: case
description: Turn a signed re-cut and an attribution split into a one-page evidence note, in an internal named version and an external anonymised one, with an explicit consent gate between them - use once attribute has run.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# case

This is the artefact the whole system exists to produce.

Everything upstream is preparation. `baseline` recorded the starting position, `measure` re-cut it and got it signed, `attribute` worked out what is honestly yours. None of that is usable until it is one page you can put in front of a stranger.

`playbooks/metered.md` describes what this page does to a fee. One case note with a sourced dated result takes a practice from L2 to L3. Three of them, with at least one signed off by the client's own finance or operations function, is the condition for L4, which is where you stop pricing your calendar and start pricing their problem. `value-audit` counts these notes to work out the rung. `proposal` refuses to quote above the rung it is given. That is the whole loop, and this file is the point where evidence turns into money.

Two versions, and a gate between them that is never implicit.

## Reads

`clients/<id>/ledger.md` in full: the `## M<n>` blocks, the `## Re-cuts` rows for this run, the week-one `## Attribution` block and the dated `## Attribution - <date>` block that `attribute` appended.

`clients/<id>/sessions/*.md` for the verbatim material at both ends.

`clients/<id>/brief.md` for the signed option, the start and end dates, and `sign_off_function`.

From `.state/engagements.md`: `recut`, `attribution_final`, `window_overlap`, `participation`.

Section 7 of `PRACTICE.md` to confirm this client has a row and what its `Baseline recorded?` says, and section 8 to match the row format and check the claim is not already there.

```bash
awk '/^## 7\./{f=1} /^## 9\./{f=0} f' PRACTICE.md
```

Do not read section 5. Do not read section 11, which is a fictional example and whose numbers must never appear in a real note.

## Preconditions

Stop at the first failure and say which.

1. `attribute` has run and a `## Attribution - <date>` block exists with a sentence in it.
2. At least one re-cut row has a value that is not `not measurable`.
3. Every number that will appear on the page has a source in the ledger that names a system and a report, or a dated observation with a method. `ETHOS.md` principle 1: never assert a result you cannot date and source.

## Two versions, and they are different documents

Not a long one and a short one. Different objects with different jobs.

| | Internal | External |
| --- | --- | --- |
| File | `clients/<id>/evidence/<YYYY-MM-DD>-<slug>-internal.md` | `clients/<id>/evidence/<YYYY-MM-DD>-<slug>-external.md` |
| Names | The organisation, the roles, the systems | None of them |
| Contains | Everything, including what did not work | Only what consent covers |
| Goes to | Nobody. It is your record. | Proposals, and whatever else the consent says |
| Exists when | `attribute` has run | Consent has been granted, and not one minute before |
| Job | Being defensible under challenge | Being repeatable in a room where the client is not present |

The internal note is written first, always, and it is written even if consent is never asked for. Most of the value of this skill is in the internal note, because it is what you read the next time somebody asks how you know your work produces anything.

## Step 1 - Write the internal note

One page. `ETHOS.md` principle 3. If it runs to two, the section to cut is the method description, which is the part you care about most and the reader cares about least.

```markdown
# Evidence note - <Organisation> - <YYYY-MM-DD>

Status: internal, named, not for circulation
Engagement: <offer name>, <YYYY-MM-DD> to <YYYY-MM-DD>
Baseline as of <YYYY-MM-DD>, re-cut as of <YYYY-MM-DD>
Sign-off: <title>, <YYYY-MM-DD> - <signed in writing | verbal | not signed>
Attribution confidence: <strong | working | weak>

## What changed

<One line per measure. Baseline value, re-cut value, both dates. Nothing else on these lines.>

## What was measured, exactly

<One line per measure carrying the six definition parts in compressed form, then the source. A reader who has never seen this client should be able to tell whether the two cuts are the same cut.>

## What we claim

<The sentence from attribute, verbatim.>

## What we do not claim

<The outside bucket and the residual, named. The confounder you could not size, named. Two or three lines.>

## What their team did

<One or two lines. Named by role. This is the paragraph the client repeats.>

## What they said

> "<verbatim from the baseline state measure>" - <role>, <YYYY-MM-DD>
> "<verbatim from the same role at the re-cut>" - <role>, <YYYY-MM-DD>

## What did not work

<One or two lines, honest. A measure that could not be re-cut. A thing you tried that did nothing. Its presence is what makes the rest of the page believable, and its absence is the first thing an experienced buyer notices.>

## Consent

External version: <not requested>
```

**The verbatim pair is the strongest thing on the page** and it comes free, because `baseline` step 3 recorded three to five sentences from named roles at the start and `measure` collected the same question from the same roles at the end. Two sentences from the same person five months apart are not derived from anything, so nobody can re-derive them differently, and they land on a reader in a way a percentage does not.

Ask the same question, worded identically: *"What happens today when <the thing the engagement was about>?"* If you did not record the opening set, you cannot manufacture one now, and the note says so.

**The "what did not work" section is not humility.** It is the section that makes a sceptical reader believe the rest of the page. Leave it out and the note reads as marketing, which is how it will be discounted.

## Step 2 - The consent gate

Nothing anonymised is written before this step completes. The gate is explicit, it is asked, and silence never passes it.

**Ask for consent to a specific text, not to an idea.** You send the actual external draft, written out, exactly as it would be used. Nobody can consent to "a case study we might write". They can consent to four paragraphs in front of them. This also removes the second round, where you write the thing and they change it.

Which means the draft is written first and used only if the answer is yes. That is the recoverable order and `ETHOS.md` principle 5 is the reason.

**Ask the right person.** Ask the sponsor who has to sign it off, and take their answer rather than deciding yourself. In a small business it is the sponsor. In anything larger it is usually marketing or communications, sometimes legal, occasionally the finance function whose number you are quoting. A sponsor's personal blessing is not organisational consent and it evaporates the day they leave.

**Four states. Record exactly one.**

| State | Means | What you may produce |
| --- | --- | --- |
| `not requested` | You have not asked | Internal note only |
| `granted` | In writing, from someone with the authority | The external note, within scope |
| `granted with conditions` | Yes, and here are the limits | The external note, obeying every condition, recorded verbatim |
| `refused` | No | Internal note only. Never a "lightly disguised" version. |

There is no fifth state. **Silence is `not requested`.** A request that has sat unanswered for three weeks has not become a yes, and treating it as one is the kind of small dishonesty that costs a relationship and a reference at the same time.

**Conditions are recorded verbatim, in their words.** The common ones, and every one of them is reasonable: do not name the sector precisely, do not give a revenue band, nothing until the contract has ended, no percentage figures, show us each use, no logo. Paraphrasing a condition is how you break it.

**Consent has a scope and an expiry, and you write both down.**

- Scope: proposals only, or proposals and a talk, or anything public. Ask which. The gap between "you can mention it to a prospect" and "you can put it on a website" is the gap most disputes live in.
- Expiry: a working default of 24 months, then ask again. This is a convention, not a rule of law, and you should replace it with whatever your own contracts and sector actually require.

Both go in the file, and both are re-checked before every reuse.

## Step 3 - Anonymise properly, which is not the same as removing the name

The test is not "did I take the name out". The test is one question:

> Could a person who works in this sector name the client from this note, in one guess?

If yes, it is not anonymised, whatever you deleted. Small sectors have four companies in them and a note that says "a chilled ready meal manufacturer in the North West with two sites" has named one of them.

What identifies a client, roughly in order of how often it is missed:

| Detail | Do this instead |
| --- | --- |
| The sector, stated precisely | Broaden one level. "Food manufacturing", not "chilled ready meals". |
| Revenue band or headcount | Drop it, or widen it to something meaningless. |
| Geography | Country, not region, and never a town. |
| A named system in the source line | "Their finance system", not the product name, unless the product is universal. |
| An unusual job title | The function. Their "Group Yield Manager" is one person in the country. |
| Precise dates | Month, or just the elapsed span. "Over five months" beats two dates. |
| The thing they are publicly known for | Cut it entirely. This is the one that gives it away. |
| The number itself, if it is distinctive | Band it, if consent conditions require. Say you have banded it. |

**Keep the sign-off function even when you drop everything else.** "The number was produced by their finance function and signed by their financial controller" is the sentence that does the work, and it identifies nobody. Dropping it to be safe removes the only thing that separates your note from an assertion.

**Keep the honesty.** The external version drops names. It does not drop the "what we do not claim" section, the unsized confounder or the residual. A note that keeps the modesty and loses the identifiers is credible. One that loses both is a brochure.

## Step 4 - Write the external note

Same structure, shorter, no names, and it must stand on its own in front of somebody who has never met you.

```markdown
# Evidence note - <sector, broadened> - <YYYY-MM>

Status: external, anonymised. Consent <granted | granted with conditions> <YYYY-MM-DD>, scope <...>, until <YYYY-MM>.

A <broad sector> business, <broad size or nothing>, over <n> months.

## Where it started

<The baseline, in one or two lines, with the elapsed span and no dates.>

## What changed

<One line per measure. Same cut, stated as such.>

## What we claim, and what we do not

<The sentence from attribute, with names removed. The outside bucket. The residual. Their team's share, by function.>

## How it was verified

<Same definitions, same source, same method. Signed by their <function>. No system names, no client name.>

## What they said

> "<verbatim, if consent covers quoting>" - <function>, <n> months in

<If consent does not cover quotes, this section is absent. It is not paraphrased.>
```

A quote is a separate consent question and the answer is often different. A client happy to be a fact is not always happy to be quoted. Ask specifically.

## Step 5 - Write the claim into section 8

This is the write that changes the fee.

Section 8 of `PRACTICE.md` has six columns and they do not change:

```markdown
| Claim | Client | Number | Dated | Source | Can you publish it? |
| --- | --- | --- | --- | --- | --- |
```

One row per claim, not one per engagement. Three measures that all moved produce up to three rows, and each stands on its own because each will be cited on its own.

| Column | What goes in it |
| --- | --- |
| `Claim` | What changed, as a change, in the client's language. Not the activity. |
| `Client` | The organisation, or the word `anonymised` when consent is conditional or refused. Never a made-up name. |
| `Number` | The movement, in the same unit as the ledger. Say `from x to y` where the pair is more use than the difference. |
| `Dated` | `YYYY-MM` of the re-cut `as_of`. Not the day you wrote the note. |
| `Source` | Where the number came from, and who signed it. `client management accounts, Financial Controller sign-off` is the shape. |
| `Can you publish it?` | `yes`, `anonymised`, or `no`, taken directly from the consent state. |

The last column is not your opinion. It is the consent state, transcribed:

| Consent state | Publish column |
| --- | --- |
| `granted`, unconditional, names allowed | `yes` |
| `granted with conditions` that exclude the name | `anonymised` |
| `refused` or `not requested` | `no` |

A row with `no` in that column still counts for the rung. `value-audit` counts dated sourced claims, not publishable ones. An unpublishable result is still evidence, it still moves you up the ladder, and you can still describe it in a room without naming the client. This surprises people and it is the reason a refusal is not a disaster.

**Then update the Gaps line under section 8.** If a measure could not be re-cut, or the sign-off never came, or a real result exists that you cannot evidence, name it there. `playbooks/metered.md` and `value-audit` both treat the honest gap list as the input to the next quarter's work. A gap you have named is a project. A gap you have not is a surprise in a renewal meeting.

Check section 7 while you are in there. This client should have a row with `Baseline recorded? yes`. If it says `partial` and `measure` did not resolve it, the claim still goes in section 8 and the partial stays, because `value-audit` treats `partial` as not recorded and that conservatism is deliberate.

## Step 6 - Say what this did to the rung

Every time this skill finishes, report the ladder position, because that is the only reason any of it happened.

Count from sections 7 and 8, using the same table `value-audit` and `proposal` use. First match wins, reading down.

| Condition | Rung |
| --- | --- |
| No engagement has a recorded baseline | L1 |
| At least one baseline recorded, no sourced result | L2 |
| Baselines on most engagements, at least one sourced dated result | L3 |
| Baselines everywhere, sourced results on three or more, at least one signed off by the client's own finance or operations function | L4 |

Then say plainly what is now available: the fee on the next proposal is capped by this, `proposal` enforces it as a gate, and if the rung just moved the correct response is to requote the next proposal one level up rather than to wait for a fourth case note.

Do not do the arithmetic on what that is worth. The user can do it and it lands harder when they do.

## Step 7 - Render it

An evidence note goes to a finance director who was in none of the rooms. It has to look like it came from a firm before it is read as a claim.

`brand/page.md` is the contract: copy `brand/page.html`, fill the slots from `brand/kit.json`, `kind` is `Evidence`. Run `brand-kit` first if `brand/kit.json` does not exist.

Render the internal note now. **Render the external one only once consent is granted**, on the same rule as step 2: the draft may exist, the file may not. Keep the markdown for both, because the notes key points at it and a correction is cheaper there.

Every sentence is written to `brand/language.md`. Run its two greps before either version moves.

## Update state

- `stage`: stays `07`. The row moves to `08` when `renew`, `expand` or `end` opens, not when the evidence note lands.
- `next_action`: `Take the evidence note into the renewal conversation with <name, title>`, or `WAITING: consent decision from <name, title>` if the gate is open
- `due`: today plus 10 days if waiting on consent
- Notes: `case: clients/<id>/evidence/<file> (<YYYY-MM-DD>) - internal - external <granted|conditions|refused|not requested> - <n> section 8 rows`
- Notes: `consent: <state> (<YYYY-MM-DD>) - <who gave it, by title> - scope <...> - until <YYYY-MM> - conditions: "<verbatim>"`

Then `PRACTICE.md` section 8 gains its rows and its Gaps line is updated. Nothing is sent, published, posted or attached to anything.

## Output format

```
Evidence note: <id> - <organisation>

Internal:  clients/<id>/evidence/<file> - <n> measures, <n> verbatim pairs
External:  <written and held | not written - consent <state>>
Rendered:  <internal .html | internal and external .html | none - no brand kit>

Claim: <the sentence, one line>
Confidence: <strong | working | weak>
Signed by: <title> (<YYYY-MM-DD>) <- client's own finance or operations function: yes | no

Consent: <not requested | granted | granted with conditions | refused> (<YYYY-MM-DD>)
  Given by: <title>
  Scope: <...>   Until: <YYYY-MM>
  Conditions: <verbatim, or none>
  Anonymisation test: <passes - could not be named in one guess | fails - <what gives it away>>

PRACTICE.md section 8: <n> rows added, publish column <yes|anonymised|no>
Gaps updated: <what you named>

Rung before: <L0-L4>   Rung now: <L0-L4>
<If it moved: the next proposal can be quoted one rung up. proposal enforces the cap.>
<If it did not: what is missing - the count, or the finance sign-off, or a baseline somewhere.>

Next: <read the note tomorrow before it goes anywhere | chase the consent decision>
```

## Rules

- Never write the external version before consent is granted. The draft may exist. The file may not.
- Never treat silence as consent.
- Never publish a "lightly disguised" version of a refused note. A refusal is a refusal.
- Never paraphrase a consent condition. Verbatim or you have not recorded it.
- Never quote a client without asking about the quote specifically.
- Never put a number on the page that is not in the ledger with a source.
- Never invent a company name to stand in for an anonymised client.
- Never drop the "what we do not claim" section from the external version. That is the section that makes it believable.
- Never drop the sign-off function when anonymising. It identifies nobody and it is the strongest sentence on the page.
- Never claim a result the attribution graded weak as though it were strong. The grade travels with the claim.
- Never write a section 8 row with an empty Source or Dated column. `value-audit` does not count it and neither should you.
- Never state a sector benchmark or a market comparison on the page. If you use one, mark it as a working figure and say whose it is.
- Never send, publish, post or attach. The note goes to disk and waits for the user, every time.
- One page. Two only when there are three measures and two verbatim pairs, and even then, cut the method.

## Judgement the user has to make, not you

- Whether to ask for consent at all on a relationship that is fragile or a result that is smaller than the client hoped. Asking draws attention to the number. Not asking costs you the external note and, over three engagements, the rung.
- Who actually has the authority to consent inside that organisation. Ask the sponsor and take their answer, but you are the one who decides whether the answer was serious.
- Whether the anonymised version genuinely fails the one-guess test. You know the sector. An agent does not.
- Whether to include a result the client is embarrassed about in the internal note. Include it, almost always. The internal note's only reader is you, and its job is to be true.
- Whether to spend the relationship capital on the finance sign-off when the sponsor has already agreed. It is the difference between L3 and L4 and it is a favour you can only ask so many times.
- What goes in "what did not work". You are the only person who knows which failure is honest and which is just self-flagellation that will be read as a warning.

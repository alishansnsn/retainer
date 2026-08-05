---
name: expand
description: Tell a second engagement apart from scope creep wearing a growth costume, gate it on the first result being proven, and route it to a new row, a change note or a no - use when a client asks for more or an adjacent problem appears worth solving.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# expand

The second engagement inside an account is the cheapest one you will ever win. No list, no signal, no cold message, no screening, and a buyer who has already decided you are worth paying.

It is also the easiest one to get wrong, because the thing that looks most like growth is usually your own scope leaking, and a leak feels identical to demand from the inside. Both arrive as a client wanting more of you.

One test separates them, and everything in this file follows from it.

**Can you state the new result with a direction, a size, and a measure that does not already exist in `clients/<id>/ledger.md`?**

If you can, it is an expansion and it deserves its own engagement. If you cannot, it is the engagement you are already being paid for, and doing it for free is how the fee for the next term gets set.

## Expansion and creep, side by side

| | Expansion | Creep dressed as growth |
| --- | --- | --- |
| The result | Different, named, with a direction and a size | The same result, in more words |
| The measures | Needs its own three, and its own baseline | Would be measured by the ones you already have |
| The buyer | Often a different sponsor, always a different budget line | The same person, the same budget, already spent |
| How it arrives | They describe a problem, or you found one in the session notes | "While you are here", "quick one", "could you also just" |
| What it does to the unit | Prices a new result, so the ladder in `playbooks/metered.md` holds | Adds effort to a fixed fee, so your rate falls and the hour comes back |
| The paperwork | Its own row, its own contract, its own ledger | A change note, or a no |

The tell in the third row is worth its own sentence. **A request that would be measured by a measure you already have is not a new engagement.** It is either inside the scope you sold, in which case do it, or outside it, in which case it is a change note. Neither one is growth.

## Reads

The row and notes block: `risk` first, then `renewal`, `change`, `expectation_break`, `renewal_risk`, `buyer`, `decision`, `signed`, `baseline`.

`clients/<id>/ledger.md`, the `## M<n>` blocks and the `## Re-cuts` table. This is the gate in step 1 and it is the one that decides most cases.

`clients/<id>/brief.md`: the in-scope and out-of-scope lists in the `## Terms` block, `decision_authority`, `sponsor`, `working_team`.

The session notes, for the adjacent problem in their own words with a date on it.

```bash
grep -rn "" clients/<id>/sessions/ | tail -60
```

Sections 4 and 10 of `PRACTICE.md`. Section 4 for the offer this maps to, section 10 for whether you could staff it.

```bash
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
awk '/^## 10\./{f=1} /^## 11\./{f=0} f' PRACTICE.md
```

Do not read section 5. An expansion is priced by `proposal` at the rung the evidence supports, like any other engagement. An expansion priced off the current fee is a discount with a new name.

## The four gates

All four, before anything is written down. A failure at any one of them is a no this quarter, not a no forever, and the gate that failed is the thing you go and fix.

**Gate 1 - the first result is proven.** A dated row in the `## Re-cuts` table of `clients/<id>/ledger.md`, on an identical cut.

This is the gate practitioners skip, and they skip it because the client is happy and asking. Expanding before the first result is proven does not give you two engagements. It gives you one engagement that can no longer be evaluated, because the second piece of work is now a confounder for the first, and in six months neither of you can say what produced what. You have spent the asset the whole system exists to build in order to win work you could have won two months later.

**Gate 2 - `risk` is green.** Amber or worse means the account is drifting. An expansion offered into a drifting account reads as a sale, and it buries the drift conversation for another quarter. A red account that says yes to an expansion is usually buying reassurance, and reassurance bought is a fee you will refund in goodwill later.

**Gate 3 - the new result has a buyer who can say yes to it.** A named person and a named budget line. If it is the same budget that pays for the current engagement, this is not a second engagement, it is a renegotiation of the first one, and it should be handled as one.

**Gate 4 - you can staff it without degrading the current term.** Section 10, open slots, honestly. An expansion delivered thinly costs you the original result as well, and the original result is the evidence that made the expansion possible.

## When expanding is wrong

Six cases, and this file takes a position on all of them.

**When the first result is not yet proven.** Gate 1. Not negotiable, and the most common one.

**When it moves you down the ladder.** A second offer priced as days or sessions inside an account you sold as a result resets the unit for everything in that account, including the renewal you have not had yet. A change note may go one rung down at most. A real expansion never goes down at all.

**When it makes you staff.** Filling a vacancy, running their people, sitting in their management meeting because it is useful, covering a maternity leave. It pays, it looks like growth, it is easy to say yes to, and it ends with something that behaves like a notice period. the `contract` skill puts hiring, firing and managing their people out of scope on day one for exactly this reason, and an expansion is not the moment to quietly reverse that.

**When the client is buying access rather than a result.** "Could we just have more of you" is rung L3 at its very best and usually L0 wearing a retainer. If you cannot name what changes, there is nothing to price and nothing to prove.

**When it takes concentration past what you could survive losing.** One client at a large share of your annual revenue is a client who sets your terms, and the terms arrive at the worst possible moment. Set your own ceiling, write it into section 10 of `PRACTICE.md`, and check it before the expansion rather than after. **No working figure is offered here on purpose.** It depends on your cost base, your runway and your pipeline, and only you have those numbers.

**When the honest answer is that the first engagement should end.** Some accounts want a second engagement because the first one did not land and both of you would rather solve a new problem than finish an old one. Run `risk`, then `end`, and take the referral instead.

## How to raise it

Do not pitch. The move is a question about their problem, not a description of your offer.

Find the adjacent problem in the session notes, in their words, with a date. Then say it back:

> "In April you said <verbatim>. Is that still true, and is it yours to solve?"

Then stop talking. If it is live and it is theirs, they will ask what you would do, and that question is the start of a discovery conversation rather than a pitch, which means the fee gets set the way `proposal` sets fees rather than by anchoring on what they pay you now. If they do not ask, it is not live, and you have learned that for free without spending anything from the relationship.

**Timing.** Not inside the renewal conversation. A renewal with two variables becomes a negotiation and the variable that moves is the fee. Renew first, then leave at least a fortnight, then expand. The one exception is an expansion that replaces the current engagement rather than adding to it, and that is a renewal at a different result, which `renew` owns.

**Frequency.** One expansion conversation per account per term. More than that and you are a supplier who is always selling something, which is what makes a sponsor stop taking the meeting.

## Routing

Once the four gates pass, the ask goes to exactly one of three places. Never two.

| What it is | Where it goes | What it produces |
| --- | --- | --- |
| A different result, its own measures, its own buyer or budget | A new row in the pipeline | `id: <client-id>-<slug>`, `type: prospect`, `stage: 04`, its own `clients/<new-id>/`, its own ledger, its own baseline |
| Adjacent, bounded, outside the in-scope list, no new measures | A change note through `contract` | `change: <one line result> - <fee> (<YYYY-MM-DD>) - <agreed|declined>`, priced as a result, one rung down at most |
| Neither | A no with a condition attached | One sentence back, plus what would make it a yes |

**On the new row.** The pipeline holds one row per engagement, not one per organisation, so a second engagement gets a second row and the id is the client id plus a short slug. The parser sees a normal row, the relationship is readable at a glance, and both rows keep their own stage. Nine columns, no tenth.

The new row does not run `screen`. The fit and the nightmare score are already known from the first engagement and re-screening a client you are already serving is theatre. It enters the Convert chain at `discovery-debrief`, because the new problem needs a real conversation and a stated cost of inaction before anything is priced. It enters at `proposal` only when the session notes already carry a dated cost of inaction in their own words, which is rarer than it feels.

**On the no.** Answer in one sentence, then say what would change it. "Not yet, and here is why" keeps a door open. "Yes, of course" for free closes one, because the next paid thing you propose will be compared with the free thing you just did.

## Update state

**On the parent row:**

- `stage`, `type`, `value`: unchanged. An expansion conversation never moves the engagement it grew out of.
- Notes: `expansion: <new-row-id | change note | declined> - <one line result> (<YYYY-MM-DD>) - <proposed|agreed|declined|refused>`

**On the new row, when there is one:**

- `id`: `<client-id>-<slug>`, `name`: the same organisation
- `type`: `prospect`, `stage`: `04`
- `next_action`: `Run discovery-debrief on <new-id>`
- `due`: today plus 7
- `last_touch`: the date of the conversation
- `value`: `-` until `proposal` sets it
- `signal`: the adjacent problem and the date they said it
- Notes: `expansion: from <client-id> (<YYYY-MM-DD>) - <one line result>`
- Notes: `buyer:` and `decision:` for the new sponsor, in the documented shapes, because they are often not the same people

Then the Convert chain runs normally and `contract` creates `clients/<new-id>/` on countersignature. Two client directories for one organisation is correct and intended: two engagements, two baselines, two sets of definitions, two things you can prove separately.

**On a change note:** `contract` writes the `change:` key and this skill writes nothing else. Do not record a change note as an expansion. The point of the distinction is that they are different objects and the notes block should show which one happened.

**On a refusal:** `expansion: declined - <what it was> (<YYYY-MM-DD>) - <the condition that would make it a yes>`. Record the refusals. Three refused asks of the same shape from three clients is an offer you should be selling, and you will only see it if it is written down.

## Output format

```
Expansion: <id> - <organisation>

The ask: <one line, theirs or yours>
Heard: <where, and the date>

Gate 1  First result proven      <pass - re-cut <date> | FAIL - no re-cut>
Gate 2  Risk band green          <pass | FAIL - <band> at <date>>
Gate 3  Buyer and budget named   <pass - <name, title> | FAIL - <what is missing>>
Gate 4  Can be staffed           <pass - <n> open slots | FAIL>

Expansion or creep: <expansion | creep - it would be measured by <measure>>
New measure it needs: <one line, or none, which is the finding>

Routing: <new row <id> | change note | no>
Ladder check: <same rung or up | one rung down, which is the maximum | FAIL - down two>
Concentration after this: <one line against your own ceiling in section 10>

Next: <the one action>. Nothing has been sent.
```

## Rules

- Never expand an account whose first result has no dated re-cut.
- Never expand into an amber or red account. Fix the drift first.
- Never expand inside the renewal conversation.
- Never price an expansion off the current fee. It goes through `proposal` at the rung the evidence supports.
- Never let an expansion go more than one rung down, and never let a real one go down at all.
- Never take work that puts you inside their management line, at any fee.
- Never sell access, availability or "more of me" as an expansion.
- Never do the second thing for free to protect the first thing. That is the trap in `playbooks/metered.md`, and it prices your next engagement at zero.
- Never run two expansion conversations with one account in one term.
- Never add a tenth column to hold the parent id. It goes in the notes, under `expansion:`, in both directions.
- Never re-screen a client you already serve, and never skip the debrief because you know them.
- Never record a change note as an expansion, or the other way round.

## Judgement the user has to make, not you

- Whether the adjacent problem is genuinely theirs to solve or a thing they complain about that belongs to someone else. The session note does not settle it. The room does.
- Whether the new person from signal 5 in `risk` is a buyer for an expansion or a sign you are being replaced. Same observation, opposite conclusions.
- Your own concentration ceiling. Nobody else can set it, and the correct number for a practice with six months of runway is not the correct number for one with two.
- Whether an account that keeps asking for small things needs a change note, a firmer scope conversation, or an ending. All three start identically.
- Whether you actually want the second engagement. An expansion you take because it is easy to win is how a practice ends up with a client roster it did not choose and cannot refuse.

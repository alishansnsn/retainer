---
name: intake
description: Capture everything the rest of the engagement needs in one structured pass so nothing gets asked twice - use once a client has chosen an option and before the contract goes out.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# intake

One intake, once, and then never ask them for the same thing again.

The alternative is what most practices do. A question in week one, another in week two, a third the day before the first session, and a fourth when the data turns out to live in a system nobody mentioned. Each one is small. Together they teach a senior client that working with you means a steady trickle of admin, which is the precise thing `ETHOS.md` principle 3 says loses.

**The rule that keeps this from becoming a form for its own sake: every field names the skill that consumes it.** If you cannot name the consumer, delete the field. That test is applied to every line in the table below and it is why the table is twenty-two fields rather than sixty.

Most of what you would put on an intake form has already been answered upstream. Step 1 exists to stop you asking for it again.

## Reads

The prospect's notes block, in full. These keys already hold answers, and asking for any of them again tells the client you were not listening in discovery:

`buyer`, `blocker`, `decision`, `screen_flags`, `stated_problem`, `real_problem`, `cost_of_inaction`, `budget`, `signed`, `close_plan`, `route`, `referred_by`.

The debrief at `briefs/<id>-debrief-<YYYY-MM-DD>.md`, for the scope boundary and the three baseline measures.

The proposal at `proposals/<id>-proposal-<YYYY-MM-DD>.md`, for the seven lines of the option they actually signed. The `signed:` key names which one.

Section 6 of `PRACTICE.md` for the delivery model, and section 4 for the client-effort line on that offer.

```bash
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
awk '/^## 6\./{f=1} /^## 7\./{f=0} f' PRACTICE.md
```

Do not read section 5. The fee is already agreed and it is in `signed:`. Do not read section 11, ever.

## Preconditions

1. `signed:` exists in the notes, naming an option and a fee with a date. Intake before a decision is a questionnaire sent to someone who has not bought anything.
2. `decision` names a person in `signs`. If the signer is still UNKNOWN, that is a `close-plan` problem, not an intake one.
3. A proposal file exists. Half the fields below are checked against the option they chose.

## Step 1 - Pre-fill, then ask what is left

Fill every field you can from state before you write a single question. Then show the client what you already have and ask them to correct it rather than supply it.

Six of the twenty-two fields come straight out of upstream state:

| Field | Comes from |
| --- | --- |
| `sponsor` | the `buyer` key |
| `internal_sceptic` | the `blocker` key, if one was recorded |
| `decision_authority` | the `decision` key, `signs` and `process` |
| `known_deadline` | the `decision` key, `date driver` |
| `prior_supplier` | the debrief, usually a verbatim quote |
| `measure_source` | the debrief, output 6 |

That leaves sixteen questions. Sixteen questions, twenty minutes, once. Say that number to the client when you send it, because a stated length is what gets a thing done today rather than filed.

**Split the ask in two.** The money and admin fields go to the billing contact or the operations person, not to the buyer. A managing director does not know the company registration number and asking them for it is a small insult. The people and risk fields you ask the buyer yourself, in conversation, because the useful version of `internal_sceptic` is never written on a form.

## The fields

Twenty-two. Each one names its consumer, and the third column is the failure that happens when the field is missing, because that is the only honest justification for asking.

### Money and paperwork

| Field | Consumed by | What breaks without it |
| --- | --- | --- |
| `legal_entity` | `contract` | The contract names a trading name, the invoice names a registered entity, and the two do not match when accounts payable looks |
| `billing_contact` | `contract` | Your invoice sits in the buyer's inbox for five weeks |
| `po_required` | `contract` | The first invoice is rejected and the purchase order takes three weeks to raise, so payment slips a month before anyone has done anything wrong |
| `invoice_route` | `contract` | Portal registration turns out to be a two-week onboarding process discovered on day 40 |
| `payment_terms_standard` | `contract` | You agree 30 days and their system pays on 60 regardless, and nobody told you it was a system rather than a decision |
| `sales_tax_position` | `contract` | Cross-border engagements get the treatment wrong and one of you eats it |

Ask `payment_terms_standard` as *"what does your system actually pay on, as opposed to what the contract says"*. The gap between those two answers is the single most useful number in this section.

### Access and operating

| Field | Consumed by | What breaks without it |
| --- | --- | --- |
| `systems_access` | `kickoff`, `baseline` | You arrive for session one without the data and the baseline slips three weeks, which is the failure this whole stage exists to prevent |
| `data_owner` | `baseline` | Nobody in the room can pull the numbers and the baseline becomes a promise |
| `site_access` | `kickoff` | An induction, a badge and a visitor policy appear on the morning of day one |
| `calendar_route` | `welcome`, `kickoff` | Booking one session takes four emails |
| `comms_channel` | `expectations` | You use email, they use their own channel, and half of what you send is never seen |
| `blackout_periods` | `kickoff`, `expectations` | You plan the mid-point review into their year end or their shutdown week |

`systems_access` needs three parts, not one: which system, who grants it, and how long that person says it takes. The third part is the one that matters. Access requested in week one arrives in week three in most organisations, so ask before signature or plan for week three.

### People and authority

| Field | Consumed by | What breaks without it |
| --- | --- | --- |
| `sponsor` | `expectations`, `kickoff` | Nobody's reputation is attached to this and it quietly stops being anyone's priority |
| `decision_authority` | `expectations` | You present a recommendation to someone who cannot say yes to it, twice |
| `working_team` | `expectations`, `kickoff` | The homework has no owner, so it is nobody's and it does not happen |
| `internal_sceptic` | `kickoff` | The objection you never heard surfaces at renewal, fully formed, from a person you have never met |
| `announcement` | `welcome`, `kickoff` | Half the organisation learns you exist when you walk in, and treats you as an audit |

Ask for `internal_sceptic` directly and without softening it: *"Who in the business thinks this is a waste of money?"* Buyers answer this honestly far more often than you would expect, because naming the sceptic is how they get help with them. A buyer who says nobody is either very well aligned or has not asked.

### Measurement and permission

| Field | Consumed by | What breaks without it |
| --- | --- | --- |
| `measure_source` | `baseline` | Three measures with no system behind them, which is three opinions |
| `definitions_owner` | `baseline` | Finance and operations cut the same measure differently and you find out at the end |
| `sign_off_function` | `baseline`, stage 07 | The closing number is yours rather than theirs, and a number the client's own people did not confirm does not survive a change of buyer |
| `confidentiality` | stage 07, `referral-ask` | You produce a result you are not allowed to mention, which is most of the value of the engagement gone |
| `prior_supplier` | `kickoff`, `expectations` | You are compared to something you have never seen and cannot differentiate from |
| `known_deadline` | `kickoff` | The real date driver drifts and the engagement loses its reason for happening now |

`confidentiality` has three separate answers and needs all three: may you name them, may you publish the number, may you use it anonymised. Practices routinely get the first refused and assume the third is too. Ask for all three now, while the buyer is pleased with you.

## Step 2 - Write the brief

Create `clients/<id>/` and write `clients/<id>/brief.md`. The format is in `clients/README.md`.

The header block first, from `signed:` and the proposal. Then a `## Intake` heading and the twenty-two fields, one `- key: value` line each, in the order above.

**Every unanswered field gets `UNKNOWN`, not omission.** An absent field looks like a field nobody needed. `UNKNOWN` is a visible gap with a consumer attached, and every skill downstream knows what to do when it hits one.

Then, in the same run, list the `UNKNOWN` fields back to the user with their consumers, so they can see what has not been answered and what it will break. Three or fewer is normal. More than six and the client has not actually engaged with the intake, which is information about the engagement.

## Step 3 - Check the option against the answers

One pass, and it takes two minutes.

| Check | If it fails |
| --- | --- |
| `working_team` hours a month against the client-effort line in section 4 | The scope has crept before day one. Say so now, while it is free to fix. |
| `known_deadline` against the end date in `signed:` | The engagement finishes after the date that made them buy. Move one or the other, now. |
| `measure_source` against the three measures in the proposal | A measure with no system behind it does not survive into the baseline. Replace it before `kickoff`, not after. |
| `systems_access` lead times against the start date | If access takes three weeks and session one is next Tuesday, session one cannot capture the baseline. Move session one. |

The fourth check is the one that pays for this skill. Finding it now costs one email. Finding it at kickoff costs the baseline.

## Update state

- `stage`: stays `04` until the contract is countersigned. Intake runs before signature and the row is still a prospect.
- `next_action`: `Run contract on <id>`
- `due`: today plus 2 days
- Notes: `intake: clients/<id>/brief.md (<YYYY-MM-DD>) - <n> of 22 fields, <n> UNKNOWN`

If you are running intake on an existing client who never had one, the row is already `client` and the stage does not move.

## Output format

```
Intake: <id> - <organisation>

Pre-filled from state: <n> of 22
Asked: <n>
Answered: <n>  UNKNOWN: <n>

UNKNOWN fields and what they break:
  <field> - <consumer> - <one line>
  <field> - <consumer> - <one line>

Checks:
  Client effort: <n> hours a month asked, <n> in section 4 - <ok | scope has crept>
  Deadline: <known_deadline> against end <date> - <ok | finishes late>
  Measures: <n> of 3 have a named source - <ok | which one does not>
  Access lead time: <n> weeks against start <date> - <ok | session one cannot baseline>

File: clients/<id>/brief.md
Next: run contract on <id>
```

## Rules

- Never add a field without naming the skill that consumes it. The table is the contract and an unconsumed field is load imposed on a client for nothing.
- Never ask for anything already in the notes block. Show it back for correction instead.
- Never send the whole intake to the buyer. Split it, and send the paperwork half to the person whose job it is.
- Never accept "we will get you that" on `data_owner` or `measure_source`. Those two are the ones that quietly do not arrive, and they are the two `baseline` cannot run without.
- Never leave a field blank. `UNKNOWN` is the answer, and it is a real one.
- Never turn a discovery question into an intake field. If it needed asking in discovery, it needed asking in discovery, and asking it now says the call did not land.
- Never run intake before `signed:` exists. A pre-signature questionnaire is unpaid work dressed as diligence.
- Never store a login, a password or a portal credential in `clients/<id>/brief.md`. Record who grants access, not how to get in.

## Judgement the user has to make, not you

- Whether to ask for `internal_sceptic` at all with this particular buyer. Most will answer it. A buyer who is themselves the sceptic's boss and defensive about it will not, and asking costs you something.
- Which half of the intake goes to which person. You can propose the split. They know whether their finance function will answer an email from a stranger.
- Whether a scope-crept `working_team` figure is worth reopening before the ink is dry. Sometimes the honest answer is to absorb it once and price it correctly next time, and that is a commercial decision with a number attached.
- Whether to move session one when access lead times are bad. Moving it delays revenue recognition and protects the baseline, and only they know which they need more this quarter.

---
name: contract
description: Turn the chosen option into scope, terms and a priced change-request process, then put it out for signature through Documenso or a manual route - use when a client has said yes and the paperwork has to exist.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# contract

The contract is not armour. Almost nothing in it will ever be enforced, and if you find yourself reading it to a client you have already lost the engagement.

What it does is settle, in advance and in writing, the four arguments that actually happen in professional services. They are always the same four: that was in scope, that was not in scope, when am I paying you, and where did you go. A contract that handles those four in a page and a half is worth more than a twelve-page template that handles none of them because nobody read past clause 3.

**This is not legal advice and this repo is not qualified to give any.** Have a solicitor in your jurisdiction read your template once. Then reuse it, and only put the client-specific parts through this skill.

Nothing sends. The document is prepared, the signature request is created as a draft, and the user presses the button.

## Reads

`clients/<id>/brief.md`, the `## Intake` block. Six fields do most of the work here: `legal_entity`, `billing_contact`, `po_required`, `invoice_route`, `payment_terms_standard`, `sales_tax_position`.

The proposal at `proposals/<id>-proposal-<YYYY-MM-DD>.md`, and specifically the seven lines of the option named in `signed:`.

The debrief's scope boundary, output 5, for the explicitly-out list.

`screen_flags` and `close_plan` from the notes. Both change what goes in the terms and the next section says how.

Section 4 of `PRACTICE.md` for the offer's own in-scope and out-of-scope lines, and **the payment terms line of section 5 and nothing else from section 5**. The fee is already agreed and sitting in `signed:`. This skill never derives a price.

```bash
awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
grep -i '^- \*\*Payment terms:\*\*' PRACTICE.md
```

## Preconditions

1. `signed:` names an option and a fee with a date.
2. `clients/<id>/brief.md` exists and `legal_entity` is not `UNKNOWN`. A contract with the wrong legal entity on it is not a contract with anybody.
3. The debrief has a non-empty explicitly-out list. If it is empty, go back to `discovery-debrief` before writing anything. Everything is in scope until you say otherwise, and you are about to sign that.

## What the screen flags change

`screen_flags` fired weeks ago and they were carried forward for exactly this moment. Each one has a terms consequence.

| Flag that fired | What goes in the contract |
| --- | --- |
| Payment terms raised before scope | Deposit before any work, no exceptions, and the suspension clause has a hard date rather than a discretion |
| Procurement in the conversation before scope existed | Their paper, your five clauses appended as a schedule. Fighting a procurement template costs six weeks and you lose. |
| Free work requested as a test | The change-request clause is non-negotiable and it is the clause you walk over |
| Three suppliers in this lane in two years | The quiet clause and the change clause both get tighter, because the pattern is a client who disengages and then blames the supplier |
| The whole diagnosis is one department's fault | The out-of-scope list names that department's work explicitly, so you are not handed it in month two |

A flag that fired and did not stop the deal is the most likely place the deal breaks later. `screen` said so and this is where you act on it.

## The five clauses that prevent disputes

Everything else in a professional services contract is boilerplate your solicitor already wrote. These five are the ones that are specific to this engagement and they are the ones this skill produces.

### 1. What is in scope

**Copy it from the proposal verbatim. Do not rewrite it.**

This sounds pedantic and it is the most common cause of a scope dispute in the first quarter. The buyer read the proposal, agreed to the proposal, and forwarded the proposal internally. If the contract describes the same work in different words, two documents now exist that a reasonable person can read two ways, and in month three somebody will.

Take the `Result`, `What I do` and `What your team does` lines of the signed option, unchanged. Then add the delivery specifics from section 6: the cadence, where the work happens, and what gets handed over.

### 2. What is explicitly out

Six to ten lines, named, plain.

The list is not a legal formality. It is the thing you point at, once, in a friendly voice, in month two, and the conversation ends there rather than becoming a negotiation you have already lost by having.

Take the debrief's out list, then check the four that are almost always missing:

- **Implementation.** You diagnose and design, they do. If that is not true for this offer, say which parts you implement and cap them.
- **Hiring, firing and anything that touches an individual's employment.** Never in scope, at any price, in any engagement.
- **Managing their people.** You can advise a manager. You are not one, and the day you start behaving like one you are staff.
- **Negotiating with their third parties.** Suppliers, retailers, landlords, funders. Their relationships, their negotiation.

`ETHOS.md` principle 2 is enforced here, at the only point in the whole engagement where removing scope is free.

### 3. Change requests, priced the same way the engagement was priced

This is the clause that most contracts get technically right and commercially wrong.

The mechanism is simple. Anything outside the in-scope list gets a change note: one paragraph, a result, a fee, a date, agreed by email before work starts. No note, no work. That much is standard.

The part that is specific to this system: **a change request is priced as a result, not as hours.** Stage 04 exists to move the client off the hourly unit. If the first change note reads "an additional 12 days at the standard rate", you have handed the unit straight back, and every subsequent conversation with that client is about how many days. Price the change the way you priced the engagement, one rung down at most, and if you genuinely cannot state a result for it then it is not a change request, it is a favour, and you should either do it in ten minutes or decline it.

Write the clause so it has three properties:

- **A written trigger.** "Outside the list in Schedule A" is a test anyone can apply. "Material change" is a test nobody can apply.
- **A stated turnaround.** You will respond to a change request within three working days with a result, a fee and a date. This is what stops the clause reading as an obstruction.
- **No work before agreement, stated as a fact rather than a threat.** One sentence.

Never make the change clause a rate card. A rate card in a contract is an hourly rate wearing a schedule number, and `playbooks/metered.md` is about what happens next.

### 4. Payment timing

Three parts. The trigger, the period, and what stops.

**The trigger.** A deposit on signature, before any work at all, is the single most effective term in the document. It is not about cash flow. It is the moment the engagement becomes real inside the client's organisation, because it creates an internal record that somebody committed money. Take the deposit percentage from section 5 and do not go below it because the client is nice.

**The period.** Dates, not milestones. A milestone invoice invites an argument about whether the milestone happened, which is an argument about your work, held by someone in accounts payable who has never met you. A date invoice invites nothing. "The balance in three equal amounts on the first of each month" is unarguable.

Then apply the gap from `payment_terms_standard`. If their system pays on 60 regardless of what the contract says, either the schedule accommodates it or the deposit gets bigger. Pretending the contract wins that argument is how a solo practice ends up funding a client's working capital.

**What stops.** Late payment suspends work after a defined number of days, and the contract says so. This matters more than the interest clause nobody ever invokes. If suspension is contractual, stopping is administrative and unemotional. If it is not, stopping is a confrontation, and a solo practitioner will usually carry on working instead. Fourteen days past due is a common and defensible line.

`po_required` and `invoice_route` from intake go in here as facts, not as terms. The purchase order number and the portal are what actually determine whether you get paid on time.

### 5. What happens if the client goes quiet

The clause almost nobody writes, and the one that saves the engagement.

Going quiet is not the same as ending. A sponsor gets pulled onto an acquisition, a reorganisation lands, the person who hired you is off sick for six weeks. Nobody is being difficult. But without a clause, the engagement enters an undefined state where you are neither working nor released nor paid, and the default outcome is that you absorb it and the engagement dies without a result and without a case study.

Define three things:

- **Quiet, precisely.** No substantive response to two written requests over fifteen working days. A definition with numbers in it, so nobody has to make a judgement about whether someone is being rude.
- **The consequence.** Work pauses. Fees continue for a defined period, usually one invoicing cycle, because you have held capacity you cannot resell at four days' notice. After that period the engagement closes, the fees stop, and **the baseline and any measures recorded to date remain valid and remain yours to use** on the confidentiality terms already agreed. That last part is the one that protects stage 07.
- **The restart.** In writing, with a new start date and a fresh look at the measures. Not a resumption, a restart, because the world moved.

Say it in four lines and say it warmly. It reads as professionalism, not suspicion, because you are describing what you will do when their life gets complicated.

### And one more, because this system depends on it

**The baseline and evidence clause.** Two sentences.

You will record a baseline in week one, and you have the data access needed to re-cut the same measures on the same definitions at the end. And the confidentiality position from intake, in full: whether you may name them, publish the number, or use it anonymised.

Without this you can end an engagement with a real result and no standing to measure it or mention it. Stage 07 has nothing to work with and the whole ladder in `playbooks/metered.md` stalls at the rung you are on.

## Signature - the Documenso path

[Documenso](https://github.com/documenso/documenso) is an open source alternative to the large signing platforms. It handles the part that matters: a signed PDF, an audit trail, and a copy that arrives in both inboxes without you chasing it.

It is optional. The manual path below is fine and plenty of practices never need more.

**Two ways to run it.** Their hosted service, which is the sensible starting point, or self-hosted from the repository, which is a Docker deployment plus a Postgres database plus a signing certificate you generate yourself. Self-hosting is worth it if client documents may not leave your infrastructure. It is not worth it to save a subscription.

**How this skill uses it:**

1. Build the document as a PDF from the markdown this skill wrote.
2. Create the document in Documenso as a **draft**, with the recipient and the signature fields placed.
3. Stop. Report the draft URL to the user.
4. The user opens it, reads it, and presses send.

The API token lives in the user's shell environment as `DOCUMENSO_API_TOKEN`. **Reference the variable name. Never read its value, never echo it, never write it into any file in this repo.** `INTEGRATIONS.md` is unconditional on this and a signing platform is exactly the wrong place to make an exception.

```bash
# create as a draft only. never call the send endpoint.
curl -s -X POST "$DOCUMENSO_URL/api/v1/documents" \
  -H "Authorization: $DOCUMENSO_API_TOKEN" \
  -F "file=@contracts/<id>-<YYYY-MM-DD>.pdf" \
  -F 'recipients=[{"email":"<signer>","name":"<signer>","role":"SIGNER"}]'
```

**The honest limits, and they are real:**

- **The API version has moved.** There is a v1 and a newer version alongside it, and the shapes are not identical. Check the current reference at <https://docs.documenso.com> before wiring anything, and pin the version you use. The snippet above is the shape, not a guarantee.
- **Self-hosting needs a signing certificate you provide.** A `.p12` you generate, or a real one from a certificate authority if you need the signature to validate as trusted in a PDF reader. This trips up most first deployments and it is not documented as prominently as it should be.
- **It does not tell you whether an electronic signature is valid where you are.** Most jurisdictions accept them for services contracts. Some documents in some places still need wet ink. That question is your solicitor's, not the tool's.
- **The free hosted tier has document limits.** Fine for a solo practice signing eight engagements a year. Check before you assume.
- **Sending is a transmission and RETAINER does not transmit.** The draft is where this skill stops, every time, including when the user asks it not to. `ETHOS.md` principle 5.
- **Licence:** AGPL v3. You are running it, not redistributing it, so this is almost certainly irrelevant to you. Read it anyway if you plan to modify and host it for others.

## Signature - the manual path

No integration, and it is genuinely fine.

1. Export the document to PDF.
2. Email it to the signer named in `decision`, in the body of a short message, with the deposit invoice attached at the same time. Attaching the invoice with the contract rather than after it removes a week of drift and nobody has ever objected.
3. They sign and return, by whatever means their organisation uses.
4. You countersign.
5. File the countersigned copy at `clients/<id>/contract/<YYYY-MM-DD>-signed.pdf`.

The only thing the integration buys you is not chasing step 3 and not wondering whether they opened it. That is worth something and it is not worth a deployment on your first engagement.

## Update state

**While out for signature:**

- `type`: stays `prospect`. A sent contract is not a signature and `close-plan` is explicit about why.
- `stage`: stays `04`
- `next_action`: `WAITING: signature from <name, title>`
- `due`: the signature target from `close_plan`
- Notes: `contract: <documenso | manual> - out (<YYYY-MM-DD>) - signer <name, title>`

**On countersignature:**

The row flips from `prospect` to `client`. **One skill writes that flip and it is whichever one is in the room when the countersignature lands.** If a close plan is live, that is `close-plan`, and the fields are documented there. If there is no close plan, `contract` writes the same fields itself:

- `type`: `client`
- `stage`: `05`
- `next_action`: `Run welcome on <id>`
- `due`: the day after countersignature
- `value`: the fee actually signed
- Notes: `signed: <option name> - <fee> (<YYYY-MM-DD>)`
- Notes: `contract: <documenso | manual> - countersigned (<YYYY-MM-DD>) - clients/<id>/contract/<file>`

Then append the `## Terms` block to `clients/<id>/brief.md`, and add the row to section 7 of `PRACTICE.md` with `Baseline recorded? no`. That `no` is what `next` rule 8 fires on until `baseline` has run.

**On a change request, later in the engagement:**

- Notes: `change: <one line result> - <fee> (<YYYY-MM-DD>) - <agreed | declined>`
- Append the change note to `clients/<id>/contract/` and update the in-scope list in `clients/<id>/brief.md`. Never edit the original contract.

## Output format

```
Contract: <id> - <organisation>

Option: <name> - <fee> (signed <YYYY-MM-DD>)
Legal entity: <registered name, company number>
Signer: <name, title>

Scope in: <n> lines, copied verbatim from the proposal
Scope out: <n> lines
Change requests: priced as results, <n> working day turnaround
Payment: <deposit> on signature, balance <schedule>
  Their system pays on: <n> days - <accommodated | deposit increased>
Suspension: <n> days past due
Quiet clause: <n> working days, <n> cycle of fees, then close
Baseline clause: <present | MISSING>
Confidentiality: name <yes|no> / publish <yes|no> / anonymised <yes|no>

Screen flags applied: <the flags that changed a term, or none>
UNKNOWN fields still blocking: <list, or none>

Route: <documenso draft <url> | manual PDF at <path>>
Next: read it, then send it. Nothing has been sent.
```

## Rules

- Never rewrite the scope in your own words. Copy it from the proposal.
- Never sign a contract with an empty out-of-scope list. Everything is in scope until it is not.
- Never price a change request in hours, days or sessions. That is the unit stage 04 spent six skills removing.
- Never let the change clause become a rate card.
- Never start work before the deposit clears, whatever the reason offered. The reason is never the reason.
- Never omit the quiet clause because the client seems engaged. Every client seems engaged on the day they sign.
- Never omit the baseline and evidence clause. Without it stage 07 has no standing and the engagement produces no proof.
- Never negotiate a procurement template line by line. Accept their paper and append your five clauses as a schedule.
- Never send. Create the draft and stop. This holds even when the user asks otherwise.
- Never read, echo, copy or write down `DOCUMENSO_API_TOKEN` or any other credential. Reference the variable name.
- Never mark the row `client` before the countersignature exists. Their signature alone is half a contract.

## Judgement the user has to make, not you

- Whether to accept their paper or insist on yours. Their paper plus your five clauses usually wins on speed, and speed is worth real money. Only they know how much the client's legal function will bear.
- The deposit percentage, when the client pushes back on it. The correct answer is usually to hold, and the cost of holding is sometimes the engagement.
- Whether an out-of-scope item is worth the awkwardness of naming it in writing to someone who has just agreed to pay you. Naming it is almost always right and it does not always feel right.
- Whether to run Documenso at all, or self-host it. A solo practice signing under ten engagements a year probably needs neither.
- Whether to invoke the quiet clause when the client actually goes quiet. Written it is a clause. Used it is a relationship decision, and they are the one holding it.

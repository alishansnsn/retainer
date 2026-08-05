---
name: enrich
description: Find the right person at each prospect and a route to reach them, with sources and confidence - use when the user asks who to contact, how to reach a prospect, for decision maker research, or wants to enrich their prospect list.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# enrich

For each prospect: who decides, who can block it, and how you get to them. With a source for every fact.

The expensive error here is a stale role. Writing to someone who left eight months ago costs you the prospect, because you only get one first contact and it arrived at the wrong desk.

## Reads

Sections 2 and 9 of `PRACTICE.md`.

```bash
awk '/^## 2\./{f=1} /^## 4\./{f=0} f' PRACTICE.md
awk '/^## 9\./{f=1} /^## 10\./{f=0} f' PRACTICE.md
```

## Step 1 - Select the queue

Pull rows from `.state/engagements.md` where `type` is `prospect` and `stage` is `02` and the notes block has no role recorded.

Cap the run at 10 prospects. Enrichment done properly takes 10 to 20 minutes each. A run of 40 becomes a run of shallow guesses.

## Step 2 - Find the buyer

For each prospect, find the person currently holding a title from the buyer list in section 2.

Source order. Stop at the first source that gives you a dated answer.

1. **The organisation's own leadership or about page.** Primary, and usually current.
2. **Statutory filings.** Director appointments and resignations are dated and legally filed. In the UK, the public company register. This is the only source that tells you when someone arrived.
3. **Press releases and trade press appointment notices.** Dated, and often say what the person was brought in to do, which is worth more than the title.
4. **Professional network profile.** Check the start date on the current role, not just the title.
5. **Conference speaker bios and podcast appearances.** Slower, and richer. This is where you find out what they actually care about, which is what `outreach` needs.

Record for each: name, exact title, the date the source shows them in post, and the source URL.

**Tenure check.** If the newest evidence for the role is more than 12 months old, mark confidence `low` and say so. If it is more than 24 months old, treat the role as unverified and put verifying it into `next_action`.

**New in post is a signal.** Anyone under six months in the job is disproportionately reachable. They are still forming a view, they are looking for outside input, and they have not yet inherited the incumbent's suppliers. Record it in the `signal` column with its date.

## Step 3 - Find the blocker

Find the person in the blocker role from section 2. Same sources, same rules.

You are not writing to them. You need to know they exist and what they care about, because they are why deals stall at month two.

## Step 4 - Classify the route in

One of four, and be strict about the boundaries.

| Route | Test | What to record |
| --- | --- | --- |
| `warm` | A specific named person would make an introduction if asked | Who, and how they know each other |
| `semi-warm` | A shared context exists that both parties would recognise - same association, same event, same closed community, a public exchange | The context, with a URL or a date |
| `public` | They publish, post or speak, so there is something real to respond to | What they published, with a URL and a date |
| `cold` | None of the above | Nothing |

Check section 9 for warm routes before anything else. Ask the user directly rather than inferring from public data. Their actual network is not fully visible online and never will be.

If the route is `cold`, say so plainly. Cold outreach into a market with no signal and no route is the lowest-yield activity in this whole system. Recommend either finding a route or dropping the prospect, and let the user choose.

## Step 5 - Contact address

Only after the role is verified. This step is a decision, not a lookup.

**Allowed:**

- An address published by the organisation for business contact.
- An address the person has published themselves in a professional context.
- Resolution through the local OpenOutreach copy, which is what its email-finder integration is for. Use a burner account for anything needing a platform login, because automation risks restriction or a permanent ban and the account your reputation lives on is not the one to risk. Named sessions keep them apart. See the burner section and the credentials rule at the top of `INTEGRATIONS.md`. This skill never reads, copies or echoes that tool's env file.
- A platform message, where the platform is intended for professional contact.
- An introduction, which needs no address at all and works better.

**Not allowed, ever:**

- Constructing an address from a pattern, verified or not. Guessed addresses damage sending reputation, and a bounce on a first contact is a permanently wasted approach.
- Personal addresses, personal phone numbers, home addresses.
- Anything scraped from a members-only area or from behind a login.
- Anything from a leaked or purchased list of unknown origin.

**Record the lawful basis.** One line in the notes: where the address came from, and why contacting this person about this subject is a legitimate business interest. If that sentence is hard to write, do not write the email. Under GDPR you need this recorded before you send, and under CAN-SPAM you need a working opt-out in the message itself. `INTEGRATIONS.md` covers the rest. This repo is not legal advice.

## Step 6 - Write it back

Update the prospect's notes block in `.state/engagements.md`:

```markdown
### halbrook-foods

- buyer: <name>, <exact title>, in post since <YYYY-MM> (source: <url>, confidence: high)
- blocker: <name>, <exact title> (source: <url>)
- route: warm - <named person> worked with the buyer at <organisation> until 2023
- address: <address> (source: <url>, basis: published business contact)
- what they care about: <one line, sourced>
```

Update the row:

- `next_action`: `Draft first contact via <route>` if a signal exists, otherwise `Watch for a signal`
- `signal`: fill it if step 2 found one, with its date
- `due`: today plus 7 days
- Do not change `stage` yet. Stage `03` starts when a message is drafted.

## Delegation

Send the research to the researcher agent (`agents/researcher.md`). Brief it with: the prospect list, the buyer and blocker titles from section 2, the source order above, and the row cap. It returns a sourced table and writes nothing. You do the writing and the route classification, because route classification needs section 9 and the researcher does not read it.

## Output format

```
Enriched: <n> of <n> prospects
Buyer verified: <n> high, <n> medium, <n> low confidence
Blockers identified: <n>
Routes: <n> warm, <n> semi-warm, <n> public, <n> cold
New in post (under 6 months): <n> - these go first
Addresses resolved: <n>

Could not verify: <ids and why>
Next: run signal-watch on the cold ones, outreach on the rest.
```

## Rules

- No fact without a source URL and a date.
- Never construct an email address.
- Never record a personal phone number or home address.
- Never write to `PRACTICE.md` from this skill. Prospect data lives in `.state/`.
- Never mark a route `warm` on inference. Only the user can confirm a warm route.
- If two people hold plausible versions of the buyer title, record both and say which one you would write to and why. Do not silently pick.
- Delete on request. If anyone asks to be removed, remove the row and the notes block the same day.

## Judgement the user has to make, not you

- Whether a warm route is one they will actually spend. Asking a contact for an introduction costs them something.
- Whether to approach the buyer or the blocker first. Depends on the organisation's politics, which is not in any source.
- Whether a cold prospect is worth pursuing at all.

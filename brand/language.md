# Language

Rules for anything a client reads. `proposal`, `deliverable`, `case`, `session-note`, `invoice` and the quarter close all point here.

A document that reads as machine-written costs you the thing the document was for. The buyer does not think "this was generated". They think "this person did not spend long on me", and then they read the fee with that in mind.

Every rule below is a check, not a preference. Run it against the draft and count. A reviewer who has never seen the document should reach the same verdict you did.

## The eight checks

### 1. No em-dashes or en-dashes

Zero. Not one. They are the single strongest tell and no client document needs either.

Use a spaced hyphen for a break in thought, a comma where a comma works, or two sentences where the thought was really two thoughts.

```bash
LC_ALL=C grep -n $'\xe2\x80\x94\|\xe2\x80\x93' <file>   # no output is the pass
```

**Pass:** `The line stopped twice in August - both times on the same changeover.`
**Fail:** the same sentence with a long dash in the middle of it.

### 2. No throat-clearing before the first fact

The first sentence carries information. Anything that warms up to the information gets cut, and the sentence after it becomes the first sentence.

Search the draft for these openers and delete every one:

```
It is worth noting        In today's landscape       As we all know
In this document we       Before we begin            It goes without saying
I wanted to reach out     Let's dive in              At the end of the day
In an era where           It's important to remember Simply put
```

**Check:** read the first sentence on its own. Does it state a fact, a number or a decision? If it only announces that facts are coming, cut it.

**Pass:** `Changeover time fell from 71 to 58 minutes between June and September.`
**Fail:** `It's worth noting that we have seen some encouraging movement on changeover time.`

### 3. Active voice, and a human subject doing something

Every sentence names who did the thing. Passive voice in a client document usually hides one of two things: that nobody did it, or that you did and would rather not say so.

**Check:** underline the subject of each sentence. Count how many are a person or a named team, and how many are a process, an initiative or nothing at all. Under half human subjects means rewrite.

**Pass:** `Your Operations Manager timed the changeover on five consecutive days.`
**Fail:** `Changeover timing was undertaken across a five-day period.`

The exception is the measure table, where the value is the subject and that is correct.

### 4. Specific over vague

Name the number, the date and the person's role. A sentence that survives with the specifics removed was not saying anything.

**Check:** take any claim in the document and delete the numbers from it. If it still reads as a complete sentence with the same meaning, it was decoration. Cut it or make it specific.

| Vague | Specific |
| --- | --- |
| significant improvement | 71 minutes to 58 minutes |
| recently | 22 September |
| the team | your Line 2 supervisors |
| stakeholders | your Financial Controller and the two shift leads |
| substantial savings | USD 240,000 a year, on their own figures |
| in the coming weeks | by 14 October |

Roles, never invented names. `stakeholders`, `leadership` and `the business` are all the same word for nobody.

### 5. Vary sentence length

Three medium sentences in a row is the rhythm of generated text. Break it.

**Check:** count the words in each sentence of any paragraph and write the counts in a row. Three consecutive sentences all between 15 and 25 words means rewrite one of them, short or long.

**Pass:** `Changeover time fell by 13 minutes. That is 41 hours of line time a quarter, on your own production log, and your Operations Manager signed off the count on 26 September. It holds.`

Sentences of 6, 28 and 2 words. A short sentence after a long one is the cheapest way to make a document read as written by a person.

### 6. Nothing that sounds like a pull-quote

Cut any sentence built to be extracted. It reads as marketing inside a document a client is paying for.

The shapes to delete:

- `X is not just Y, it is Z`
- `This is more than a report, it is a decision`
- `The real question is not what, but why`
- Anything with `transform`, `unlock`, `journey`, `leverage`, `at scale`, `game-changing`, `holistic`
- A one-sentence paragraph placed for emphasis where the sentence carries no fact
- A rhetorical question you then answer yourself

**Check:** could this sentence be lifted onto a website with no change? Then it belongs on a website, not here.

### 7. No emoji

None. Not in a heading, not in a status column, not in a bullet. A client document is not a chat message.

```bash
LC_ALL=C grep -n $'\xf0\x9f' <file>   # no output is the pass
```

Status goes in words: `open`, `done`, `dropped`, `blocked`. Those sort, search and print. An icon does none of the three.

### 8. Write from the reader's side

The document says what the reader gets, decides or has to do. Not what you did to produce it, and never what a system did.

**Check:** count sentences that start with or centre on the practice. `We ran`, `I analysed`, `Our process`, `This engagement has delivered`. If they outnumber the sentences about the client's position, rewrite the document from the other end.

| Your side | Their side |
| --- | --- |
| We conducted a full diagnostic across three sites | Three of your five sites lose the same hour every Monday |
| Our methodology was applied over six sessions | You now have a changeover time you can hold at 58 minutes |
| This report summarises our findings | Two decisions are waiting on you, both on page one |
| The system generated a measure table | Your three measures, with the source for each |

The last row is the one that matters most. A client document never mentions the machinery that made it, and never carries an attribution line for one.

## The one-minute review

Before anything goes out, in this order:

1. Run the two greps. Dashes, then emoji. Both silent.
2. Read the first sentence alone. Fact, number or decision, or cut it.
3. Read the last paragraph alone. Does the reader know what they do next?
4. Count word lengths in the longest paragraph. Break the run if there is one.
5. Delete the most quotable sentence in the document. Read it again. It is almost always better.

Step 5 feels wrong the first three times.

## Where this does not apply

`## Discussion` in a session note and the notes block in `.state/engagements.md` are working text and nobody outside the practice reads them. Write those however you think fastest.

Client verbatim is never edited to satisfy anything on this page. If a client said it with a long dash in it, it keeps the long dash, because a quote is evidence and evidence is not tidied. That rule outranks every rule above and `session-note` states it in the same terms.

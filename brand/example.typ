// RETAINER - a worked example of the template.
//
// Compile it and you have a document:
//   typst compile brand/example.typ brand/example.pdf
//
// Everything in it is invented. Copy this file, change the arguments and the
// body, and delete the parts you do not need. That is the intended workflow
// and it is why the example is a real document rather than a skeleton.

#import "document.typ": document, q, measures, callout

#show: document.with(
  title: "Month two",
  client: "Halbrook Foods",
  kind: "Note",
  date: "30 September 2026",
  author: "Ali Shan",
  reference: "halbrook-foods",
  summary: [
    Changeover time on lines 2 and 3 is down from 71 minutes to 58. The weekly
    yield report now reaches the shift supervisors on Monday rather than Friday
    afternoon, which is what moved it. Nothing has reached margin yet and
    nothing should be expected to before December.
  ],
)

= What happened

The changeover sequence on lines 2 and 3 was rewritten with the shift
supervisors rather than for them. Three timed instances on 22, 24 and 26
September gave a median of 58 minutes against a baseline median of 71.

The yield report moved from Friday to Monday. That was twenty minutes of the
Financial Controller's time and it is the most useful thing done so far.

= Where the measures stand

#measures((
  ("Gross margin by product family", "22.4%", "-", "the accounting system, monthly pack, p4"),
  ("Median changeover time", "71 min", "58 min", "Timed, 22-26 Sep 2026"),
  ("What the team says happens", "4 sentences", "-", "Re-cut due December"),
))

Margin is blank rather than flat, deliberately. The ledger definition is a
trailing twelve months, so it cannot move meaningfully inside two months and a
number here would be noise presented as progress.


= In their words

#q(who: "Line Manager, Line 2")[
  "We used to find out at the end of the week. Now we find out while we can
  still do something about it."
]

= What is open

#callout[
  *Waiting on you.* Read access to the management accounts pack, granted by the
  Financial Controller, was due on 12 September. Without it the December re-cut
  has no margin figure and the engagement ends with two measures, not three.
]

= Next

Session four on 21 October, ninety minutes, at the Wakefield site. The one
thing to decide in it is whether line 1 comes into scope now that it is not
being decommissioned.


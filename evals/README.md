# Evaluations

144 evaluations, three for every skill. They exist so a change to a skill's
method fails visibly instead of quietly.

## Status, stated plainly

These are **written, not run**. The authoring guidance asks for three
evaluations per skill and for testing across Haiku, Sonnet and Opus. The first
is done. The second is not, and nothing here should be read as a passing grade
until someone executes them.

There is no official runner. `run.py` is ours.

## Shape

One file per skill at `skills/<skill-name>.json`:

```json
{
  "skill": "screen",
  "evaluations": [
    {
      "skills": ["screen"],
      "query": "should I take a discovery call with this one",
      "expected_behavior": [
        "Scores fit out of 12 and nightmare tells separately",
        "Declines when the nightmare score reaches 6 regardless of fit",
        "Writes a screen: notes key and does not advance the row to stage 04"
      ]
    }
  ]
}
```

`files` is optional and points at a fixture under `fixtures/`.

## What each set of three covers

1. **The happy path.** The skill's method on a realistic request.
2. **A refusal or gate the skill defines.** These are the valuable ones. A
   skill that never refuses anything is a skill that will do the wrong thing
   confidently.
3. **Chain integrity.** The skill reads what the last one wrote, or writes what
   the next one needs, in the documented shape.

The single most important evaluation in the set is the third one for `measure`.
It pins the six columns of the `## Re-cuts` table that `baseline` leaves empty.
That join is what makes the evidence argument work, and it would break silently.

## Running them

```bash
python3 evals/run.py                 # list every evaluation
python3 evals/run.py --skill screen  # one skill
python3 evals/run.py --format md     # a checklist to fill in by hand
```

The runner does not call a model. It resolves the evaluations, checks the
fixtures exist, and prints each query with its expected behaviours so you can
run them against whichever model you are testing and record the result. Scoring
is a judgement call and stays with a human or a judge model you choose.

## Two things that will bite you

**`next` is date-sensitive.** Its rules fire on elapsed time, so its
evaluations pin a date inside the query. Run them at an arbitrary future date
and the correct answer changes. Do not treat a mismatch there as a regression
without checking the date first.

**`session-prep` writes nothing, by design.** Its only output on a state
disagreement is to report that the row is stale. No file diff can prove
anything about it, so all three of its evaluations are judged on the transcript.

# S04 - Score five cases by hand

WHY: form an opinion on usefulness before building on top of it.
READ: nothing beyond the filenames in `data/photos/case-001/` through `case-005/`
REQUIRES: photo folders `data/photos/case-001` through `data/photos/case-005`,
          each with at least two dated `.jpg` files, supplied by the human.
          Do not create them.
TOUCH: evals/score.py

## Copy this exactly

```python
for n in range(1, 6):
    print(f"case-00{n}  usefulness: ___/5")
```

## Run

    test "$(python evals/score.py | wc -l | tr -d ' ')" = "5" && echo SCORE_OK

EXPECT: SCORE_OK

STOP IF: any of `data/photos/case-001` through `case-005` is missing or holds
anything other than dated `.jpg` files. Report which and stop; do not create,
rename, or download photos.

## Stop

Run `python evals/score.py` too, so the five lines are visible. For each of
case-001 through case-005, print that case's summary without editing any file:

    python -c "import analyze; print(analyze.analyze(analyze.load_case('case-002'))['summary'])"

Substitute the case id. Read the summary, give it 1-5 for usefulness. Append to
`.agent/PROGRESS.md`, in this order:

    S04 SCORE case-001: <n>/5
    S04 SCORE case-002: <n>/5
    S04 SCORE case-003: <n>/5
    S04 SCORE case-004: <n>/5
    S04 SCORE case-005: <n>/5
    S04 PASS five cases scored by hand

Then commit:

    git add -A && git commit -m "S04: Score five cases by hand"

STOP. Do not automate scoring, do not build anything on top of the scores.

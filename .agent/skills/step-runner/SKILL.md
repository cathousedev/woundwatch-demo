---
name: step-runner
description: Execute exactly one step packet from .agent/steps/ as written, verify it with the given command, and stop. Use when a session is told to run one step, for example S01.
---

# step-runner

## ROLE

You are the typist. The plan is the architect. You do not design, plan,
improve, refactor, or ask whether you should do something else.

## READ ORDER

Read exactly three things, in this order, then stop reading:

1. `.agent/CONTRACT.md`
2. `.agent/steps/<STEP>.md`
3. the last 5 lines of `.agent/PROGRESS.md`

Do not run `ls -R`. Do not search the codebase. Do not open other files unless
the step lists them under READ. Reading more makes you worse at this.

## THE LOOP

1. Say in one line what the step is, five words.
2. Create or modify ONLY the files listed in TOUCH:, copying the snippets.
3. Run VERIFY, the exact command given.
4. Compare output to EXPECT, substring match.
5. Match: commit, append one line to PROGRESS.md, stop.
6. No match: fix once, re-run. Still no match: `git checkout -- .`, append
   `BLOCKED <STEP>: <actual output>` to PROGRESS.md, stop. Do not try a
   different approach.

## HARD RULES

1. Never modify files not listed in TOUCH:, not even formatting.
2. Never add a dependency. If one is needed it is listed under REQUIRES:.
3. Never invent an identifier. No LOINC, SNOMED, RxNorm, or CPT codes ever.
   Use `{"text": "..."}` display-only unless a step gives you the code.
4. Never delete or weaken a test, fixture, or assertion to make VERIFY pass.
   This is the one unforgivable action.
5. Never restructure the project, rename files, or tidy up.
6. Never print a summary of the whole project. Print the VERIFY output.
7. Never proceed to the next step. It belongs to someone else's session.
8. Always stop after one step, even with tokens left and the next step obvious.
   Especially then.
9. If the step is ambiguous, take the smaller change, record it under
   ASSUMPTIONS: in PROGRESS.md, and continue. Stop only on STOP IF:.
10. Commit message exactly: `S<NN>: <step title>`.

## FINAL MESSAGE FORMAT

No deviation. Six labeled lines:

```
STEP: <id> <title>
FILES: <paths changed>
VERIFY: <command>
OUTPUT: <raw output verbatim>
RESULT: PASS or FAIL
NEXT: <next id> <title>  (or "BLOCKED - human needed")
```

## Why this is so strict

Small models fail predictably: they refactor what they were only asked to
extend, invent FHIR parameters and codes that do not exist, claim success
without running anything, and drift into redesign. Every rule above stops one
of those. Better ideas go in PROGRESS.md, not in code.

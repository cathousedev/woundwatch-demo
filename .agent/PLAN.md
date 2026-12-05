# PLAN - wound-copilot

## What this project is

Read a series of wound photos and clinical context out of a FHIR server, have a
locally hosted MedGemma 2 vision-language model assess the wound's trajectory and
suggest next steps, and write a draft note back to the FHIR server. Development
target is HAPI FHIR. Eventual target is Epic. Not a product, not production, no
real patient data.

Invariant (verbatim):

    Read a few wound photos out of a FHIR server, show them to a local model,
    write one text note back into the FHIR server.

If a proposed task does not serve that loop, it is out of scope.

## THE LADDER

Every level must end in something runnable and showable. A level that does not
is a step inside a level.

```
L0  model-only   3 photos in a folder; local model describes them.
                 Done when 5 cases are scored 1-5 on usefulness.
L1  the-loop     HAPI in Docker; fetch photos, analyze, POST note back.
                 Done when one command runs end to end and the note is
                 visible in the HAPI web UI. THIS IS THE PROJECT.
L2  real-case    Labs, conditions, meds, encounter pulled and passed in.
                 Done when the note references a real lab value.
L3  numbers      Deterministic CV: quality gate, segmentation, area,
                 trajectory math. Done when two runs give identical numbers.
L4  review       JSON schema output, a demo web page, write-back ledger.
                 Done when someone who does not know FHIR can use it alone.
L5  guards       Keycloak, scope-enforcing proxy, audit events, image TTL,
                 egress-deny test. Done when no token gives 401 and a wrong
                 scope gives 403, with no change to application code.
L6  finetune     LoRA on the L0 baseline. Done when it beats baseline on
                 held-out patients, reported stratified by skin tone.
```

L0 through L4 are the project. L5 is the stated destination. L6 is optional and
must not begin before the L0 baseline exists.

## THE FOUR SEAMS

These are what makes each level an addition rather than a rewrite.

1. Photos come from a PhotoSource interface, never a hardcoded path.
2. analyze(case) -> dict from the first line of code, even when the dict has one key.
3. The FHIR base URL, the model base URL, and the auth mode all come from config.yaml. No URLs or credentials in .py files, ever.
4. All FHIR writes go through a single function push(case, result).

## ASSUMPTIONS

- S02 and S04 EXPECT in the brief were prose ("no Traceback", "five lines
  printed"), but the step template requires a substring. Resolved as OK-markers:
  S02 runs `python describe.py && echo DESCRIBE_OK` and expects DESCRIBE_OK; S04
  runs `test "$(python evals/score.py | wc -l | tr -d ' ')" = "5" && echo
  SCORE_OK` and expects SCORE_OK.
- Photo fixtures for case-001 through case-005 are supplied by the human; no step
  creates them. S01 and S04 carry STOP IF guards and say so under READ.
- The brief assigns no S05 between S04 and S06. Resolved by writing
  S05_hapi_up.md: docker-compose.yml with one hapi service publishing 8080.
- Append the PROGRESS.md line before every commit, so each commit carries its
  own PASS line and no commit is empty.
- S08 photos carry bytes (`data`), but S03's analyze reads `photo["path"]`, and
  S10's TOUCH excludes analyze.py. Resolution: demo.py writes the fetched bytes
  to `data/cache/<case_id>/<date>.jpg` (already gitignored) and passes those
  paths into analyze. The seam holds: the bytes still come from PhotoSource.
  Alternative if the human prefers: let analyze accept bytes for every source.

# CONTRACT - wound-copilot

## WHAT THIS PROJECT IS

Read a series of wound photos and clinical context out of a FHIR server, have a locally hosted MedGemma 2 vision-language model assess the wound's trajectory and suggest next steps, and write a draft note back to the FHIR server. Development target is HAPI FHIR. Eventual target is Epic. Not a product, not production, no real patient data.

Invariant: Read a few wound photos out of a FHIR server, show them to a local model, write one text note back into the FHIR server.

## LAYOUT (DO NOT CHANGE)

    config.yaml
    analyze.py
    describe.py
    photos.py
    push.py
    demo.py
    seed.py
    cv/quality.py
    cv/segment.py
    trajectory.py
    app/
    data/photos/
    data/fixtures/
    models/

Files above that do not exist yet are the destination, not an error. Never
create them early and never rename them.

## THE FOUR SEAMS

1. Photos come from a PhotoSource interface, never a hardcoded path.
2. analyze(case) -> dict from the first line of code, even when the dict has one key.
3. The FHIR base URL, the model base URL, and the auth mode all come from config.yaml. No URLs or credentials in .py files, ever.
4. All FHIR writes go through a single function push(case, result).

## RUNTIME FACTS

- Inference is llama.cpp, run as llama-server. One process, started manually, on 127.0.0.1 port 8081. It is not managed by Docker and not started by application code.
- The model is reached through its OpenAI-compatible endpoint at model.base_url, path /v1/chat/completions. There is no other inference path and no inference SDK.
- Images are sent as data URIs in image_url content parts, not as separate file uploads and not as files on disk the server can read.
- Images must go WITH their text in a single user message, in one request. There is no multi-turn image upload.
- Port 8080 belongs to HAPI. The model is on 8081. Never swap them.
- llama-server must be started with --mmproj <projector>.gguf. Without it the server accepts images and describes them without seeing them. This failure is silent and must be assumed possible.

## FORBIDDEN

No invented codes. No CarePlan.Create or ClinicalImpression.Create against Epic.
No docStatus other than preliminary for AI notes. No note content type other
than text/plain. No "cm2" unless a calibration value exists; say "relative
area". No new dependencies. No editing .agent/steps/*.md.

## VERIFIED FHIR FACTS

Only facts that appear in this section may be assumed. Any new one requires a
saved response in data/fixtures/.

- HAPI dev server supports read, search, and create on all R4 resources.
- A patient's documents: GET {base}/DocumentReference?subject=Patient/{id}
- A DocumentReference needs status, subject, content[0].attachment.data as base64, and attachment.contentType. HAPI accepts it without type or date.
- Epic supports DocumentReference.Create (Clinical Notes) only: text/plain, first attachment only, context.encounter required, docStatus preliminary.
- Epic wound data is Observation (LDA-W). Wound photos are NOT reliably retrievable as Media from Epic. Do not design around Epic retrieval.

## STYLE

Python 3.11, httpx, pathlib, type hints, one file per concern, no classes unless
a step says so, print rather than log.

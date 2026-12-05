# S09 - Push a draft note

WHY: completes the loop. This is the project.
READ: `.agent/CONTRACT.md`, sections VERIFIED FHIR FACTS and FORBIDDEN
REQUIRES: httpx, pyyaml; HAPI on localhost:8080 with Patient/wound-demo-1 seeded
TOUCH: push.py

## Copy this exactly

```python
import base64

from fhir import client


def push(case: dict, result: dict) -> str:
    text = result["summary"].strip() + "\n"
    body = {
        "resourceType": "DocumentReference",
        "status": "current",
        "docStatus": "preliminary",
        "subject": {"reference": case["patient_ref"]},
        "description": "AI draft - requires clinician review",
        "content": [
            {
                "attachment": {
                    "contentType": "text/plain",
                    "data": base64.b64encode(text.encode("utf-8")).decode("ascii"),
                }
            }
        ],
    }
    created = client.post("/DocumentReference", body)
    return f"DocumentReference/{created['id']}"


if __name__ == "__main__":
    ref = push(
        {"patient_ref": "Patient/wound-demo-1"},
        {"summary": "Test note written by push.py. No clinical content."},
    )
    print("created", ref)
```

No type, no context, no encounter, no HTML, no markdown wrapper around the text.

## Run

    python push.py

EXPECT: created DocumentReference/

## Stop

Append to `.agent/PROGRESS.md`:

    S09 PASS push writes one plain-text draft note

Then commit:

    git add -A && git commit -m "S09: Push a draft note"

STOP. Do not read the note back, do not loop over results, do not add metadata.

# S07 - Seed a patient and photos

WHY: the loop needs something to read.
READ: `.agent/CONTRACT.md`, section VERIFIED FHIR FACTS; nothing beyond the
      filenames in `data/photos/case-001/`
REQUIRES: httpx, pyyaml; HAPI answering on localhost:8080; two dated `.jpg`
          files in `data/photos/case-001/`, supplied by the human
TOUCH: seed.py

## Copy this exactly

```python
import base64
from pathlib import Path

from fhir import client

PATIENT_ID = "wound-demo-1"
PHOTO_DIR = Path("data/photos/case-001")


def main() -> None:
    client.put(
        f"/Patient/{PATIENT_ID}",
        {"resourceType": "Patient", "id": PATIENT_ID, "active": True},
    )
    count = 0
    for photo in sorted(PHOTO_DIR.glob("*.jpg")):
        document_id = f"photo-{photo.stem}"
        client.put(
            f"/DocumentReference/{document_id}",
            {
                "resourceType": "DocumentReference",
                "id": document_id,
                "status": "current",
                "subject": {"reference": f"Patient/{PATIENT_ID}"},
                "type": {"text": "Wound photograph"},
                "content": [
                    {
                        "attachment": {
                            "contentType": "image/jpeg",
                            "data": base64.b64encode(photo.read_bytes()).decode("ascii"),
                        }
                    }
                ],
            },
        )
        count += 1
    print("seeded", count)


if __name__ == "__main__":
    main()
```

Client-supplied ids make re-runs safe: both 200 and 201 count as success, and
`client.put` raises only on non-2xx. Do not add context, encounter, or author.

## Run

    python seed.py

EXPECT: seeded 2

## Stop

Append to `.agent/PROGRESS.md`:

    S07 PASS patient and two photo documents seeded

Then commit:

    git add -A && git commit -m "S07: Seed a patient and photos"

STOP. Do not add a date, encounter, or third document.

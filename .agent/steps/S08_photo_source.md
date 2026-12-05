# S08 - Photo source seam

WHY: seam 1. photos come from somewhere pluggable.
READ: `.agent/CONTRACT.md`, section THE FOUR SEAMS
REQUIRES: httpx, pyyaml; HAPI on localhost:8080 with S07 already seeded
TOUCH: photos.py

## Copy this exactly

```python
import base64
from pathlib import Path

from fhir import client

PHOTO_DIR = Path("data/photos")


class PhotoSource:
    def get(self, case_id: str) -> list[dict]:
        raise NotImplementedError


class FolderPhotoSource(PhotoSource):
    def get(self, case_id: str) -> list[dict]:
        photos = []
        for path in sorted((PHOTO_DIR / case_id).glob("*.jpg")):
            photos.append(
                {
                    "name": path.stem,
                    "date": path.stem,
                    "data": path.read_bytes(),
                }
            )
        return photos


class FhirPhotoSource(PhotoSource):
    def get(self, case_id: str) -> list[dict]:
        bundle = client.get(
            "/DocumentReference", {"subject": f"Patient/{case_id}", "_sort": "date"}
        )
        photos = []
        for entry in bundle.get("entry", []):
            document = entry["resource"]
            attachment = document["content"][0]["attachment"]
            photos.append(
                {
                    "name": document["id"],
                    "date": document["id"].removeprefix("photo-"),
                    "data": base64.b64decode(attachment["data"]),
                }
            )
        return photos


if __name__ == "__main__":
    found = FhirPhotoSource().get("wound-demo-1")
    print("fetched", len(found))
    print([photo["date"] for photo in found])
```

Both sources return the same three keys. The date of a FHIR photo is the part of
its id after `photo-`, because S07 did not store a date. Do not add one.

## Run

    python -m photos

EXPECT: fetched 2

## Stop

Append to `.agent/PROGRESS.md`:

    S08 PASS PhotoSource reads folder and FHIR

Then commit:

    git add -A && git commit -m "S08: Photo source seam"

STOP. Do not add filtering, sorting options, or a factory.

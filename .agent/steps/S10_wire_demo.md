# S10 - Wire the demo command

WHY: one command that does the whole thing.
READ: `.agent/CONTRACT.md`, section THE FOUR SEAMS
REQUIRES: httpx, pyyaml; HAPI on localhost:8080 with S07 seeded; llama-server
          on 127.0.0.1:8081 with `--mmproj` loaded
TOUCH: demo.py, Makefile

## Copy this exactly

`demo.py`, complete file:

```python
import sys
from pathlib import Path

from analyze import analyze
from photos import FhirPhotoSource
from push import push


def main(patient_id: str) -> str:
    cache = Path("data/cache") / patient_id
    cache.mkdir(parents=True, exist_ok=True)
    photos = []
    for photo in FhirPhotoSource().get(patient_id):
        path = cache / f"{photo['date']}.jpg"
        path.write_bytes(photo["data"])
        photos.append({"path": str(path), "date": photo["date"]})
    case = {
        "case_id": patient_id,
        "patient_ref": f"Patient/{patient_id}",
        "photos": photos,
    }
    return push(case, analyze(case))


if __name__ == "__main__":
    print("created", main(sys.argv[1]))
```

Why the cache: photos arrive from FHIR as bytes, but `analyze` (S03) reads
`photo["path"]`. demo.py writes the fetched bytes to the gitignored
`data/cache/` and passes those paths in. Do not change analyze.py.

In `Makefile`, replace only the existing `demo1` target with:

```make
demo1:
	python demo.py wound-demo-1
```

Do not change `up`, `down`, or `smoke`.

## Run

    make demo1

EXPECT: created DocumentReference/

## Stop

Append to `.agent/PROGRESS.md`:

    S10 PASS make demo1 fetches, analyzes, and posts

Then commit:

    git add -A && git commit -m "S10: Wire the demo command"

STOP. Do not add flags, error handling, or a second command.

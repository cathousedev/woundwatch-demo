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

from analyze import analyze
from photos import FhirPhotoSource
from push import push


def main(patient_id: str) -> str:
    case = {
        "case_id": patient_id,
        "patient_ref": f"Patient/{patient_id}",
        "photos": FhirPhotoSource().get(patient_id),
    }
    return push(case, analyze(case))


if __name__ == "__main__":
    print("created", main(sys.argv[1]))
```

Photos are bytes from PhotoSource to `analyze` to `push`. demo.py writes no
files and creates no directories: nothing touches disk at demo time. Do not
change `analyze.py`.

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

# S01 - Walk the photo folder

WHY: prove the seam before any model or network code exists.
READ: nothing beyond the filenames in `data/photos/case-001/`
REQUIRES: two `.jpg` files in `data/photos/case-001/` whose filenames are dates,
          for example `2026-11-05.jpg` and `2026-11-12.jpg`. Supplied by the
          human. Do not create them.
TOUCH: analyze.py

## Copy this exactly

```python
from pathlib import Path

PHOTO_DIR = Path("data/photos")


def load_case(case_id: str) -> dict:
    folder = PHOTO_DIR / case_id
    photos = [
        {"name": p.stem, "date": p.stem, "data": p.read_bytes()}
        for p in sorted(folder.glob("*.jpg"))
    ]
    return {"case_id": case_id, "photos": photos}


def analyze(case: dict) -> dict:
    dates = [photo["date"] for photo in case["photos"]]
    return {"n_photos": len(dates), "dates": dates}


if __name__ == "__main__":
    case = load_case("case-001")
    print(f"{case['case_id']}: {len(case['photos'])} photos")
    print(analyze(case))
```

`data` is the canonical form of a photo. There is no path field, ever.

## Run

    python analyze.py

EXPECT: 'n_photos': 2

STOP IF: data/photos/case-001 contains anything other than exactly two .jpg
files whose stems are ISO dates. Report what is there and stop; do not create,
rename, or download photos.

## Stop

Append to `.agent/PROGRESS.md`:

    S01 PASS load_case and analyze seam in place

Then commit:

    git add -A && git commit -m "S01: Walk the photo folder"

STOP. Do not open S01a in this session.

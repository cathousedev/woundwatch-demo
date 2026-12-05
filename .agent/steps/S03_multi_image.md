# S03 - Analyze multiple images over time

WHY: the project is about change over time, not one photo.
READ: `.agent/CONTRACT.md`, section RUNTIME FACTS
REQUIRES: httpx, pyyaml; llama-server on 127.0.0.1:8081 with `--mmproj` loaded
TOUCH: analyze.py

## Copy this exactly

This is the complete new `analyze.py`. `load_case` and `PHOTO_DIR` are unchanged
from S01; only `data_uri` and `analyze` are new.

```python
import base64
from pathlib import Path

import httpx
import yaml

PHOTO_DIR = Path("data/photos")

CONFIG = yaml.safe_load(Path("config.yaml").read_text())
MODEL_BASE_URL = CONFIG["model"]["base_url"].rstrip("/")
MODEL_NAME = CONFIG["model"]["name"]


def load_case(case_id: str) -> dict:
    folder = PHOTO_DIR / case_id
    photos = [
        {"name": p.stem, "date": p.stem, "data": p.read_bytes()}
        for p in sorted(folder.glob("*.jpg"))
    ]
    return {"case_id": case_id, "photos": photos}


def data_uri(data: bytes) -> str:
    return "data:image/jpeg;base64," + base64.b64encode(data).decode("ascii")


def analyze(case: dict) -> dict:
    dates = [photo["date"] for photo in case["photos"]]
    prompt = (
        f"This case has {len(dates)} wound photos, in date order: "
        + ", ".join(dates)
        + ". What changed between the first photo and the last photo? "
        "Refer to the dates. Do not diagnose. Do not estimate area."
    )
    content = [{"type": "text", "text": prompt}]
    for photo in case["photos"]:
        content.append(
            {"type": "image_url", "image_url": {"url": data_uri(photo["data"])}}
        )
    payload = {
        "model": MODEL_NAME,
        "temperature": 0.1,
        "stream": False,
        "messages": [{"role": "user", "content": content}],
    }
    response = httpx.post(
        f"{MODEL_BASE_URL}/v1/chat/completions", json=payload, timeout=600
    )
    response.raise_for_status()
    text = response.json()["choices"][0]["message"]["content"]
    return {"case_id": case["case_id"], "summary": text}


if __name__ == "__main__":
    print(analyze(load_case("case-001"))["summary"])
```

Photos are bytes in every case dict. No `.read_bytes()` here and no path
resolution.

## Run

    python analyze.py

EXPECT: 2026-

## Stop

Append to `.agent/PROGRESS.md`:

    S03 PASS multi-image summary references photo dates

Then commit:

    git add -A && git commit -m "S03: Analyze multiple images over time"

STOP. Do not score anything, do not add context, do not tune the prompt.

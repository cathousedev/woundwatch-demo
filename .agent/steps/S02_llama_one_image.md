# S02 - Describe one image with llama-server

WHY: find out whether the model says anything useful.
READ: `.agent/CONTRACT.md`, section RUNTIME FACTS
REQUIRES: httpx, pyyaml; a llama-server answering on 127.0.0.1:8081 with
          `--mmproj` loaded
TOUCH: describe.py

## Copy this exactly

```python
import base64
from pathlib import Path

import httpx
import yaml

CONFIG = yaml.safe_load(Path("config.yaml").read_text())
MODEL_BASE_URL = CONFIG["model"]["base_url"].rstrip("/")
MODEL_NAME = CONFIG["model"]["name"]


def data_uri(path: str) -> str:
    encoded = base64.b64encode(Path(path).read_bytes()).decode("ascii")
    return "data:image/jpeg;base64," + encoded


def describe(img: str, prompt: str) -> str:
    payload = {
        "model": MODEL_NAME,
        "temperature": 0.1,
        "stream": False,
        "messages": [
            {
                "role": "user",
                "content": [
                    {"type": "text", "text": prompt},
                    {"type": "image_url", "image_url": {"url": data_uri(img)}},
                ],
            }
        ],
    }
    response = httpx.post(
        f"{MODEL_BASE_URL}/v1/chat/completions", json=payload, timeout=300
    )
    response.raise_for_status()
    return response.json()["choices"][0]["message"]["content"]


if __name__ == "__main__":
    print(
        describe(
            "data/photos/case-001/2026-11-12.jpg",
            "Describe this wound in three sentences. Do not diagnose.",
        )
    )
```

## Run

    python describe.py && echo DESCRIBE_OK

EXPECT: DESCRIBE_OK

## Stop

Append to `.agent/PROGRESS.md`, in this order:

    S02 OUTPUT:
    <the raw text the script printed, verbatim>
    S02 PASS model described one wound photo

Then commit:

    git add -A && git commit -m "S02: Describe one image with llama-server"

STOP. Do not add photos, prompts, or retry logic.

# S06 - Config-backed FHIR client

WHY: every later step reaches FHIR through one place.
READ: `.agent/CONTRACT.md`, sections RUNTIME FACTS and VERIFIED FHIR FACTS
REQUIRES: httpx, pyyaml; HAPI answering on localhost:8080 (S05)
TOUCH: fhir/__init__.py, fhir/client.py

## Copy this exactly

`fhir/__init__.py` is an empty file. Create it with no content.

`fhir/client.py`:

```python
from pathlib import Path

import httpx
import yaml

CONFIG = yaml.safe_load(Path("config.yaml").read_text())
BASE_URL = CONFIG["fhir"]["base_url"].rstrip("/")
TIMEOUT = 30.0


def _url(path: str) -> str:
    return BASE_URL + "/" + path.lstrip("/")


def get(path: str, params: dict | None = None) -> dict:
    response = httpx.get(_url(path), params=params, timeout=TIMEOUT)
    response.raise_for_status()
    return response.json()


def post(path: str, body: dict) -> dict:
    response = httpx.post(_url(path), json=body, timeout=TIMEOUT)
    response.raise_for_status()
    return response.json()


def put(path: str, body: dict) -> dict:
    response = httpx.put(_url(path), json=body, timeout=TIMEOUT)
    response.raise_for_status()
    return response.json()


if __name__ == "__main__":
    print(get("/metadata")["resourceType"])
```

## Run

    python -m fhir.client

EXPECT: CapabilityStatement

## Stop

Append to `.agent/PROGRESS.md`:

    S06 PASS FHIR client reads base_url from config

Then commit:

    git add -A && git commit -m "S06: Config-backed FHIR client"

STOP. Do not add auth, retries, sessions, or a client class.

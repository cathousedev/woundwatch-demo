# S05 - Bring up the HAPI server

WHY: everything downstream needs a server to talk to.
READ: nothing
REQUIRES: docker
TOUCH: docker-compose.yml

## Copy this exactly

```yaml
services:
  hapi:
    image: hapifhir/hapi-fhir-jpaserver-starter:latest
    ports:
      - "8080:8080"
```

Do not add a database service, volumes, or environment variables. HAPI's
default embedded configuration is enough for L1.

## Run

    docker compose up -d && sleep 45 && curl -s http://localhost:8080/fhir/metadata | head -c 200

EXPECT: CapabilityStatement

## Stop

Append to `.agent/PROGRESS.md`:

    S05 PASS HAPI R4 answering on 8080

Then commit:

    git add -A && git commit -m "S05: Bring up the HAPI server"

STOP. Leave the container running. Do not seed, fetch, or write anything.

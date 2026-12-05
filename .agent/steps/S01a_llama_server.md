# S01a - Start the local llama.cpp server

WHY: S02 needs an endpoint to call.
READ: nothing
REQUIRES: llama.cpp binaries on PATH; the MedGemma 2 E4B weights GGUF and its
          mmproj projector already in models/
TOUCH: no files - this step changes no code and starts no service managed by
       the project

## Copy this exactly

This step is manual actions, not code. Do them in order.

1. Run: `ls -lh models/*.gguf`
   There must be a weights file of roughly 5 GB AND a separate file whose name
   contains "mmproj", roughly 1 GB. If either is missing, STOP and report which.
   Do not download anything.
2. Note both exact filenames.
3. In a separate terminal, start the server and leave it running:

       llama-server -m models/<weights>.gguf \
                    --mmproj models/<mmproj>.gguf \
                    -c 16384 -ngl 99 --jinja \
                    --host 127.0.0.1 --port 8081

   Substitute the real filenames. Do not change the port, do not omit
   `--mmproj`, do not add `--host 0.0.0.0`.
4. If it fails to load for memory reasons, drop `-c` to 8192, retry once, and
   record it in `.agent/PROGRESS.md` as `ASSUMPTIONS: llama-server needs -c 8192`.

## Run

    curl -s http://127.0.0.1:8081/v1/models | head -c 300

EXPECT: "id"

## Stop

Append to `.agent/PROGRESS.md`:

    S01a PASS llama-server up on 8081

Then commit:

    git add -A && git commit -m "S01a: Start the local llama.cpp server"

STOP. Leave the server running. Do not load photos or call it in this session.

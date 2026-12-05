# STEPS

`[ ]` not started  `[x]` pass  `[!]` blocked. One session runs one step. Files
under `.agent/steps/` are never edited by a step; only a gate may edit CONTRACT.

## L0 - model-only

- [ ] S01 - Walk the photo folder
- [ ] S01a - Start the local llama.cpp server
- [ ] S02 - Describe one image with llama-server
- [ ] S03 - Analyze multiple images over time
- [ ] S04 - Score five cases by hand
- [ ] G0 - Refresh the contract and tag

## L1 - the-loop

- [ ] S05 - Bring up the HAPI server
- [ ] S06 config loader and fhir/client.py (not yet written)
- [ ] S07 seed.py with a Patient and two photo DocumentReferences (not yet written)
- [ ] S08 photos.py with PhotoSource and FhirPhotoSource (not yet written)
- [ ] S09 push.py creating a DocumentReference (not yet written)
- [ ] S10 Makefile demo1 target (not yet written)
- [ ] G1 gate (not yet written)

## L2 - real-case

- [ ] labs (not yet written)
- [ ] conditions (not yet written)
- [ ] context.py (not yet written)
- [ ] phi.py (not yet written)
- [ ] prompt v2 (not yet written)
- [ ] second patient (not yet written)
- [ ] G2 gate (not yet written)

## L3 - numbers

- [ ] quality gate (not yet written)
- [ ] segmentation (not yet written)
- [ ] trajectory (not yet written)
- [ ] metric table (not yet written)
- [ ] calibration guard (not yet written)
- [ ] G3 gate (not yet written)

## L4 - review

- [ ] schema (not yet written)
- [ ] /api/case route (not yet written)
- [ ] demo page (not yet written)
- [ ] result cards (not yet written)
- [ ] precompute (not yet written)
- [ ] ledger (not yet written)
- [ ] G4 gate (not yet written)

## L5 - guards

- [ ] keycloak (not yet written)
- [ ] jwt proxy (not yet written)
- [ ] scope checks (not yet written)
- [ ] private_key_jwt (not yet written)
- [ ] audit events (not yet written)
- [ ] TTL purge (not yet written)
- [ ] egress-deny test (not yet written)
- [ ] G5 gate (not yet written)

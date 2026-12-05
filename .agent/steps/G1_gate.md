# G1 - Refresh the contract and tag

WHY: stop drift; make the next level start from truth.
READ: `.agent/CONTRACT.md`, section LAYOUT (DO NOT CHANGE)
REQUIRES: none
TOUCH: .agent/CONTRACT.md, .agent/PROGRESS.md

## Copy this exactly

No code. Do these in order.

1. List each directory and file named in CONTRACT LAYOUT. Compare it with what
   actually exists in the repository.
2. For each mismatch, edit that one line of CONTRACT LAYOUT to match reality.
   Change nothing else in the file: no wording, no sections, no reordering.
3. Append `G1 PASS contract refreshed` to `.agent/PROGRESS.md`.

## Run

    git add -A && git commit -m "G1: contract refresh" && git tag level-1 && git tag --list level-1

EXPECT: level-1

## Stop

Gate steps are the only steps permitted to edit `.agent/CONTRACT.md`. That is
deliberate: a step that needs the contract changed is a step that needs a
human.

STOP. Do not begin L2. Do not write S11. Do not fix anything you noticed.

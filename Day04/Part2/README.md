# Advent of Code 2026 – Day 4, Part 2 (Prolog)

This folder contains my solution for **Day 4 (Part 2)** of [Advent of Code 2026](https://adventofcode.com/2026), implemented in **Prolog**.

---

## Implementation Approach

The core idea is the exact same as in Part 1: we are looking for the shortest repeating list of instructions (`P`) where every known color falling into the same repeating slot (`% P`) matches, while `?` acts as a wildcard that never causes a conflict.

The difference in Part 2 comes down to two things:

1. **One giant barcode instead of separate lines:** Instead of solving each line on its own and adding the results up, we first read all lines, strip the whitespace/newlines, and glue them together into **one single long string** (`join_lines/2`). Then we run `min_period/2` just once on that whole string.
2. **A faster way to check the buckets:** In Part 1, checking for conflicts meant comparing pairs of characters against each other. On a single giant string (tens of thousands of characters long), comparing every pair takes way too long. So in Part 2, we actually keep a **slot table** (`slots(...)`) of length `P` initialized to `'?'`:
   - Loop through each character in the giant barcode once.
   - Ignore `'?'` characters since they never clash with anything.
   - Jump straight to the character's bucket (`(Index mod P) + 1`).
   - If that bucket is still `'?'`, save the color there.
   - If the bucket already has a color, check that the new one matches—otherwise this `P` fails immediately.

We still try `P = 1, 2, 3, ...` in order, and the very first `P` that makes it through the entire string without a clash is the answer.
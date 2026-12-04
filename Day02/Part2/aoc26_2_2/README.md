# Advent of Code 2026 – Day 2, Part 2 (Dart)

This repository contains my solution for **Day 2 (Part 2)** of [Advent of Code 2026](https://adventofcode.com/2026), implemented in **Dart**.

Continuing with Dart as a first-time user coming from **C#** and **TypeScript**, I completely changed my approach for Part 2 instead of mutating the input string in place.

---

## Implementation Approach

1. **Lookup Table by Color & Distance:** Prepared a structure (`bestChoices`) mapping each waypoint color (`r`, `o`, `y`, `g`, `b`, `v`) to the remaining colors sorted from longest to shortest travel distance (`6` down to `1`).
2. **Track Remaining & Rearranged Instructions:** Stored the available instructions in `remaining` and built the rearranged sequence in `rearranged` (`StringBuffer`) for verification and final output.
3. **Greedy Step Selection:** In each step of the loop, starting from waypoint `r`, picked the highest-distance candidate color still available in `remaining`, consumed one occurrence of that letter, added its distance to `totalDistance`, and updated the robot's current waypoint.
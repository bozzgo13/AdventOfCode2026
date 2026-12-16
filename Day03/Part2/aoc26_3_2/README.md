# Advent of Code 2026 – Day 3, Part 2 (C)

This folder contains my solution for **Day 3 (Part 2)** of [Advent of Code 2026](https://adventofcode.com/2026), implemented in **C**.

As expected, this part was a bit more challenging compared to Part 1, since squares can now be rotated at any angle rather than just being grid-aligned.

---

## Challenges & Bugs Encountered

1. **Counting parallelograms instead of squares:** Initially, I got a much higher count than expected because my offset calculation formed parallelograms rather than true $90^\circ$ corners.
2. **Grid boundary checks:** Another issue was not properly checking all grid boundaries (`0` to `N - 1` for both `x` and `y` coordinates), which led to unnecessary calculations and potential out-of-bounds array accesses when rotating upwards or to the left.

---

## Solution Approach

I fixed the square calculation by treating the segment between two `#` points $P_1(x_1, y_1)$ and $P_2(x_2, y_2)$ as a vector $(\Delta x, \Delta y) = (x_2 - x_1, y_2 - y_1)$, and rotating it by $90^\circ$ to $(-\Delta y, \Delta x)$ to find the exact coordinates of the remaining two vertices:

* $P_3 = (x_2 - \Delta y, y_2 + \Delta x)$
* $P_4 = (x_1 - \Delta y, y_1 + \Delta x)$

Before checking whether `#` trees exist at $P_3$ and $P_4$, I validate that both points lie strictly within the square grid bounds. Finally, since iterating over all ordered pairs of trees visits each valid square once for each of its 4 directed edges, I divide the total count by `4` at the end.
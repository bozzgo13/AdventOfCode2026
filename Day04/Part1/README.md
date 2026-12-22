# Advent of Code 2026 – Day 4, Part 1 (Prolog)

Prolog is quite an interesting programming language. It requires a different way of thinking compared to C#. In C#, we tell the program how we want it to solve the task, while in Prolog, we state what must be true with describing facts, rules, and conditions, and Prolog finds the path to a solution on its own using unification (in Prolog, unification is the process by which the language checks whether two terms/expressions can be made equal, and simultaneously makes them equal by binding free variables to the appropriate values) and backtracking.

In practice, this means that in C# you often write a loop, state, and a break, while in Prolog you often describe who or when a solution is valid, and let the search mechanism check the possibilities.


---

## Implementation Approach

The printer has a short list of instructions (say, length `P`) and loops over it until the barcode is long enough. Because of that, every character that lands on the same spot in the loop has to be the same color.

Question marks (`?`) are blanks that can be whatever you want, so they never cause a conflict.


Here's how I set out to do it step by step to find the shortest list of instructions:


1. Try length `1`, then `2`, then `3`, and so on up to the length of the line.
2. For the current length `P`, think of it as having `P` buckets (one for each spot in the instruction list).
3. Loop through the barcode and drop each known color into its bucket (you pick the bucket by counting in a circle: `0, 1, ..., P-1, 0, 1, ...` — in code that's just `% P`).
4. If any bucket ends up with **two different** colors (like `r` and `v`), that length won't work. If every bucket only has one color (or stays empty), that length is valid.
5. The first length that passes without any clashes is the answer for that line.

Do that for every line in the file and add the numbers up. You don't even need to build the final string or figure out what the `?`s stand for—checking that the buckets don't clash is enough.

---

## Useful Resources

Links that helped me

- https://www.swi-prolog.org/GetStarted.html
- https://www.youtube.com/watch?v=gJOZZvYijqk
- https://www.youtube.com/watch?v=SykxWpFwMGs
- https://lpn.swi-prolog.org/lpnpage.php?pagetype=html&pageid=lpn-htmlse45
- https://www.swi-prolog.org/pldoc/man?predicate=string_chars/2
- https://prolog.fri.uni-lj.si/pldoc/man?section=string-predicates
- https://www.swi-prolog.org/pldoc/man?predicate=read_line_to_string/2
- https://www.swi-prolog.org/pldoc/man?predicate=normalize_space/2
- https://learnprolog.com/negation-purity/

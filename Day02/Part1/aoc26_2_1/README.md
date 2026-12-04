
# Advent of Code 2026 – Day 2, Part 1 (Dart)

This folder contains my solution for **Day 2 (Part 1)** of [Advent of Code 2026](https://adventofcode.com/2026), implemented in **Dart**.

I chose Dart for today's challenge without having written a single line of it before. Coming from a background in **C#** and **TypeScript**, the syntax and concepts feel like a familiar blend of the two.

---

## Environment Setup

1. Installed the **Dart SDK**.
2. Installed the **Dart extension** for Visual Studio Code.
3. Created a new console project using the following command:

```bash
\Day02\Part1> dart create aoc26_2_1

```

This generated the standard project structure:

```text
Creating aoc26_2_1 using template console...

  .gitignore
  analysis_options.yaml
  CHANGELOG.md
  pubspec.yaml
  README.md
  bin\aoc26_2_1.dart
  lib\aoc26_2_1.dart
  test\aoc26_2_1_test.dart

Running pub get... (2.4s)
  Resolving dependencies...
  Downloading packages...
  Changed 50 dependencies!

Created project aoc26_2_1 in aoc26_2_1! In order to get started, run the following commands:

  cd aoc26_2_1
  dart run

```

---

## Implementation Approach

The core logic for solving the puzzle follows these steps:

1. **Read Input:** Load the entire input file into a single string.
2. **Define Sequence:** Create a reference sequence containing the characters `r`, `o`, `y`, `g`, `b`, `v`.
3. **Iterate & Count:** Loop through the input string character by character. For each character, traverse the reference sequence until a match is found while counting the steps.
4. **Circular Behavior:** Treat the reference sequence as a circular list—once the end of the sequence is reached, it wraps around back to the first element.

---

## Useful Resources

Since this was my first time using Dart, I relied on the following documentation and tutorials to get up to speed:

* **File I/O:** [Reading from Files in Dart](https://techielearn.com/tutorials/dart-programming/dart-and-file-io/reading-from-files)
* **String Iteration:** [How to iterate over a string char-by-char in Dart](https://stackoverflow.com/questions/9286885/how-to-iterate-over-a-string-char-by-char-in-dart) *(works similarly to C#)*
* **Language Basics & Collections:**
* [QuickRef – Dart](https://quickref.me/dart.html)
* [GeeksforGeeks – Variables and Keywords in Dart](https://www.geeksforgeeks.org/dart/variables-and-keywords-in-dart/)
* [Dart Tutorial – Collections Overview](https://www.dart-tutorial.dev/collections/collections-overview/)
* [Dart Tutorial – Lists](https://www.dart-tutorial.dev/collections/lists/)
* [GeeksforGeeks – Pick and Open Files from Storage](https://www.geeksforgeeks.org/flutter/flutter-pick-and-open-files-from-storage/)

import 'dart:io';

class LetterDistance {
  final String letter;
  final int distance;
  const LetterDistance(this.letter, this.distance);
}

void main() async {
  final file = File('input.txt');

  try {
    var input = (await file.readAsString()).trim();
    // var input = "rybryb"; // expected: 32

    if (input.isEmpty) {
      print("result: 0");
      return;
    }

    const bestChoices = {
      'r': [
        LetterDistance('r', 6),
        LetterDistance('v', 5),
        LetterDistance('b', 4),
        LetterDistance('g', 3),
        LetterDistance('y', 2),
        LetterDistance('o', 1),
      ],
      'o': [
        LetterDistance('o', 6),
        LetterDistance('r', 5),
        LetterDistance('v', 4),
        LetterDistance('b', 3),
        LetterDistance('g', 2),
        LetterDistance('y', 1),
      ],
      'y': [
        LetterDistance('y', 6),
        LetterDistance('o', 5),
        LetterDistance('r', 4),
        LetterDistance('v', 3),
        LetterDistance('b', 2),
        LetterDistance('g', 1),
      ],
      'g': [
        LetterDistance('g', 6),
        LetterDistance('y', 5),
        LetterDistance('o', 4),
        LetterDistance('r', 3),
        LetterDistance('v', 2),
        LetterDistance('b', 1),
      ],
      'b': [
        LetterDistance('b', 6),
        LetterDistance('g', 5),
        LetterDistance('y', 4),
        LetterDistance('o', 3),
        LetterDistance('r', 2),
        LetterDistance('v', 1),
      ],
      'v': [
        LetterDistance('v', 6),
        LetterDistance('b', 5),
        LetterDistance('g', 4),
        LetterDistance('y', 3),
        LetterDistance('o', 2),
        LetterDistance('r', 1),
      ],
    };

    // List of all available instructions (letters) to rearrange
    final remaining = input.split('');
    String currentWaypoint = 'r'; // Robot always starts at 'r'
    int totalDistance = 0;
    final rearranged = StringBuffer();

    for (int step = 0; step < input.length; step++) {
      final candidates = bestChoices[currentWaypoint]!;
      LetterDistance? chosen;

      for (final option in candidates) {
        if (remaining.contains(option.letter)) {
          chosen = option;
          break;
        }
      }

      if (chosen == null) {
        throw StateError(
          'No valid next instruction found for waypoint $currentWaypoint',
        );
      }

      remaining.remove(
        chosen.letter,
      ); // Consume one instance of the chosen letter
      rearranged.write(chosen.letter);
      totalDistance += chosen.distance;
      currentWaypoint =
          chosen.letter; // Robot moves to the next waypoint of this color
    }

    print("result: $totalDistance");
    print("rearranged: ${rearranged.toString()}");
  } catch (e) {
    print('Error: $e');
  }
}

import 'dart:io';

void main() async {
  final file = File('input.txt');

  try {
    final input = await file.readAsString();
    int counter = 0;

    List<String> list = [];

    // Add r, o, y, g, b, v entries
    list.add('r');
    list.add('o');
    list.add('y');
    list.add('g');
    list.add('b');
    list.add('v');

    //initial position is first element
    int position = 0;

    for (int i = 0; i < input.length; i++) {
      var char = input[i];
      while (true) {
        if (position == list.length - 1) {
          position = -1;
        }
        position++;
        counter++;

        if (list[position] == char) {
          break;
        }
      }
    }

    print("result $counter");
  } catch (e) {
    print('Error reading file: $e');
  }
}

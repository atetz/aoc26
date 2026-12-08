import 'dart:collection';

import 'package:collection/collection.dart';

List<List<String>> buildCommandList(
  List<String> buttons, {
  int maxCommands = 3,
}) {
  final commands = <List<String>>[];

  void build(List<String> prefix) {
    if (prefix.length == maxCommands) {
      commands.add(prefix);
      return;
    }
    for (final b in buttons) {
      build([...prefix, b]);
    }
  }

  build(const []);
  return commands;
}

int press(int digit, String button) {
  if (button == 'bksp') {
    return digit ~/ 10;
  }

  if (button.startsWith('*')) {
    final n = int.parse(button.substring(1));
    return digit * n;
  }

  if (button.startsWith('/')) {
    final n = int.parse(button.substring(1));
    return digit ~/ n;
  }

  if (button.contains('->')) {
    final [from, to] = button.split('->');
    return int.parse('$digit'.replaceAll(from, to));
  }

  if (button.contains('oct')) {
    return int.parse(digit.toRadixString(8));
  }

  return int.parse('$digit$button');
}

int part1(String input) {
  var buttons = input.trim().replaceAll('\n', '').split(' ');

  buttons = buttons.map((it) => it.replaceAll(RegExp(r'[\[\]]'), '')).toList();
  final startingButtons = RegExp(r'^\d+|^0->\d+');

  final commandList = buildCommandList(buttons)
      .where((c) => startingButtons.hasMatch(c.first))
      .toList();

  final numbers = <int>{};
  for (final c in commandList) {
    numbers.add(c.fold<int>(0, (acc, button) => press(acc, button)));
  }

  return numbers.sum;
}

int part2(String input) {
  var buttons = input.trim().replaceAll('\n', '').split(' ');

  buttons = buttons.map((it) => it.replaceAll(RegExp(r'[\[\]]'), '')).toList();

  final seen = <int>{};
  final queue = Queue<int>();
  queue.addFirst(0);

  while (queue.isNotEmpty) {
    var digit = queue.removeFirst();
    for (final button in buttons) {
      final res = press(digit, button);
      if (res > 9999 || seen.contains(res)) {
        continue;
      }

      seen.add(res);
      // print(seen);
      queue.addLast(res);
    }
  }

  return seen.sum;
}

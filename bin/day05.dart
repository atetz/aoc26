import 'dart:io';

import 'package:aoc26/day05.dart';

void main(List<String> args) {
  final path = args.isEmpty ? 'input/day05.txt' : args.first;
  final input = File(path).readAsStringSync();

  print('Part 1: ${part1(input)}');
  print('Part 2: ${part2(input)}');
}

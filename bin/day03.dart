import 'dart:io';

import 'package:aoc26/day03.dart';

void main(List<String> args) {
  final path = args.isEmpty ? 'input/day03.txt' : args.first;
  final input = File(path).readAsStringSync();

  print('Part 1: ${part1(input)}');
  print('Part 2: ${part2(input)}');
}

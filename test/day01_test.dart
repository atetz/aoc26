import 'dart:io';

import 'package:aoc26/day01.dart';
import 'package:test/test.dart';

void main() {
  final example = File('samples/day01.txt').readAsLinesSync();

  int part1SampleAnswer = 186276;
  int part2SampleAnswer = 193050;

  test('part 1', () => expect(part1(example), part1SampleAnswer));
  test('part 2', () => expect(part2(example), part2SampleAnswer));
}

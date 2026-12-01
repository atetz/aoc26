import 'dart:io';

import 'package:aoc26/day01.dart';
import 'package:test/test.dart';

void main() {
  final example = File('samples/day01.txt').readAsStringSync();

  test('part 1', () => expect(part1(example), 142));
  test('part 2', () => expect(part2(example), 281));
}

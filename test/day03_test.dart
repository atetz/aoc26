import 'package:aoc26/day03.dart';
import 'package:test/test.dart';

import 'samples/day03_samples.dart';

void main() {
  group('part 1', () {
    for (final (i, s) in part1Samples.indexed) {
      test('sample $i', () => expect(part1(s.input), s.expected));
    }
  });

  group('part 2', () {
    for (final (i, s) in part2Samples.indexed) {
      test('sample $i', () => expect(part2(s.input), s.expected));
    }
  });
}

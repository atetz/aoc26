import 'package:aoc26/day04.dart';
import 'package:test/test.dart';

import 'samples/day04_samples.dart';

void main() {
  group('part 1', () {
    for (final (i, s) in part1Samples.indexed) {
      test('sample $i', () => expect(findMinInstructions(s.input), s.expected));
    }
  });

  group('part 2', () {
    const sample =
        'rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r';
    const expected = 16;
    test('sample part 2', () => expect(findMinInstructions(sample), expected));
  });
}

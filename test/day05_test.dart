import 'package:aoc26/day05.dart';
import 'package:test/test.dart';

void main() {
  group('part 1', () {
    const sample = '[9] [*9] [/2] [1->9] [oct] [bksp]';
    const expected = 4268;
    test('sample part 1', () => expect(part1(sample), expected));
  });

  group('part 2', () {
    const sample = '[9] [*9] [/2] [1->9] [oct] [bksp]';
    const expected = 35332647;
    test('sample part 2', () => expect(part2(sample), expected));
  });
}

import 'package:aoc26/day02.dart';
import 'package:test/test.dart';

void main() {
  final p1TestSamples = {'obbvb': 16, 'roygbv': 11, 'vbgyor': 30, 'vvvvvv': 35};
  final p2TestSamples = {
    'rybryb': 32,
    'vrvbvg': 33,
    'groovyyoyo': 55,
    'roygbvroygbvroygbv': 103,
  };

  p1TestSamples.forEach(
    (key, value) => test('part 1 $key', () => expect(part1(key), value)),
  );

  p2TestSamples.forEach(
    (key, value) => test('part 2 $key', () => expect(part2(key), value)),
  );
}

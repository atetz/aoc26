const waypoints = {'o': 1, 'y': 2, 'g': 3, 'b': 4, 'v': 5, 'r': 6};
const cycleLength = 6;

List<int> parse(String input) =>
    input.trim().split('').map((c) => waypoints[c]!).toList();

int calcDistance(List<int> targets) {
  var total = 0;
  var position = 0;

  for (final target in targets) {
    if (target > position) {
      total += target - position;
    } else if (target < position) {
      total += cycleLength - position + target;
    } else {
      total += cycleLength;
    }
    position = target;
  }

  return total;
}

int part1(String input) => calcDistance(parse(input));

int part2(String input) {
  final targets = parse(input);
  targets.sort((a, b) => b.compareTo(a));
  return calcDistance(targets);
}

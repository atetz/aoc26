final Map<String, int> waypoints = {
  'o': 1,
  'y': 2,
  'g': 3,
  'b': 4,
  'v': 5,
  'r': 6,
};

int calcDistance(List<String> points) {
  var total = 0;
  final int maxPerStep = 6;

  var position = 0;
  for (var target in points) {
    // print(target);
    final targetPosition = waypoints[target]!;
    if (targetPosition > position) {
      total += (targetPosition - position);
      position = waypoints[target]!;
      // print(total);
      continue;
    }
    if (targetPosition < position) {
      total += (maxPerStep - position) + targetPosition;
      position = waypoints[target]!;
      // print(total);
      continue;
    } else {
      total += maxPerStep;
      position = waypoints[target]!;
      // print(total);
    }
  }

  return total;
}

int part1(String program) {
  final points = program.split("");
  return calcDistance(points);
}

int part2(String program) {
  final points = program.split("");

  points.sort((a, b) => waypoints[b]!.compareTo(waypoints[a]!));
  return calcDistance(points);
}

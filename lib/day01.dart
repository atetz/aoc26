class Container {
  final int id;
  final int count;

  Container(this.id, this.count);

  @override
  String toString() => 'Container(id: $id, count: $count)';
}

Map<int, int> createContainerMap(List<String> input) {
  final containerMap = <int, int>{};
  for (final line in input) {
    final int id = int.parse(line);
    containerMap.update(id, (value) => value + 1, ifAbsent: () => 1);
  }
  return containerMap;
}

List<Container> createContainerList(Map<int, int> containerMap) =>
    containerMap.entries.map((e) => Container(e.key, e.value)).toList();

List<Container> sortedContainers(
  List<String> input, {
  required bool descending,
}) {
  final containerMap = createContainerMap(input);
  final containerList = createContainerList(containerMap);
  if (descending) {
    containerList.sort((a, b) => b.count.compareTo(a.count));
  } else {
    containerList.sort((a, b) => a.count.compareTo(b.count));
  }
  return containerList;
}

int calcResult(List<Container> containerList) =>
    containerList[0].id * containerList[1].id * containerList[2].id;

int part1(List<String> input) {
  final containerList = sortedContainers(input, descending: true);
  return calcResult(containerList);
}

int part2(List<String> input) {
  final containerList = sortedContainers(input, descending: false);
  return calcResult(containerList);
}

import 'package:collection/collection.dart';

int findMinInstructions(String input) {
  final colorCount = input.length;
  final colors = input.split("");

  for (var i = 1; i <= colorCount; i++) {
    final columns = List.filled(colorCount, '?');
    var clash = false;

    for (var j = 0; j < colorCount; j++) {
      var color = colors[j];
      // print('color:  $color');

      if (color == '?') {
        continue;
      }

      var columnToCheck = j % i;
      var colorToCheck = columns[columnToCheck];

      if (colorToCheck == '?') {
        columns[columnToCheck] = color;
      } else if (colorToCheck != color) {
        clash = true;
        break;
      }
    }
    if (!clash) {
      return i;
    }
  }

  throw "No pattern found! Please check input";
}

int part1(String input) {
  final barcodes = input.trim().split('\n');
  return barcodes.map(findMinInstructions).sum;
}

int part2(String input) {
  final barcode = input.trim().replaceAll('\n', '');
  return findMinInstructions(barcode);
}

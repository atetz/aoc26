// first attempts, missing something.

bool isValidPattern(List<String> a, List<String> b) {
  print(a);
  print(b);

  for (var i = 0; i < a.length; i++) {
    if (b[i] == '?') {
      continue;
    } else if (a[i] != b[i]) {
      print('mismatch ${a[i]} ${b[i]} ');
      return false;
    }
  }
  return true;
}

int findPattern(String barcode) {
  final barcodeChars = barcode.split("");
  var currentPattern = [];
  for (var i = 0; i < barcodeChars.length; i++) {
    final List<String> result = [];
    var patternIndex = 0;

    currentPattern.add(barcodeChars[i]);
    print(currentPattern);

    for (var j = 0; j < barcodeChars.length; j++) {
      result.add(currentPattern[patternIndex]);
      patternIndex++;
      if (patternIndex >= currentPattern.length) {
        patternIndex = 0;
      }
    }
    if (isValidPattern(result, barcodeChars)) {
      print(
        'pattern: ${currentPattern.join()}, length: ${currentPattern.length}',
      );
      return currentPattern.length;
    }
  }
  throw Exception('Pattern not found');
}

// Researched the mod trick. Cycles can be found by position mod length.

int part1(String input) {
  final colorCount = input.length;
  final colors = input.split("");

  for (var i = 1; i <= colorCount; i++) {
    final columns = List.filled(colorCount, '?');
    var clash = false;

    for (var j = 0; j < colorCount; j++) {
      var color = colors[j];
      print('color:  $color');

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

void main() {
  const cleanBarcode = "rgbrgbrgbr";
  // const dirtyBarcode = "o??v???y";
  const dirtyBarcode = "???";

  print(part1(dirtyBarcode));
}

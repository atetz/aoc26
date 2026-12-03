// const input = '''#...#
// .....
// .....
// .....
// #...#''';

// const input = '''#####
// #####
// #####
// #####
// #####''';

// const input = '''
// #.#.#
// .....
// #.#.#
// .....
// #.#.#''';
const tree = '#';

bool withinBounds(int x, int y, int rows, int cols) {
  return x >= 0 && y >= 0 && x < cols && y < rows;
}

bool isTree(String col) {
  return col == tree;
}

int part1(String input) {
  final grid = input.trim().split('\n').map((line) => line.split('')).toList();

  final cols = grid[0].length;
  final rows = grid.length;
  var squares = 0;

  for (var i = 0; i < rows; i++) {
    for (var j = 0; j < cols; j++) {
      var position = grid[i][j];
      print(position);

      if (isTree(position)) {
        print('position is a tree');

        var step = 1;

        while (true) {
          var rightBottomX = i + step;
          var rightBottomY = j + step;

          if (!withinBounds(rightBottomX, rightBottomY, rows, cols)) {
            break;
          }

          print('$rightBottomX and $rightBottomY are in bounds');

          var bottomX = i;
          var bottomY = j + step;

          var rightX = i + step;
          var rightY = j;

          if (isTree(grid[rightBottomX][rightBottomY]) &&
              isTree(grid[bottomX][bottomY]) &&
              isTree(grid[rightX][rightY])) {
            squares++;
            print('found tree');
          }
          step++;
        }
      }
    }
  }

  print(squares);
  return squares;
}

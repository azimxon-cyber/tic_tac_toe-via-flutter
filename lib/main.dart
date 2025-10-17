import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: App(),
    );
  }
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  List<List<int>> winCases = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 4, 8],
    [2, 4, 6],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8]
  ];

  var cells = [
    ['', '', ''],
    ['', '', ''],
    ['', '', ''],
  ];

  var winner = ''; // winners: x or o
  var currentPlayer = 'X';

  List<String> _flattenCells() => cells.expand((r) => r).toList();

  void checkForWinner() {
    final flat = cells.expand((row) => row).toList();

    for (final e in winCases) {
      if (e.every((i) => flat[i] == 'X')) {
        setState(() => winner = 'X');
        return;
      }

      if (e.every((i) => flat[i] == 'O')) {
        setState(() => winner = 'O');
        return;
      }
    };
  }

  void resetGame() {
    setState(() {
      cells = [
        ['', '', ''],
        ['', '', ''],
        ['', '', ''],
      ];
      currentPlayer = 'X';
      winner = '';
    });
  }


  void togglePlayer() {
    currentPlayer = (currentPlayer == 'X') ? 'O' : 'X';
  }

  bool checkForWinnerOrDraw() {
    final flat = _flattenCells();

    for (final combo in winCases) {
      final first = flat[combo[0]];
      final second = flat[combo[1]];
      final third = flat[combo[2]];

      if (first.isNotEmpty && first == second && second == third) {
        setState(() {
          winner = first;
        });

        return true;
      }
    }

    final isDraw = flat.every((cell) => cell.isNotEmpty);

    if (isDraw) {
      setState(() {
        winner = 'DRAW';
      });

      return true;
    }

    return false;
  }

  void onCellTap(int index, int innerIndex) {
    if (winner.isNotEmpty || cells[index][innerIndex].isNotEmpty) return;

    setState(() {
      cells[index][innerIndex] = currentPlayer;
    });

    final finished = checkForWinnerOrDraw();
    if (!finished) {
      setState(() => togglePlayer());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic-Tac-Toe'),
        actions: [
          IconButton(onPressed: resetGame, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                winner == ''
                    ? 'Move: $currentPlayer'
                    : (winner == 'DRAW' ? 'Draw!' : 'Winner: $winner'),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
            for (int index = 0; index < cells.length; index += 1) ...[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (int innerIndex = 0; innerIndex < cells[index].length; innerIndex += 1) ...[
                    InkWell(
                      onTap: () => onCellTap(index, innerIndex),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: 80,
                        height: 80,
                        margin: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.brown,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.black26, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            cells[index][innerIndex],
                            style: const TextStyle(fontSize: 32, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              )
            ],
            if(winner == 'X' || winner == 'O' || winner == 'DRAW')
              ElevatedButton(
                onPressed: () => resetGame(),
                child: const Text(
                  'Reset game',
                  style: const TextStyle(fontSize: 32, color: Colors.black26),
                )
              )
          ],
        ),
      ),
    );
  }
}

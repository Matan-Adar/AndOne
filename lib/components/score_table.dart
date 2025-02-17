import 'package:and_one/models/game.dart';
import 'package:flutter/material.dart';

class ScoreTable extends StatelessWidget {
  const ScoreTable({
    super.key,
    required this.game,
  });

  final Game game;

  @override
  Widget build(BuildContext context) {
    return Table(
      columnWidths: {
        0: FixedColumnWidth(140),
      },
      border: TableBorder.all(),
      children: [
        TableRow(
          children: [
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Text(
                      'Quarter',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ))),
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Center(
                      child: Text(
                        "Q'1",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ))),
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Center(
                      child: Text(
                        "Q'2",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ))),
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Center(
                      child: Text(
                        "Q'3",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ))),
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Center(
                      child: Text(
                        "Q'4",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ))),
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Center(
                      child: Text(
                        "Final",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ))),
          ],
        ),
        TableRow(
          children: [
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Text(
                      game.homeTeamName,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ))),
            for (int i = 0; i < 4; i++)
              TableCell(
                child: Padding(
                  padding: EdgeInsets.all(4),
                  child: Center(
                    child: Text(
                      game.quartersResults[game.homeTeamName]![i],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Center(
                      child: Text(
                        game.homeScore,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ))),
          ],
        ),
        TableRow(
          children: [
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Text(
                      game.awayTeamName,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ))),
            for (int i = 0; i < 4; i++)
              TableCell(
                child: Padding(
                  padding: EdgeInsets.all(4),
                  child: Center(
                    child: Text(
                      game.quartersResults[game.awayTeamName]![i],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            TableCell(
                child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Center(
                      child: Text(
                        game.awayScore,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ))),
          ],
        ),
      ],
    );
  }
}

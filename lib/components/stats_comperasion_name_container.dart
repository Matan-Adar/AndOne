import 'package:flutter/material.dart';

class StatsComperasionNameContainer extends StatelessWidget {
  const StatsComperasionNameContainer({
    super.key,
    required this.stats,
  });

  final Map<String, String> stats;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ...stats.keys.map(
          (statName) => Text(
            statName,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}

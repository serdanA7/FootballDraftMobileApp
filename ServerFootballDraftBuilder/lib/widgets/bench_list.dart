import 'package:flutter/material.dart';

import '../models/player.dart';
import 'player_card.dart';

class BenchList extends StatelessWidget {
  final List<Player> bench;
  final void Function(int index)? onPlayerTap;

  const BenchList({
    required this.bench,
    this.onPlayerTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (bench.isEmpty) {
      return const Text(
        'No bench players',
        style: TextStyle(color: Colors.white70),
      );
    }

    return SizedBox(
      height: 150,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: bench.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final player = bench[index];
          return SizedBox(
            width: 85,
            child: PlayerCard(
              player: player,
              onTap: onPlayerTap == null ? null : () => onPlayerTap!(index),
            ),
          );
        },
      ),
    );
  }
}



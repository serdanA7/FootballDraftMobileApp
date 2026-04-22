import 'package:flutter/material.dart';

import '../models/player.dart';
import 'player_card.dart';

class FormationGrid extends StatelessWidget {
  final List<Player> startingEleven;
  final void Function(int index)? onPlayerTap;

  const FormationGrid({
    required this.startingEleven,
    this.onPlayerTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Expecting 11 players in 4-3-3: GK, RB, CB, CB, LB, CM, CM, CAM, RW, ST, LW
    final players = startingEleven;

    Widget playerBox(int index, double boxWidth) {
      if (index >= players.length) {
        return const SizedBox.shrink();
      }
      final player = players[index];
      return SizedBox(
        width: boxWidth,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: PlayerCard(
            player: player,
            onTap: onPlayerTap == null ? null : () => onPlayerTap!(index),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate width to match defender boxes (1/4 of available width)
        final boxWidth = (constraints.maxWidth - 32) / 4; // Subtract padding

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // GK row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                playerBox(0, boxWidth),
              ],
            ),
            const SizedBox(height: 12),
            // Back four: RB, CB, CB, LB
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                playerBox(1, boxWidth),
                playerBox(2, boxWidth),
                playerBox(3, boxWidth),
                playerBox(4, boxWidth),
              ],
            ),
            const SizedBox(height: 12),
            // Midfield three: CM, CM, CAM
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                playerBox(5, boxWidth),
                const SizedBox(width: 8),
                playerBox(6, boxWidth),
                const SizedBox(width: 8),
                playerBox(7, boxWidth),
              ],
            ),
            const SizedBox(height: 12),
            // Front three: RW, ST, LW
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                playerBox(8, boxWidth),
                const SizedBox(width: 8),
                playerBox(9, boxWidth),
                const SizedBox(width: 8),
                playerBox(10, boxWidth),
              ],
            ),
          ],
        );
      },
    );
  }
}

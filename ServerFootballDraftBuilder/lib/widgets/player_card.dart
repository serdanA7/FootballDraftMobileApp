import 'package:flutter/material.dart';

import '../models/player.dart';

class PlayerCard extends StatelessWidget {
  final Player player;
  final VoidCallback? onTap;

  const PlayerCard({
    required this.player,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: Colors.grey[900],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                player.imageUrl,
                height: 50,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.person,
                  color: Colors.white54,
                  size: 40,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                player.name,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                player.position,
                style: const TextStyle(color: Colors.white70),
              ),
              Text(
                '⭐ ${player.rating}',
                style: const TextStyle(color: Colors.amberAccent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



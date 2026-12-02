import 'package:flutter/material.dart';

import '../models/character.dart';

class CharacterCard extends StatelessWidget {
  const CharacterCard({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (character.status.toLowerCase()) {
      'alive' => Colors.greenAccent,
      'dead' => Colors.redAccent,
      _ => Colors.orangeAccent,
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      color: const Color(0xFF1B2531),
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 116,
            height: 124,
            child: character.image.isEmpty
                ? const ColoredBox(
                    color: Color(0xFF263442),
                    child: Icon(Icons.person, size: 42),
                  )
                : Image.network(
                    character.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const ColoredBox(
                      color: Color(0xFF263442),
                      child: Icon(Icons.broken_image, size: 36),
                    ),
                  ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    character.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.circle, size: 9, color: statusColor),
                      const SizedBox(width: 7),
                      Flexible(
                        child: Text(
                          '${character.status} • ${character.species}',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  if (character.type.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      character.type,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

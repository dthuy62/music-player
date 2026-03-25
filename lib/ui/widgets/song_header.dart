import 'package:flutter/material.dart';
import 'package:music_player/data/models/models.dart';

class SongHeader extends StatelessWidget {
  const SongHeader({required this.songInfo, super.key});

  final SongInfo? songInfo;

  @override
  Widget build(BuildContext context) {
    final song = songInfo ?? .empty();

    return Padding(
      padding: const .symmetric(horizontal: 24, vertical: 16),
      child: Row(
        crossAxisAlignment: .start,
        children: [
          const Icon(
            Icons.keyboard_arrow_down,
            size: 24,
            color: Colors.black87,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              mainAxisSize: .min,
              children: [
                Text(
                  song.songName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: .ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  song.artistName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: .ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

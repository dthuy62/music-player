import 'package:flutter/material.dart';

class PlayerControls extends StatelessWidget {
  const PlayerControls({
    required this.isPlaying,
    required this.onPlay,
    required this.onPause,
    super.key,
  });

  final bool isPlaying;
  final VoidCallback onPlay;
  final VoidCallback onPause;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: .spaceEvenly,
        children: [
          const IconButton(
            iconSize: 24,
            onPressed: null,
            icon: Icon(
              Icons.shuffle_outlined,
              color: Colors.white,
            ),
          ),
          const IconButton(
            iconSize: 48,
            onPressed: null,
            icon: Icon(
              Icons.skip_previous,
              color: Colors.black,
            ),
          ),
          IconButton(
            iconSize: 72,
            onPressed: isPlaying ? onPause : onPlay,
            icon: Icon(
              isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
              color: Colors.black87,
            ),
          ),
          const IconButton(
            iconSize: 48,
            onPressed: null,
            icon: Icon(
              Icons.skip_next,
              color: Colors.black,
            ),
          ),
          const IconButton(
            iconSize: 24,
            onPressed: null,
            icon: Icon(
              Icons.repeat,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

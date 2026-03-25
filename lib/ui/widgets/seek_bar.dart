import 'package:flutter/material.dart';

class SeekBar extends StatelessWidget {
  const SeekBar({
    required this.position,
    required this.duration,
    required this.onSeek,
    super.key,
  });

  final Duration position;
  final Duration duration;
  final ValueChanged<Duration> onSeek;

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final maxMs = duration.inMilliseconds.toDouble();
    final currentMs = position.inMilliseconds.toDouble().clamp(0.0, maxMs);

    return Padding(
      padding: const .symmetric(horizontal: 16),
      child: Row(
        children: [
          Text(
            _formatDuration(position),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Expanded(
            child: Slider(
              value: maxMs > 0 ? currentMs : 0,
              max: maxMs > 0 ? maxMs : 1,
              onChanged: (value) {
                onSeek(Duration(milliseconds: value.round()));
              },
            ),
          ),
          Text(
            _formatDuration(duration),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

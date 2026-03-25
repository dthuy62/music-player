import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:music_player/data/models/models.dart';

class ActiveWordShader extends StatefulWidget {
  const ActiveWordShader({
    required this.word,
    required this.positionMs,
    required this.highlightColor,
    required this.dimColor,
    required this.style,
    super.key,
  });

  final LyricWord word;
  final int positionMs;
  final Color highlightColor;
  final Color dimColor;
  final TextStyle style;

  @override
  State<ActiveWordShader> createState() => _ActiveWordShaderState();
}

class _ActiveWordShaderState extends State<ActiveWordShader>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;

  int _lastKnownMs = 0;

  Duration _baselineElapsed = .zero;

  double _interpolatedMs = 0;

  @override
  void initState() {
    super.initState();
    _lastKnownMs = widget.positionMs;
    _interpolatedMs = widget.positionMs.toDouble();
    _ticker = createTicker(_onTick);
    unawaited(_ticker.start());
  }

  @override
  void didUpdateWidget(ActiveWordShader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.positionMs != oldWidget.positionMs) {
      _lastKnownMs = widget.positionMs;
      _interpolatedMs = widget.positionMs.toDouble();
      _baselineElapsed = .zero;
    }
  }

  void _onTick(Duration elapsed) {
    if (_baselineElapsed == .zero) {
      _baselineElapsed = elapsed;
    }
    final elapsedSinceUpdate =
        (elapsed - _baselineElapsed).inMicroseconds / 1000.0;
    _interpolatedMs = _lastKnownMs + elapsedSinceUpdate;

    _interpolatedMs = _interpolatedMs.clamp(
      widget.word.startMs.toDouble(),
      widget.word.endMs.toDouble(),
    );

    setState(() {});
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wordDuration = widget.word.endMs - widget.word.startMs;
    var progress = 0.0;
    if (wordDuration > 0) {
      progress = (_interpolatedMs - widget.word.startMs) / wordDuration;
      progress = progress.clamp(0.0, 1.0);
    }

    return ShaderMask(
      blendMode: .srcIn,
      shaderCallback: (bounds) => LinearGradient(
        stops: [progress, progress],
        colors: [widget.highlightColor, widget.dimColor],
      ).createShader(bounds),
      child: Text(widget.word.text, style: widget.style),
    );
  }
}

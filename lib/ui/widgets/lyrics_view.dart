import 'dart:async';

import 'package:flutter/material.dart';
import 'package:music_player/data/models/models.dart';
import 'package:music_player/ui/widgets/active_word_shader.dart';

class LyricsView extends StatefulWidget {
  const LyricsView({
    required this.lyrics,
    required this.position,
    super.key,
  });

  final List<LyricLine> lyrics;
  final Duration position;

  @override
  State<LyricsView> createState() => _LyricsViewState();
}

class _LyricsViewState extends State<LyricsView> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _lineKeys = [];
  int _lastActiveIndex = -1;

  @override
  void initState() {
    super.initState();
    _buildKeys();
  }

  @override
  void didUpdateWidget(LyricsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.lyrics.length != oldWidget.lyrics.length) {
      _buildKeys();
    }
    _scrollToActiveLine();
  }

  void _buildKeys() {
    _lineKeys
      ..clear()
      ..addAll(
        List.generate(widget.lyrics.length, (_) => GlobalKey()),
      );
  }

  int _findActiveWordIndex(List<LyricWord> words, int currentMs) {
    for (var i = words.length - 1; i >= 0; i--) {
      if (words[i].startMs <= currentMs) return i;
    }
    return -1;
  }

  int _findActiveLineIndex() {
    final currentMs = widget.position.inMilliseconds;
    for (var i = widget.lyrics.length - 1; i >= 0; i--) {
      if (widget.lyrics[i].startMs <= currentMs) return i;
    }
    return -1;
  }

  void _scrollToActiveLine() {
    final activeIndex = _findActiveLineIndex();
    if (activeIndex == _lastActiveIndex || activeIndex < 0) return;
    _lastActiveIndex = activeIndex;

    final key = _lineKeys[activeIndex];
    final ctx = key.currentContext;
    if (ctx != null) {
      unawaited(
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        ),
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeIndex = _findActiveLineIndex();

    return ListView.builder(
      controller: _scrollController,
      padding: const .symmetric(vertical: 16),
      itemCount: widget.lyrics.length,
      itemBuilder: (context, index) {
        final line = widget.lyrics[index];
        final isActive = index == activeIndex;

        if (!isActive) {
          final text = line.words.map((w) => w.text).join();
          return Padding(
            key: _lineKeys[index],
            padding: const .symmetric(vertical: 6, horizontal: 24),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.white,
              ),
              textAlign: .center,
              child: Text(text, textAlign: .center),
            ),
          );
        }

        final currentMs = widget.position.inMilliseconds;
        final activeWordIndex = _findActiveWordIndex(line.words, currentMs);
        final highlightColor = Theme.of(context).colorScheme.primary;

        return Padding(
          key: _lineKeys[index],
          padding: const .symmetric(vertical: 6, horizontal: 24),
          child: _ActiveLineText(
            words: line.words,
            activeWordIndex: activeWordIndex,
            currentMs: currentMs,
            highlightColor: highlightColor,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontWeight: .bold,
            ),
          ),
        );
      },
    );
  }
}

class _ActiveLineText extends StatelessWidget {
  const _ActiveLineText({
    required this.words,
    required this.activeWordIndex,
    required this.currentMs,
    required this.highlightColor,
    required this.style,
  });

  final List<LyricWord> words;
  final int activeWordIndex;
  final int currentMs;
  final Color highlightColor;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];

    for (var i = 0; i < words.length; i++) {
      final word = words[i];

      if (i == activeWordIndex) {
        children.add(
          ActiveWordShader(
            key: ValueKey('word_${word.startMs}'),
            word: word,
            positionMs: currentMs,
            highlightColor: highlightColor,
            dimColor: Colors.white,
            style: style,
          ),
        );
      } else {
        final color = i < activeWordIndex ? highlightColor : Colors.white;
        children.add(
          Text(word.text, style: style.copyWith(color: color)),
        );
      }
    }

    return Wrap(
      alignment: .center,
      children: children,
    );
  }
}

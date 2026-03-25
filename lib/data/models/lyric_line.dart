import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:music_player/data/models/lyric_word.dart';

part 'lyric_line.freezed.dart';

@freezed
abstract class LyricLine with _$LyricLine {
  const factory LyricLine({
    required int startMs,
    required int endMs,
    required List<LyricWord> words,
  }) = _LyricLine;
}

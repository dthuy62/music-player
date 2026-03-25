import 'package:freezed_annotation/freezed_annotation.dart';

part 'lyric_word.freezed.dart';

@freezed
abstract class LyricWord with _$LyricWord {
  const factory LyricWord({
    required String text,
    required int startMs,
    required int endMs,
  }) = _LyricWord;
}

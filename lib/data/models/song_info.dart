import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:music_player/data/models/lyric_line.dart';

part 'song_info.freezed.dart';

@freezed
abstract class SongInfo with _$SongInfo {
  const factory SongInfo({
    @Default('') String songName,
    @Default('') String artistName,
    @Default([]) List<LyricLine> lyrics,
  }) = _SongInfo;

  factory SongInfo.empty() => const SongInfo();
}

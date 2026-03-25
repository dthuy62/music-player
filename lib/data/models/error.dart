import 'package:freezed_annotation/freezed_annotation.dart';

part 'error.freezed.dart';
part 'error.g.dart';

@freezed
abstract class DataSourceError with _$DataSourceError {
  const factory DataSourceError.loadAudioFailed({
    @JsonKey(includeFromJson: false, includeToJson: false) Exception? exception,
  }) = _LoadAudioFailed;
  const factory DataSourceError.loadLyricsFailed({
    @JsonKey(includeFromJson: false, includeToJson: false) Exception? exception,
  }) = _LoadLyricsFailed;
  const factory DataSourceError.audioPlayerFailed({
    @JsonKey(includeFromJson: false, includeToJson: false) Exception? exception,
  }) = _AudioPlayerFailed;
  const factory DataSourceError.unknown({
    @JsonKey(includeFromJson: false, includeToJson: false) Exception? exception,
  }) = _Unknown;

  factory DataSourceError.fromJson(Map<String, dynamic> json) =>
      _$DataSourceErrorFromJson(json);
}

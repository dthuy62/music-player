part of 'player_bloc.dart';

@freezed
abstract class PlayerState with _$PlayerState {
  const factory PlayerState({
    required List<LyricLine> lyrics,
    DataSourceError? error,
  }) = _PlayerState;
}

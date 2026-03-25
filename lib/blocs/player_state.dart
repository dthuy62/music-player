part of 'player_bloc.dart';

enum PlayerStatus { initial, loading, ready, error }

@freezed
abstract class PlayerState with _$PlayerState {
  const factory PlayerState({
    SongInfo? songInfo,
    @Default(PlayerStatus.initial) PlayerStatus status,
    @Default(Duration.zero) Duration position,
    @Default(Duration.zero) Duration duration,
    @Default(false) bool isPlaying,
    DataSourceError? error,
  }) = _PlayerState;
  const PlayerState._();

  bool get isLoading => status == .loading;
  bool get isReady => status == .ready;
  bool get isError => status == .error;
}

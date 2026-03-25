part of 'player_bloc.dart';

@freezed
class PlayerEvent with _$PlayerEvent {
  const factory PlayerEvent.started() = _Started;
  const factory PlayerEvent.played() = _Played;
  const factory PlayerEvent.paused() = _Paused;
  const factory PlayerEvent.seeked(Duration position) = _Seeked;
  const factory PlayerEvent.positionUpdated(Duration position) =
      _PositionUpdated;
  const factory PlayerEvent.durationUpdated(Duration duration) =
      _DurationUpdated;
  const factory PlayerEvent.playerStateChanged({required bool isPlaying}) =
      _PlayerStateChanged;
}

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:just_audio/just_audio.dart' as just_audio;
import 'package:music_player/data/datasources/local_datasource.dart';
import 'package:music_player/data/models/models.dart';

part 'player_event.dart';
part 'player_state.dart';
part 'player_bloc.freezed.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayerState> {
  PlayerBloc({
    required LocalDatasource localDatasource,
  }) : _localDatasource = localDatasource,
       super(const PlayerState()) {
    on<_Started>(_onStarted);
    on<_Played>(_onPlayed);
    on<_Paused>(_onPaused);
    on<_Seeked>(_onSeeked);
    on<_PositionUpdated>(_onPositionUpdated);
    on<_DurationUpdated>(_onDurationUpdated);
    on<_PlayerStateChanged>(_onPlayerStateChanged);
  }

  final LocalDatasource _localDatasource;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration?>? _durationSub;
  StreamSubscription<just_audio.PlayerState>? _playerStateSub;

  void onStarted() => add(const .started());

  Future<void> _onStarted(_Started event, Emitter<PlayerState> emit) async {
    emit(state.copyWith(status: .loading));

    final result = await _localDatasource.loadSong();
    final hasError = result.fold(
      (error) {
        emit(state.copyWith(status: .error, error: error));
        return true;
      },
      (songInfo) {
        emit(state.copyWith(songInfo: songInfo));
        return false;
      },
    );
    if (hasError) return;

    _positionSub = _localDatasource.positionStream.listen((position) {
      add(.positionUpdated(position));
    });

    _durationSub = _localDatasource.durationStream.listen((duration) {
      if (duration != null) {
        add(.durationUpdated(duration));
      }
    });

    _playerStateSub = _localDatasource.playerStateStream.listen((playerState) {
      add(.playerStateChanged(isPlaying: playerState.playing));
    });

    emit(state.copyWith(status: .ready));
  }

  Future<void> _onPlayed(_Played event, Emitter<PlayerState> emit) async {
    final result = await _localDatasource.playAudio();
    result.fold(
      (error) => emit(state.copyWith(error: error)),
      (_) => emit(state.copyWith(isPlaying: true)),
    );
  }

  Future<void> _onPaused(_Paused event, Emitter<PlayerState> emit) async {
    final result = await _localDatasource.pauseAudio();
    result.fold(
      (error) => emit(state.copyWith(error: error)),
      (_) => emit(state.copyWith(isPlaying: false)),
    );
  }

  Future<void> _onSeeked(_Seeked event, Emitter<PlayerState> emit) async {
    final result = await _localDatasource.seekAudio(event.position);
    result.fold(
      (error) => emit(state.copyWith(error: error)),
      (_) {},
    );
  }

  void _onPositionUpdated(
    _PositionUpdated event,
    Emitter<PlayerState> emit,
  ) {
    emit(state.copyWith(position: event.position));
  }

  void _onDurationUpdated(
    _DurationUpdated event,
    Emitter<PlayerState> emit,
  ) {
    emit(state.copyWith(duration: event.duration));
  }

  void _onPlayerStateChanged(
    _PlayerStateChanged event,
    Emitter<PlayerState> emit,
  ) {
    if (event.isPlaying != state.isPlaying) {
      emit(state.copyWith(isPlaying: event.isPlaying));
    }
  }

  @override
  Future<void> close() async {
    await _positionSub?.cancel();
    await _durationSub?.cancel();
    await _playerStateSub?.cancel();
    return super.close();
  }
}

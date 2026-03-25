import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:music_player/data/datasources/local_datasource.dart';
import 'package:music_player/data/models/models.dart';

part 'player_event.dart';
part 'player_state.dart';
part 'player_bloc.freezed.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayerState> {
  PlayerBloc({
    required LocalDatasource localDatasource,
  }) : _localDatasource = localDatasource,
       super(const PlayerState(lyrics: [])) {
    on<_Started>(_onStarted);
  }
  final LocalDatasource _localDatasource;

  void onStarted() {
    add(const PlayerEvent.started());
  }

  Future<void> _onStarted(_Started event, Emitter<PlayerState> emit) async {
    final lyrics = await _localDatasource.loadLyrics();

    lyrics.fold(
      (error) => emit(state.copyWith(error: error)),
      (lyrics) => emit(state.copyWith(lyrics: lyrics)),
    );
  }
}

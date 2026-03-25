import 'package:get_it/get_it.dart';
import 'package:just_audio/just_audio.dart';
import 'package:music_player/blocs/player_bloc.dart';
import 'package:music_player/data/datasources/local_datasource.dart';

GetIt getIt = GetIt.instance;

void configureDependencies() {
  getIt
    ..registerLazySingleton<AudioPlayer>(
      AudioPlayer.new,
      dispose: (player) => player.dispose(),
    )
    ..registerLazySingleton<LocalDatasource>(
      () => LocalDatasourceImpl(audioPlayer: getIt<AudioPlayer>()),
    )
    ..registerFactory<PlayerBloc>(
      () => PlayerBloc(localDatasource: getIt<LocalDatasource>()),
    );
}

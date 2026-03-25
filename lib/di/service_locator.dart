import 'package:get_it/get_it.dart';
import 'package:just_audio/just_audio.dart';
import 'package:music_player/blocs/player_bloc.dart';
import 'package:music_player/data/datasources/local_datasource.dart';

// This is our global ServiceLocator
GetIt getIt = GetIt.instance;

void configureDependencies() {
  // Here you can register other dependencies if needed
  /// I use signalReady here only to show how to use it. In 99% of the cases
  /// you don't need it. Just use registerSingletonAsync
  getIt
    ..registerLazySingleton<AudioPlayer>(
      AudioPlayer.new,
    )
    ..registerLazySingleton<LocalDatasource>(
      () => LocalDatasourceImpl(audioPlayer: getIt<AudioPlayer>()),
    )
    ..registerLazySingleton<PlayerBloc>(
      () => PlayerBloc(localDatasource: getIt<LocalDatasource>()),
    );
}

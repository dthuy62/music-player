import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:music_player/blocs/player_bloc.dart';
import 'package:music_player/data/models/models.dart';
import 'package:music_player/di/service_locator.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PlayerBloc>()..onStarted(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Player'),
        ),
        body: BlocSelector<PlayerBloc, PlayerState, List<LyricLine>>(
          selector: (state) => state.lyrics,
          builder: (context, lyrics) {
            return ListView.builder(
              itemCount: lyrics.length,
              itemBuilder: (context, index) {
                final lyric = lyrics[index];
                return Text(lyrics[index].toString());
              },
            );
          },
        ),
      ),
    );
  }
}

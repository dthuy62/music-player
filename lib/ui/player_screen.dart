import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:music_player/blocs/player_bloc.dart';
import 'package:music_player/data/models/models.dart';
import 'package:music_player/di/service_locator.dart';
import 'package:music_player/ui/widgets/lyrics_view.dart';
import 'package:music_player/ui/widgets/player_controls.dart';
import 'package:music_player/ui/widgets/seek_bar.dart';
import 'package:music_player/ui/widgets/song_header.dart';

String _mapErrorToMessage(DataSourceError? error) {
  if (error == null) return 'An unknown error occurred';
  return error.when(
    loadAudioFailed: (_) => 'Failed to load audio',
    loadLyricsFailed: (_) => 'Failed to load lyrics',
    audioPlayerFailed: (_) => 'Audio player error',
    unknown: (_) => 'An unknown error occurred',
  );
}

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PlayerBloc>()..onStarted(),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.45, 1.0],
            colors: [
              Color(0xFF7189F0),
              Color(0xFF9B74D0),
              Color(0xFFF0BED8),
            ],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: BlocBuilder<PlayerBloc, PlayerState>(
            buildWhen: (prev, curr) => prev.status != curr.status,
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.isError) {
                return Center(
                  child: Text(_mapErrorToMessage(state.error)),
                );
              }
              return SafeArea(
                child: Column(
                  children: [
                    const _HeaderSection(),
                    Expanded(child: Image.asset('assets/vinyl-icon-music.png')),
                    const SizedBox(height: 100, child: _LyricsSection()),
                    const _SeekBarSection(),
                    const _ControlsSection(),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<PlayerBloc, PlayerState, SongInfo?>(
      selector: (state) => state.songInfo,
      builder: (context, songInfo) => SongHeader(songInfo: songInfo),
    );
  }
}

class _LyricsSection extends StatelessWidget {
  const _LyricsSection();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      PlayerBloc,
      PlayerState,
      ({List<LyricLine> lyrics, Duration pos})
    >(
      selector: (state) =>
          (lyrics: state.songInfo?.lyrics ?? const [], pos: state.position),
      builder: (context, data) {
        return LyricsView(
          lyrics: data.lyrics,
          position: data.pos,
        );
      },
    );
  }
}

class _SeekBarSection extends StatelessWidget {
  const _SeekBarSection();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      PlayerBloc,
      PlayerState,
      ({Duration pos, Duration dur})
    >(
      selector: (state) => (pos: state.position, dur: state.duration),
      builder: (context, data) {
        return SeekBar(
          position: data.pos,
          duration: data.dur,
          onSeek: (position) {
            context.read<PlayerBloc>().add(.seeked(position));
          },
        );
      },
    );
  }
}

class _ControlsSection extends StatelessWidget {
  const _ControlsSection();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<PlayerBloc, PlayerState, bool>(
      selector: (state) => state.isPlaying,
      builder: (context, isPlaying) {
        return PlayerControls(
          isPlaying: isPlaying,
          onPlay: () {
            context.read<PlayerBloc>().add(const .played());
          },
          onPause: () {
            context.read<PlayerBloc>().add(const .paused());
          },
        );
      },
    );
  }
}

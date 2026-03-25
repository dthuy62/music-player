# Karaoke Music Player

Flutter karaoke music player with synchronized lyrics highlighting.

## Features

- Audio playback with play/pause/seek controls
- Real-time lyrics display synced to audio position
- Per-line highlight — active line styled bold with auto-scroll
- Per-word highlight — individual words colored as they are sung
- Per-character smooth highlight — 60fps ShaderMask gradient sweep on active word via Ticker interpolation

## Architecture

- **State Management:** BLoC + Freezed
- **DI:** GetIt service locator
- **Error Handling:** Functional `Either<L, R>` pattern
- **Data Layer:** `LocalDatasource` with facade pattern (`loadSong()` combines lyrics + audio loading)
- **Audio:** `just_audio` package

## Project Structure

```
lib/
├── blocs/          # PlayerBloc, events, state
├── core/           # Either monad, Unit type
├── data/
│   ├── datasources/  # LocalDatasource (abstract + impl)
│   └── models/       # SongInfo, LyricLine, LyricWord, DataSourceError
├── di/             # GetIt service locator
└── ui/
    ├── player_screen.dart
    └── widgets/      # SeekBar, PlayerControls, LyricsView, ActiveWordShader, SongHeader
```

## Getting Started

```sh
dart run build_runner build --delete-conflicting-outputs
flutter run --flavor development --target lib/main_development.dart
```

## Running Tests

```sh
very_good test --coverage --test-randomize-ordering-seed random
```

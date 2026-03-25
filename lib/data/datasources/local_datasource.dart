import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:music_player/core/either.dart';
import 'package:music_player/data/models/models.dart';
import 'package:xml/xml.dart';

typedef RawWord = ({String text, int startMs});

abstract class LocalDatasource {
  Future<Either<DataSourceError, SongInfo>> loadSong();

  Future<Either<DataSourceError, List<LyricLine>>> loadLyrics();
  Future<Either<DataSourceError, Unit>> loadAudio();
  Future<Either<DataSourceError, Unit>> playAudio();
  Future<Either<DataSourceError, Unit>> pauseAudio();
  Future<Either<DataSourceError, Unit>> stopAudio();
  Future<Either<DataSourceError, Unit>> resumeAudio();
  Future<Either<DataSourceError, Unit>> seekAudio(Duration position);

  Stream<Duration> get positionStream;
  Stream<Duration?> get durationStream;
  Stream<PlayerState> get playerStateStream;
}

class LocalDatasourceImpl implements LocalDatasource {
  LocalDatasourceImpl({
    required AudioPlayer audioPlayer,
  }) : _audioPlayer = audioPlayer;
  final AudioPlayer _audioPlayer;
  @override
  Future<Either<DataSourceError, List<LyricLine>>> loadLyrics() async {
    try {
      final xmlString = await rootBundle.loadString('assets/lyrics.xml');
      final lines = _optimizedParseLyrics(xmlString);
      return Right(lines);
    } on Exception catch (e) {
      return Left(.loadLyricsFailed(exception: e));
    }
  }

  @override
  Future<Either<DataSourceError, SongInfo>> loadSong() async {
    final lyricsResult = await loadLyrics();
    final lyrics = lyricsResult.getOrNull();
    if (lyrics == null) {
      return lyricsResult.fold(Left.new, (_) => throw StateError(''));
    }

    final audioResult = await loadAudio();
    if (audioResult.isLeft) {
      return audioResult.fold(Left.new, (_) => throw StateError(''));
    }

    return Right(
      SongInfo(
        lyrics: lyrics,
        artistName: 'Quang Lê',
        songName: 'Về Đâu Mái Tóc Người Thương',
      ),
    );
  }

  List<LyricLine> _optimizedParseLyrics(String input) {
    final doc = XmlDocument.parse(input);
    final lineElements = doc.findAllElements('param').toList();
    final grouped = lineElements.map((line) {
      return line
          .findElements('i')
          .map(
            (word) => (
              text: word.innerText,
              startMs: (double.parse(word.getAttribute('va')!) * 1000).round(),
            ),
          )
          .toList();
    }).toList();
    final allWords = grouped.expand((words) => words).toList();

    final lyricWords = List.generate(allWords.length, (i) {
      final endMs = i < allWords.length - 1
          ? allWords[i + 1].startMs
          : allWords[i].startMs + 2000;

      return LyricWord(
        text: allWords[i].text,
        startMs: allWords[i].startMs,
        endMs: endMs,
      );
    });

    var cursor = 0;
    final lines = grouped.map((group) {
      final words = lyricWords.sublist(cursor, cursor + group.length);
      cursor += group.length;
      return LyricLine(
        startMs: words.first.startMs,
        endMs: words.last.endMs,
        words: words,
      );
    }).toList();
    return lines;
  }

  List<LyricLine> _parseLyrics(String input) {
    final doc = XmlDocument.parse(input);
    final lineElements = doc.findAllElements('param').toList();
    final lines = <LyricLine>[];

    for (int i = 0; i < lineElements.length; i++) {
      final wordElementsInLine = lineElements[i].findAllElements('i').toList();
      final words = <LyricWord>[];

      for (int j = 0; j < wordElementsInLine.length; j++) {
        final startMs =
            (double.parse(wordElementsInLine[j].getAttribute('va') ?? '') *
                    1000)
                .round();

        final int endMs;
        if (j < wordElementsInLine.length - 1) {
          endMs =
              (double.parse(
                        wordElementsInLine[j + 1].getAttribute('va') ?? '',
                      ) *
                      1000)
                  .round();
        } else if (i < lineElements.length - 1) {
          endMs =
              (double.parse(
                        lineElements[i + 1]
                                .findElements('i')
                                .first
                                .getAttribute('va') ??
                            '',
                      ) *
                      1000)
                  .round();
        } else {
          endMs = startMs + 1000;
        }
        words.add(
          LyricWord(
            text: wordElementsInLine[j].innerText,
            startMs: startMs,
            endMs: endMs,
          ),
        );
      }
      lines.add(
        LyricLine(
          startMs: words.first.startMs,
          endMs: words.last.endMs,
          words: words,
        ),
      );
    }
    return lines;
  }

  @override
  Future<Either<DataSourceError, Unit>> loadAudio() async {
    try {
      await _audioPlayer.setAsset('assets/beat.mp3');
      return const Right(unit);
    } on Exception catch (e) {
      return Left(.loadAudioFailed(exception: e));
    }
  }

  @override
  Future<Either<DataSourceError, Unit>> playAudio() async {
    try {
      await _audioPlayer.play();
      return const Right(unit);
    } on Exception catch (e) {
      return Left(.audioPlayerFailed(exception: e));
    }
  }

  @override
  Future<Either<DataSourceError, Unit>> stopAudio() async {
    try {
      await _audioPlayer.stop();
      return const Right(unit);
    } on Exception catch (e) {
      return Left(.audioPlayerFailed(exception: e));
    }
  }

  @override
  Future<Either<DataSourceError, Unit>> pauseAudio() async {
    try {
      await _audioPlayer.pause();
      return const Right(unit);
    } on Exception catch (e) {
      return Left(.audioPlayerFailed(exception: e));
    }
  }

  @override
  Future<Either<DataSourceError, Unit>> resumeAudio() async {
    try {
      await _audioPlayer.play();
      return const Right(unit);
    } on Exception catch (e) {
      return Left(.audioPlayerFailed(exception: e));
    }
  }

  @override
  Future<Either<DataSourceError, Unit>> seekAudio(Duration position) async {
    try {
      await _audioPlayer.seek(position);
      return const Right(unit);
    } on Exception catch (e) {
      return Left(.audioPlayerFailed(exception: e));
    }
  }

  @override
  Stream<Duration> get positionStream => _audioPlayer.positionStream;

  @override
  Stream<Duration?> get durationStream => _audioPlayer.durationStream;

  @override
  Stream<PlayerState> get playerStateStream => _audioPlayer.playerStateStream;
}

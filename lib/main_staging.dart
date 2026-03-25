import 'package:music_player/app/app.dart';
import 'package:music_player/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}

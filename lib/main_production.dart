import 'package:bloc_clean_code/app/app.dart';
import 'package:bloc_clean_code/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}

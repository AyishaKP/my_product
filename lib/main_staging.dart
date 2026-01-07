import 'package:my_product/app/app.dart';
import 'package:my_product/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}

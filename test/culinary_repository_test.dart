import 'package:flutter_test/flutter_test.dart';
import 'package:kulineria/data/culinary_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('katalog termuat', () async {
    final items = await CulinaryRepository().loadAll();
    expect(items, isNotEmpty);
    expect(items.first.id, isNotEmpty);
  });
}
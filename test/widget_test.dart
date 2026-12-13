import 'package:flutter_test/flutter_test.dart';
import 'package:kulineria/data/culinary_repository.dart';
import 'package:kulineria/data/local_storage_service.dart';
import 'package:kulineria/providers/favorites_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('katalog memuat 20 kuliner dari 4 kategori', () async {
    final items = await CulinaryRepository().loadAll();
    expect(items.length, 20);
    expect(
      items.map((e) => e.category).toSet(),
      containsAll(['Makanan Berat', 'Camilan', 'Minuman', 'Dessert']),
    );
  });

  test('favorit tersimpan setelah reload', () async {
    final storage = LocalStorageService();
    final a = FavoritesProvider(storage);
    await a.init();
    expect(await a.toggleFavorite('rendang'), isTrue);

    final b = FavoritesProvider(storage);
    await b.init();
    expect(b.isFavorite('rendang'), isTrue);
  });
}
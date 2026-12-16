import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:kulineria/core/constants/strings.dart';
import 'package:kulineria/data/culinary_repository.dart';
import 'package:kulineria/providers/culinary_provider.dart';
import 'package:kulineria/screens/home/home_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads catalog and filters home and search results', () async {
    final provider = CulinaryProvider(CulinaryRepository());
    await provider.loadCatalog();

    expect(provider.allItems, hasLength(20));
    expect(provider.findById('rendang')?.name, 'Rendang');

    provider.setHomeCategory('Camilan');
    expect(provider.homeItems, isNotEmpty);
    expect(
      provider.homeItems.every((item) => item.category == 'Camilan'),
      isTrue,
    );

    provider.setHomeCategory(AppStrings.all);
    provider.setSearchQuery('palembang');
    expect(provider.searchResults.map((item) => item.id), ['pempek']);
  });

  testWidgets('home displays the catalog and its item count', (tester) async {
    final provider = CulinaryProvider(CulinaryRepository());
    await tester.runAsync(provider.loadCatalog);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: const MaterialApp(
          home: Scaffold(body: HomeScreen(onOpenSearch: _noop)),
        ),
      ),
    );

    expect(find.text('Jelajahi Nusantara'), findsOneWidget);
    expect(find.text('20 kuliner'), findsOneWidget);
    expect(find.text('Rendang'), findsOneWidget);
  });
}

void _noop() {}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kulineria/app.dart';
import 'package:kulineria/core/constants/strings.dart';
import 'package:kulineria/data/culinary_repository.dart';
import 'package:kulineria/data/local_storage_service.dart';
import 'package:kulineria/providers/auth_provider.dart';
import 'package:kulineria/providers/culinary_provider.dart';
import 'package:kulineria/providers/favorites_provider.dart';
import 'package:kulineria/providers/notes_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test(
    'CulinaryRepository loads at least 20 dishes across all categories',
    () async {
      final repo = CulinaryRepository();
      final items = await repo.loadAll();

      expect(items.length, 20);
      final categories = items.map((e) => e.category).toSet();
      expect(
        categories,
        containsAll(['Makanan Berat', 'Camilan', 'Minuman', 'Dessert']),
      );
      final islands = items.map((e) => e.island).toSet();
      expect(islands.length, greaterThanOrEqualTo(5));
    },
  );

  test(
    'CulinaryProvider searches by name/region and combines filters',
    () async {
      final provider = CulinaryProvider(CulinaryRepository());
      await provider.loadCatalog();

      provider.setSearchQuery('padang');
      expect(provider.searchResults.map((e) => e.id), contains('rendang'));

      provider.setSearchQuery('');
      provider.applyFilters(category: 'Minuman', island: 'Sulawesi');
      expect(
        provider.searchResults.map((e) => e.id),
        equals(['es_pisang_ijo']),
      );

      provider.resetSearchAndFilters();
      expect(provider.searchResults.length, 20);
    },
  );

  test('FavoritesProvider and NotesProvider persist across reload', () async {
    final storage = LocalStorageService();
    final fav1 = FavoritesProvider(storage);
    await fav1.init();
    expect(await fav1.toggleFavorite('rendang'), isTrue);

    final notes1 = NotesProvider(storage);
    await notes1.init();
    await notes1.addNote(culinaryId: 'rendang', text: 'Sangat gurih!');
    final noteId = notes1.notes.first.id;
    await notes1.updateNote(id: noteId, text: 'Sangat gurih dan empuk!');

    final fav2 = FavoritesProvider(storage);
    await fav2.init();
    expect(fav2.isFavorite('rendang'), isTrue);

    final notes2 = NotesProvider(storage);
    await notes2.init();
    expect(notes2.notes.length, 1);
    expect(notes2.notes.first.text, 'Sangat gurih dan empuk!');

    await notes2.deleteNote(noteId);
    expect(notes2.notes, isEmpty);
  });

  test(
    'AuthProvider handles signUp, logout, signIn, and deleteAccount',
    () async {
      final storage = LocalStorageService();
      final auth = AuthProvider(storage);
      await auth.init();
      expect(auth.isLoggedIn, isFalse);

      await auth.signUp(
        fullName: 'Sari Dewi',
        email: 'sari@example.com',
        password: 'password123',
      );
      expect(auth.isLoggedIn, isTrue);
      expect(auth.profile?.fullName, 'Sari Dewi');

      await auth.logout();
      expect(auth.isLoggedIn, isFalse);

      final wrongLogin = await auth.signIn(
        email: 'sari@example.com',
        password: 'wrongpassword',
        rememberMe: true,
      );
      expect(wrongLogin, isFalse);

      final rightLogin = await auth.signIn(
        email: 'sari@example.com',
        password: 'password123',
        rememberMe: true,
      );
      expect(rightLogin, isTrue);

      await auth.deleteAccount();
      expect(auth.isLoggedIn, isFalse);
      expect(auth.profile, isNull);
    },
  );

  testWidgets('Sign up flow enters Home screen with 4 bottom navigation tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KulineriaApp());
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.signInTitle), findsOneWidget);

    await tester.ensureVisible(find.text(AppStrings.registerNow));
    await tester.tap(find.text(AppStrings.registerNow));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.signUpTitle), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, AppStrings.fullNameHint),
      'Budi Santoso',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, AppStrings.emailHint),
      'budi@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, AppStrings.passwordMinHint),
      'rahasia123',
    );
    await tester.ensureVisible(find.byType(Checkbox));
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    final signUpButton = find.widgetWithText(
      FilledButton,
      AppStrings.signUpButton,
    );
    await tester.ensureVisible(signUpButton);
    await tester.tap(signUpButton);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.homeSubtitle), findsOneWidget);
    expect(find.text(AppStrings.navHome), findsOneWidget);
    expect(find.text(AppStrings.navSearch), findsOneWidget);
    expect(find.text(AppStrings.navFavorites), findsOneWidget);
    expect(find.text(AppStrings.navNotes), findsOneWidget);
    expect(find.text('Rendang'), findsWidgets);

    await tester.tap(find.text(AppStrings.navSearch));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.searchTitle), findsOneWidget);

    await tester.tap(find.text(AppStrings.navFavorites));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.favoritesEmptyTitle), findsOneWidget);

    await tester.tap(find.text(AppStrings.navNotes));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.notesEmptyTitle), findsOneWidget);
  });
}

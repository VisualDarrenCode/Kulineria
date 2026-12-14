# Guide Orang 1: Fondasi (branch `feat/fondasi`)

Kamu mulai paling awal, dan semua orang menunggu **M1** selesai. Kerjakan commit 1–5 secepatnya, merge, lalu kabari tim.

Kode lengkap tiap file: lihat `kulineria_lib.md` (md). Di sini hanya langkah + kode kecil.

---

## Commit 1: `chore: inisialisasi project Flutter`

**Butuh:** tidak ada.

**Langkah**
```bash
flutter upgrade                 # butuh Flutter 3.47+
flutter --version
flutter create --org id.ac.mdp --project-name kulineria --platforms=android,ios,web .
rm test/widget_test.dart          # bawaan, akan error kalau dibiarkan
mkdir -p lib/core/constants lib/core/theme lib/core/utils lib/data lib/models lib/providers lib/widgets
mkdir -p lib/screens/{auth,home/widgets,search,detail/widgets,favorites,notes/widgets,profile}
mkdir -p assets/google_fonts assets/data assets/images
flutter pub add provider shared_preferences url_launcher share_plus intl material_ui
flutter pub add google_fonts:^9.0.0
```
Download font (lihat §3.3 di md) dan taruh di `assets/google_fonts/`.

**File:** `pubspec.yaml`, `analysis_options.yaml` (bawaan), `lib/main.dart`, `assets/google_fonts/*.ttf`

`pubspec.yaml` (bagian bawah). Dua aset lain ditambahkan Orang 3 nanti:
```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/google_fonts/
```

`lib/main.dart`
```dart
import 'package:material_ui/material_ui.dart';

void main() => runApp(
  const MaterialApp(home: Scaffold(body: Center(child: Text('Kulineria')))),
);
```
**Cek:** `flutter run` → layar putih bertuliskan "Kulineria". `pubspec.yaml` harus berisi `material_ui` dan `google_fonts: ^9.0.0`. Kalau muncul error dari `flutter/lib/src/...`, lihat bagian Troubleshooting di `kulineria_lib.md` §3.8.

---

## Commit 2: `feat(core): tambah strings, asset_paths, dan app_toast`

**File (salin dari md):** `lib/core/constants/strings.dart`, `lib/core/constants/asset_paths.dart`, `lib/core/utils/app_toast.dart`

`lib/main.dart` (ganti):
```dart
import 'package:material_ui/material_ui.dart';

import 'core/constants/strings.dart';
import 'core/utils/app_toast.dart';

void main() => runApp(const _Demo());

class _Demo extends StatelessWidget {
  const _Demo();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      home: Scaffold(
        body: Center(
          child: Builder(
            builder: (context) => FilledButton(
              onPressed: () => showAppToast(context, AppStrings.appName),
              child: const Text(AppStrings.signInButton),
            ),
          ),
        ),
      ),
    );
  }
}
```
**Cek:** tekan tombol "Masuk" → muncul snackbar "Kulineria".

---

## Commit 3: `feat(theme): tambah palet warna dan tema terang/gelap`

**File (salin dari md):** `lib/core/theme/app_colors.dart`, `lib/core/theme/app_theme.dart`

`lib/main.dart` (ganti):
```dart
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  runApp(const KulineriaApp());
}
```

`lib/app.dart` (baru)
```dart
import 'package:material_ui/material_ui.dart';

import 'core/constants/strings.dart';
import 'core/theme/app_theme.dart';

class KulineriaApp extends StatelessWidget {
  const KulineriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const _ThemeDemo(),
    );
  }
}

class _ThemeDemo extends StatelessWidget {
  const _ThemeDemo();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.signInTitle, style: textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(AppStrings.signInSubtitle, style: textTheme.bodyMedium),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {},
                child: const Text(AppStrings.signInButton),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {},
                child: const Text(AppStrings.cancel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```
**Cek:** warna porcelain/walnut, font Bricolage + DM Sans tampil. Ganti mode gelap di HP/emulator → warna ikut berubah. Jika font tidak tampil, cek nama file di `assets/google_fonts/` (lihat md §3.3).

---

## Commit 4: `feat(storage): model lokal, LocalStorageService, dan ThemeProvider`

**File (salin dari md):** `lib/models/favorite.dart`, `lib/models/note.dart`, `lib/models/user_profile.dart`, `lib/data/local_storage_service.dart`, `lib/providers/theme_provider.dart`

`lib/app.dart` (ganti `KulineriaApp`; `_ThemeDemo` ditambah tombol ganti tema)
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants/strings.dart';
import 'core/theme/app_theme.dart';
import 'data/local_storage_service.dart';
import 'providers/theme_provider.dart';

class KulineriaApp extends StatelessWidget {
  const KulineriaApp({super.key, this.storageService});

  final LocalStorageService? storageService;

  @override
  Widget build(BuildContext context) {
    final storage = storageService ?? LocalStorageService();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => ThemeProvider(storage)..init(),
        ),
        // Orang 2 menambah AuthProvider di sini
        // Orang 3 menambah CulinaryProvider di sini
        // Orang 4 menambah FavoritesProvider di sini
        // Orang 5 menambah NotesProvider di sini
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          return MaterialApp(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: theme.themeMode,
            home: const _ThemeDemo(),
          );
        },
      ),
    );
  }
}
```
Di `_ThemeDemo`, ganti tombol pertama:
```dart
FilledButton(
  onPressed: context.read<ThemeProvider>().toggleTheme,
  child: const Text('Ganti tema'),
),
```
**Cek:** tekan "Ganti tema" → terang/gelap bergantian. **Tutup dan buka lagi aplikasi** → pilihan tema tetap.

---

## Commit 5: `feat(nav): bottom nav, empty state, category chip, dan main shell`

**File (salin dari md):** `lib/widgets/app_bottom_nav.dart`, `lib/widgets/empty_state.dart`, `lib/widgets/category_chip.dart`, `lib/screens/main_shell.dart` (**versi akhir, tidak diubah lagi**)

Karena `main_shell.dart` meng-import 4 layar, buat **stub** (kerangka kosong) yang nanti **ditimpa isinya** oleh pemilik masing-masing:

`lib/screens/home/home_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../providers/theme_provider.dart';

/// STUB: akan ditimpa Orang 3.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenSearch});

  final VoidCallback onOpenSearch;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.navHome,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: context.read<ThemeProvider>().toggleTheme,
              child: const Text('Ganti tema'),
            ),
            TextButton(
              onPressed: onOpenSearch,
              child: const Text(AppStrings.navSearch),
            ),
          ],
        ),
      ),
    );
  }
}
```

`lib/screens/search/search_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../../core/constants/strings.dart';
import '../../widgets/category_chip.dart';

/// STUB: akan ditimpa Orang 4.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: CategoryChip(
          label: AppStrings.navSearch,
          selected: true,
          onTap: () {},
        ),
      ),
    );
  }
}
```

`lib/screens/favorites/favorites_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../../core/constants/strings.dart';

/// STUB: akan ditimpa Orang 4.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: TextButton(
          onPressed: onExploreTap,
          child: const Text(AppStrings.navFavorites),
        ),
      ),
    );
  }
}
```

`lib/screens/notes/notes_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../../core/constants/strings.dart';
import '../../widgets/empty_state.dart';

/// STUB: akan ditimpa Orang 5.
class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: EmptyState(
        icon: Icons.edit_note_rounded,
        title: AppStrings.notesEmptyTitle,
        message: AppStrings.notesEmptyMessage,
      ),
    );
  }
}
```

`lib/app.dart`: ubah `home` dan tambah import:
```dart
import 'screens/main_shell.dart';
...
home: const MainShell(),
```
Hapus kelas `_ThemeDemo` yang sudah tidak dipakai.

**Cek:** bottom nav melayang 4 tab, pindah tab jalan, tombol "Ganti tema" di Beranda jalan. Tab Catatan menampilkan empty state.

> ✅ **M1 selesai.** Beri tahu tim: "fondasi sudah di main".

---

## Commit 6a: `data: tambah 4 kuliner Jawa` (tahap M9)

**Butuh:** O3-1 (JSON sudah ada).
Tambah 4 item wilayah Jawa (campur kategori, contoh: `gudeg`, `rawon`, `es_cendol`, `klepon`) + 4 foto di `assets/images/`.
**Cek:** muncul di grid Beranda, foto tampil.

## Commit 6b: `test: tambah tes katalog dan README` (tahap M9)

**Butuh:** semua tahap selesai.

`test/widget_test.dart`
```dart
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
```
README: cara menjalankan (`flutter pub get`, `flutter run`), daftar fitur, dan catatan "password disimpan lokal, tidak aman".
**Cek:** `flutter test` hijau.

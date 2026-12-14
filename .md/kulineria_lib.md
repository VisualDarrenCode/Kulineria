# Kulineria: Kode `lib/` + Panduan Setup

> **Versi ini memakai `google_fonts ^9.0.0` + `material_ui`.** Semua file mengimpor `package:material_ui/material_ui.dart` (bukan `package:flutter/material.dart`). Butuh **Flutter 3.47 atau lebih baru**.

Dokumen ini berisi **seluruh kode `lib/`**, struktur folder, ringkasan fitur/UI, dan langkah setup untuk membuat ulang project dengan tampilan yang sama.

> **Catatan:** Bagian "Setup" (§3) dan "Format data" (§5) hanya panduan pribadi. **Tidak perlu di-commit ke repo.** Simpan file `.md` ini di luar repo.

---

## 1. Ringkasan fitur & UI

**Kulineria** adalah aplikasi katalog kuliner Nusantara (Flutter, Material 3, tanpa backend, semua data lokal di perangkat).

### Fitur
| Fitur | Keterangan |
|---|---|
| Akun lokal | Daftar, Masuk, "Ingat saya", Keluar, Hapus akun. Data disimpan di `SharedPreferences`. |
| Beranda | Sapaan sesuai jam, tombol tema, avatar profil, search pill, filter, chip kategori, carousel **Kuliner Pilihan**, grid **Jelajahi Nusantara**. |
| Cari | Debounce 250 ms, cari nama / daerah / provinsi / pulau, chip Kategori + Wilayah, sort (Relevansi, Rating, Nama), pencarian populer, empty state. |
| Filter | Bottom sheet kategori + wilayah dengan hitungan hasil langsung. |
| Detail | Foto, rating, tag, deskripsi, bahan utama, info kartu, buka peta (Google Maps), bagikan, favorit, catatan cepat. |
| Favorit | Daftar favorit, sort terbaru/terlama, chip kategori dengan jumlah. |
| Catatan | CRUD catatan pribadi yang terhubung ke kuliner. |
| Profil | Edit nama/email/domisili, logout, hapus akun. |
| Tema | Terang/gelap, tersimpan lokal. |

### UI
- **Navigasi:** 4 tab bawah melayang: Beranda, Cari, Favorit, Catatan.
- **Warna:** terang = porcelain `#FAF9F6` + walnut `#724319` + flame `#DE602A`; gelap = hitam + char `#1A120C` + apricot `#FFB38A`.
- **Font:** Bricolage Grotesque (judul) + DM Sans (isi).
- **Komponen:** kartu radius 16, chip pill, tombol stadium, snackbar floating, empty state.

---

## 2. Struktur folder

```text
kulineria/
├── pubspec.yaml
├── analysis_options.yaml
├── assets/
│   ├── data/
│   │   └── culinaries.json          # katalog (lihat §5)
│   ├── images/                      # foto kuliner (path ditulis di JSON)
│   └── google_fonts/                # file .ttf font (lihat §3)
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── core/
│   │   ├── constants/
│   │   │   ├── asset_paths.dart
│   │   │   └── strings.dart
│   │   ├── theme/
│   │   │   ├── app_colors.dart
│   │   │   └── app_theme.dart
│   │   └── utils/
│   │       └── app_toast.dart
│   ├── data/
│   │   ├── culinary_repository.dart
│   │   └── local_storage_service.dart
│   ├── models/
│   │   ├── culinary.dart
│   │   ├── favorite.dart
│   │   ├── note.dart
│   │   └── user_profile.dart
│   ├── providers/
│   │   ├── auth_provider.dart
│   │   ├── culinary_provider.dart
│   │   ├── favorites_provider.dart
│   │   ├── notes_provider.dart
│   │   └── theme_provider.dart
│   ├── widgets/
│   │   ├── app_bottom_nav.dart
│   │   ├── category_chip.dart
│   │   ├── culinary_card.dart
│   │   ├── culinary_image.dart
│   │   ├── culinary_list_tile.dart
│   │   └── empty_state.dart
│   └── screens/
│       ├── main_shell.dart
│       ├── auth/
│       │   ├── sign_in_screen.dart
│       │   └── sign_up_screen.dart
│       ├── home/
│       │   ├── home_screen.dart
│       │   └── widgets/
│       │       ├── home_header.dart
│       │       └── hero_featured_card.dart
│       ├── search/
│       │   ├── search_screen.dart
│       │   └── filter_sheet.dart
│       ├── detail/
│       │   ├── detail_screen.dart
│       │   └── widgets/detail_info_card.dart
│       ├── favorites/
│       │   └── favorites_screen.dart
│       ├── notes/
│       │   ├── notes_screen.dart
│       │   └── widgets/note_card.dart
│       └── profile/
│           └── profile_screen.dart
└── test/
    └── widget_test.dart             # opsional
```

---

## 3. Setup (JANGAN di-commit)

### 3.0 Prasyarat versi Flutter
`google_fonts` 9 dan `material_ui` membutuhkan Flutter yang baru (3.47 ke atas).
```bash
flutter upgrade
flutter --version
flutter precache --web --force   # unduh ulang artefak web
```
Kalau muncul error aneh dari folder `flutter/lib/src/...` (misalnya `Type 'ui.Hyphens' not found`), lihat §3.8.

### 3.1 Buat project
```bash
flutter create --org id.ac.mdp --platforms=android,ios,web kulineria
cd kulineria
```
Lalu hapus isi `lib/` bawaan dan salin semua file dari §4.

### 3.2 Paket yang dipasang
```bash
flutter pub add provider shared_preferences url_launcher share_plus intl material_ui
flutter pub add google_fonts:^9.0.0
flutter pub get
```

| Paket | Kegunaan |
|---|---|
| `provider` | State management (`ChangeNotifier`) untuk auth, katalog, favorit, catatan, tema. |
| `shared_preferences` | Penyimpanan lokal: akun, sesi, favorit, catatan, tema. |
| `material_ui` | Pustaka Material Design standalone. Menggantikan `package:flutter/material.dart`; **wajib** karena `google_fonts` 9 memakainya. |
| `google_fonts` (^9.0.0) | Memuat Bricolage Grotesque & DM Sans dari file **asset** (runtime fetching dimatikan di `main.dart`). |
| `url_launcher` | Tombol "Buka Peta" membuka Google Maps. |
| `share_plus` | Tombol bagikan di halaman detail. |
| `intl` | Format angka (`2.310`) dan tanggal catatan. |
| `flutter_lints` (dev) | Aturan lint bawaan Flutter. |

### 3.3 Download font (untuk `assets/google_fonts/`)

Karena `GoogleFonts.config.allowRuntimeFetching = false`, font **harus ada di asset**. Kalau tidak ada, teks jatuh ke font default dan muncul error di console.

1. Download dari Google Fonts:
   - **DM Sans**: https://fonts.google.com/specimen/DM+Sans
   - **Bricolage Grotesque**: https://fonts.google.com/specimen/Bricolage+Grotesque
2. Ambil file **static** (folder `static/`), lalu salin ke `assets/google_fonts/` dengan nama persis seperti ini (tanpa spasi, format `Family-Weight.ttf`):

| Font | File yang dibutuhkan |
|---|---|
| DM Sans | `DMSans-Regular.ttf` (w400), `DMSans-Medium.ttf` (w500), `DMSans-SemiBold.ttf` (w600), `DMSans-Bold.ttf` (w700) |
| Bricolage Grotesque | `BricolageGrotesque-SemiBold.ttf`, `BricolageGrotesque-Bold.ttf`, `BricolageGrotesque-ExtraBold.ttf` |

Kalau file static Bricolage bernama seperti `BricolageGrotesque_24pt-Bold.ttf`, ganti namanya menjadi `BricolageGrotesque-Bold.ttf`, dan seterusnya.

### 3.4 `pubspec.yaml` (bagian penting)
```yaml
environment:
  sdk: ^3.13.1

dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
  shared_preferences: ^2.3.3
  material_ui: ^1.11.1   # sesuaikan dengan versi hasil `flutter pub add material_ui`
  google_fonts: ^9.0.0
  url_launcher: ^6.3.1
  share_plus: ^10.1.3
  intl: ^0.20.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0

flutter:
  uses-material-design: true
  assets:
    - assets/data/culinaries.json
    - assets/images/
    - assets/google_fonts/
```

### 3.5 Aset
- `assets/data/culinaries.json`: katalog kuliner (format di §5, minimal 20 item kalau mau test lolos).
- `assets/images/`: foto kuliner. Path lengkap ditulis di field `image` JSON, misalnya `assets/images/rendang.webp`. Disarankan WebP ±480 px lebar.

### 3.6 Konfigurasi platform
- **Android:** ganti `applicationId` dari `com.example.kulineria` sebelum rilis. Untuk `url_launcher` di Android 11+, tambahkan di `AndroidManifest.xml` (di dalam `<queries>`):
  ```xml
  <intent>
      <action android:name="android.intent.action.VIEW"/>
      <data android:scheme="https"/>
  </intent>
  ```
- **iOS:** tidak perlu izin tambahan untuk link `https`.

### 3.7 Perintah
```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=5000   # port tetap agar localStorage tidak hilang
flutter run -d <device-id>
flutter build apk --release
```

### 3.8 Troubleshooting

**Error `Type 'ui.Hyphens' not found` / `SemanticsRole.slider` di Chrome.** Error ada di file milik Flutter (`flutter/lib/src/...`), bukan di kode project. Penyebabnya framework dan engine web tidak sinkron setelah upgrade.
```bash
q                                   # hentikan flutter run, tutup Chrome
flutter precache --web --force
flutter clean
flutter pub get
flutter run -d chrome --web-port=5000   # jangan hot reload setelah upgrade
```
Kalau masih gagal: hapus folder `flutter/bin/cache`, lalu `flutter doctor -v` dan `flutter upgrade --force`.

**Error tipe `TextTheme` / `ThemeData` / `ColorScheme` tidak cocok.** Ada file yang masih mengimpor `package:flutter/material.dart`. Cari dan ganti:
```bash
grep -rn "flutter/material.dart" lib test      # harus kosong
dart fix --apply --code=migrate_design_widgets
```
Di PowerShell: `Get-ChildItem lib,test -Recurse -Filter *.dart | Select-String "flutter/material.dart"`.

---

## 4. Kode `lib/`

### `lib/main.dart`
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

### `lib/app.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants/strings.dart';
import 'core/theme/app_theme.dart';
import 'data/culinary_repository.dart';
import 'data/local_storage_service.dart';
import 'providers/auth_provider.dart';
import 'providers/culinary_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/notes_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/auth/sign_in_screen.dart';
import 'screens/main_shell.dart';

/// Root widget wiring providers, theme mode, and local auth gate.
class KulineriaApp extends StatelessWidget {
  const KulineriaApp({super.key, this.storageService, this.repository});

  final LocalStorageService? storageService;
  final CulinaryRepository? repository;

  @override
  Widget build(BuildContext context) {
    final storage = storageService ?? LocalStorageService();
    final repo = repository ?? CulinaryRepository();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => ThemeProvider(storage)..init(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => AuthProvider(storage)..init(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => CulinaryProvider(repo)..loadCatalog(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => FavoritesProvider(storage)..init(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => NotesProvider(storage)..init(),
        ),
      ],
      child: Consumer2<ThemeProvider, AuthProvider>(
        builder: (context, theme, auth, _) {
          return MaterialApp(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: theme.themeMode,
            home: !auth.isInitialized
                ? const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  )
                : (auth.isLoggedIn ? const MainShell() : const SignInScreen()),
          );
        },
      ),
    );
  }
}
```

### `lib/core/constants/asset_paths.dart`
```dart
/// Centralized asset paths used across Kulineria.
class AssetPaths {
  const AssetPaths._();

  static const String culinariesJson = 'assets/data/culinaries.json';
}
```

### `lib/core/constants/strings.dart`
```dart
/// All Indonesian user-facing strings and static catalog constants.
class AppStrings {
  const AppStrings._();

  static const String appName = 'Kulineria';

  // Navigation tabs
  static const String navHome = 'Beranda';
  static const String navSearch = 'Cari';
  static const String navFavorites = 'Favorit';
  static const String navNotes = 'Catatan';

  // Categories & Regions
  static const String all = 'Semua';
  static const List<String> categories = [
    all,
    'Makanan Berat',
    'Camilan',
    'Minuman',
    'Dessert',
  ];

  static const List<String> islands = [
    all,
    'Sumatera',
    'Jawa',
    'Kalimantan',
    'Sulawesi',
    'Bali & Nusa Tenggara',
    'Maluku & Papua',
  ];

  static const List<String> popularSearches = [
    'Rendang',
    'Pempek',
    'Makassar',
    'Jawa',
    'Rawon',
    'Es Cendol',
  ];

  // Auth: Sign In
  static const String signInTitle = 'Selamat datang kembali!';
  static const String signInSubtitle =
      'Masuk untuk melanjutkan jelajah kuliner Nusantara.';
  static const String emailLabel = 'Email';
  static const String emailHint = 'nama@email.com';
  static const String passwordLabel = 'Kata sandi';
  static const String passwordHint = 'Masukkan kata sandi';
  static const String rememberMe = 'Ingat saya';
  static const String forgotPassword = 'Lupa kata sandi?';
  static const String forgotPasswordSoon =
      'Fitur atur ulang kata sandi segera hadir.';
  static const String signInButton = 'Masuk';
  static const String orSignInWith = 'atau masuk dengan';
  static const String continueWithGoogle = 'Lanjutkan dengan Google';
  static const String comingSoon = 'Segera hadir';
  static const String noAccountPrompt = 'Belum punya akun? ';
  static const String registerNow = 'Daftar sekarang';

  // Auth: Sign Up
  static const String signUpTitle = 'Kenalan dulu, yuk!';
  static const String signUpSubtitle =
      'Buat akun lokal untuk menyimpan favorit dan catatan kulinermu.';
  static const String fullNameLabel = 'Nama lengkap';
  static const String fullNameHint = 'Contoh: Sari Dewi';
  static const String passwordMinHint = 'Minimal 8 karakter';
  static const String termsLabel =
      'Saya menyetujui Syarat & Ketentuan serta Kebijakan Privasi.';
  static const String signUpButton = 'Daftar';
  static const String hasAccountPrompt = 'Sudah punya akun? ';
  static const String signInHere = 'Masuk di sini';

  // Auth validations & errors
  static const String errorNameRequired = 'Nama lengkap wajib diisi.';
  static const String errorEmailRequired = 'Email wajib diisi.';
  static const String errorEmailInvalid = 'Format email tidak valid.';
  static const String errorPasswordRequired = 'Kata sandi wajib diisi.';
  static const String errorPasswordLength = 'Kata sandi minimal 8 karakter.';
  static const String errorTermsRequired =
      'Setujui syarat & ketentuan untuk melanjutkan.';
  static const String errorAccountNotFound =
      'Akun belum terdaftar di perangkat ini. Silakan daftar terlebih dahulu.';
  static const String errorWrongCredentials =
      'Email atau kata sandi tidak sesuai.';

  // Home
  static const String homeSubtitle = 'Mau makan apa hari ini?';
  static const String searchBarHint = 'Cari kuliner atau daerah asal...';
  static const String featuredTitle = 'Kuliner Pilihan';
  static const String seeAll = 'Lihat Semua';
  static const String exploreTitle = 'Jelajahi Nusantara';
  static String dishCount(int count) => '$count kuliner';
  static const String homeEmptyTitle = 'Belum ada kuliner';
  static const String homeEmptyMessage =
      'Coba pilih kategori lain untuk melihat hidangan Nusantara.';
  static const String catalogLoadError =
      'Gagal memuat data kuliner dari perangkat.';
  static const String retry = 'Coba lagi';

  // Search & Filter
  static const String searchTitle = 'Cari Kuliner';
  static const String searchInputHint = 'Ketik nama kuliner atau kota asal...';
  static const String categoryHeading = 'KATEGORI';
  static const String regionHeading = 'WILAYAH';
  static const String popularSearchesTitle = 'Pencarian Populer';
  static const String filterButton = 'Filter';
  static const String filterSheetTitle = 'Filter Kuliner';
  static const String resetFilter = 'Atur ulang';
  static const String applyFilter = 'Terapkan';
  static String filterMatchCount(int count) =>
      '$count kuliner cocok dengan filter ini';
  static String searchResultFor(int count, String query) =>
      '$count hasil untuk \'$query\'';
  static String searchResultAll(int count) => '$count kuliner ditemukan';
  static const String searchEmptyTitle = 'Kuliner tidak ditemukan';
  static const String searchEmptyMessage =
      'Tidak ada hidangan yang cocok dengan kata kunci atau filter saat ini.';
  static const String sortRelevance = 'Relevansi';
  static const String sortRating = 'Rating tertinggi';
  static const String sortName = 'Nama A-Z';

  // Detail
  static const String descriptionTitle = 'Deskripsi';
  static const String mainIngredientsTitle = 'Bahan Utama';
  static const String infoTitle = 'Informasi Kuliner';
  static const String categoryLabel = 'Kategori';
  static const String islandLabel = 'Wilayah';
  static const String originTitle = 'Asal Daerah';
  static const String openMap = 'Buka Peta';
  static const String mapUnavailable =
      'Tidak dapat membuka aplikasi peta di perangkat ini.';
  static const String quickNoteTitle = 'Catatan Pribadi';
  static const String quickNoteHint =
      'Tulis catatan singkat tentang hidangan ini...';
  static const String noteAddedToast = 'Catatan berhasil disimpan';
  static const String favoriteAddedToast = 'Ditambahkan ke Favorit';
  static const String favoriteRemovedToast = 'Dihapus dari Favorit';
  static String reviewCountText(int count) => '$count ulasan';
  static String shareMessage(String name, String region, String province) =>
      'Yuk kenali $name khas $region, $province di aplikasi Kulineria!';

  // Favorites
  static const String favoritesTitle = 'Favorit';
  static String favoritesCount(int count) => '$count kuliner tersimpan';
  static const String sortNewest = 'Terbaru';
  static const String favoritesOfflineBanner =
      'Favorit tersimpan lokal di perangkat, jadi tetap bisa diakses tanpa internet.';
  static const String favoritesEmptyTitle = 'Belum ada favorit';
  static const String favoritesEmptyMessage =
      'Tandai kuliner Nusantara kesukaanmu dengan ikon hati agar mudah ditemukan kembali.';
  static const String favoritesCategoryEmptyTitle =
      'Belum ada favorit di kategori ini';
  static const String favoritesCategoryEmptyMessage =
      'Coba pilih tab kategori lain atau jelajahi lebih banyak kuliner.';
  static const String exploreCulinaryButton = 'Jelajahi Kuliner';

  // Notes
  static const String notesTitle = 'Catatan';
  static String notesCount(int count) =>
      '$count catatan pribadi · tersimpan lokal';
  static const String notesEmptyTitle = 'Belum ada catatan';
  static const String notesEmptyMessage =
      'Simpan kesan rasa, bahan favorit, atau pengingat pribadi untuk setiap kuliner.';
  static const String newNoteHint = 'Tulis catatan baru…';
  static const String selectDishLabel = 'Pilih kuliner';
  static const String editNoteTitle = 'Edit Catatan';
  static const String deleteNoteTitle = 'Hapus Catatan?';
  static const String deleteNoteConfirm =
      'Catatan ini akan dihapus secara permanen dari perangkat.';
  static const String noteUpdatedToast = 'Catatan diperbarui';
  static const String noteDeletedToast = 'Catatan dihapus';
  static const String cancel = 'Batal';
  static const String save = 'Simpan';
  static const String delete = 'Hapus';

  // Profile
  static const String profileTitle = 'Profil saya';
  static const String domicileLabel = 'Domisili';
  static const String domicileHint = 'Contoh: Palembang, Sumatera Selatan';
  static const String saveChanges = 'Simpan perubahan';
  static const String profileSavedToast = 'Perubahan profil disimpan';
  static const String logoutButton = 'Keluar dari akun';
  static const String dangerZoneTitle = 'Zona Berbahaya';
  static const String deleteAccountWarning =
      'Akun, favorit, dan catatanmu akan dihapus permanen. Tindakan ini tidak dapat dibatalkan.';
  static const String deleteAccountButton = 'Hapus akun';
  static const String deleteAccountDialogTitle = 'Hapus Akun Permanen?';
  static const String deleteAccountDialogBody =
      'Semua data akun, daftar favorit, dan catatan pribadimu di perangkat ini akan dihapus dan tidak dapat dikembalikan.';
}
```

### `lib/core/utils/app_toast.dart`
```dart
import 'package:material_ui/material_ui.dart';

/// Displays consistent floating snackbar feedback across screens.
void showAppToast(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
}
```

### `lib/core/theme/app_colors.dart`
```dart
import 'package:material_ui/material_ui.dart';

/// Fixed brand palette and theme-resolved color tokens derived from the Kulineria UI Kit.
class AppColors {
  const AppColors._();

  // Base palette
  static const Color black = Color(0xFF000000);
  static const Color flame = Color(0xFFDE602A);
  static const Color walnut = Color(0xFF724319);
  static const Color porcelain = Color(0xFFFAF9F6);

  // Dark mode additions
  static const Color char = Color(0xFF1A120C);
  static const Color apricot = Color(0xFFFFB38A);
  static const Color darkMuted = Color(0xFFBFA999);
  static const Color darkLine = Color(0x29FAF9F6);
  static const Color darkSoft = Color(0x1FDE602A);

  // Light mode additions
  static const Color white = Color(0xFFFFFFFF);
  static const Color sand = Color(0xFFEFE3D3);
  static const Color espresso = Color(0xFF2B1B10);
  static const Color lightMuted = Color(0xFF6B5444);
  static const Color lightLine = Color(0x3D724319);
  static const Color lightFlameTint = Color(0x1ADE602A);
  static const Color lightPill = Color(0x24724319);
  static const Color darkPill = Color(0x38DE602A);

  // Shadow colors
  static const Color lightShadowSm = Color(0x142B1B10);
  static const Color lightShadowLg = Color(0x73724319);
  static const Color darkShadowSm = Color(0x99000000);
  static const Color darkShadowLg = Color(0xE6000000);

  // Semantic colors
  static const Color dangerLight = Color(0xFFB3261E);
  static const Color dangerDark = Color(0xFFFF8A80);
  static const Color starGold = Color(0xFFE08B1F);
  static const Color googleBlue = Color(0xFF4285F4);

  static AppPalette of(BuildContext context) {
    return Theme.of(context).extension<AppPalette>() ?? AppPalette.light;
  }
}

/// Theme extension providing semantic surface, text, and accent tokens to widgets.
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.bg,
    required this.surface,
    required this.soft,
    required this.text,
    required this.muted,
    required this.line,
    required this.hi,
    required this.onHi,
    required this.alt,
    required this.onAlt,
    required this.navPill,
    required this.navActive,
    required this.pill,
    required this.onPill,
    required this.cardShadows,
    required this.accentGlow,
    required this.danger,
    required this.onDanger,
    required this.star,
  });

  final Color bg;
  final Color surface;
  final Color soft;
  final Color text;
  final Color muted;
  final Color line;
  final Color hi;
  final Color onHi;
  final Color alt;
  final Color onAlt;
  final Color navPill;
  final Color navActive;
  final Color pill;
  final Color onPill;
  final List<BoxShadow> cardShadows;
  final BoxShadow accentGlow;
  final Color danger;
  final Color onDanger;
  final Color star;

  static const AppPalette light = AppPalette(
    bg: AppColors.porcelain,
    surface: AppColors.white,
    soft: AppColors.sand,
    text: AppColors.espresso,
    muted: AppColors.lightMuted,
    line: AppColors.lightLine,
    hi: AppColors.walnut,
    onHi: AppColors.porcelain,
    alt: AppColors.flame,
    onAlt: AppColors.white,
    navPill: AppColors.lightFlameTint,
    navActive: AppColors.flame,
    pill: AppColors.lightPill,
    onPill: AppColors.walnut,
    cardShadows: [
      BoxShadow(
        color: AppColors.lightShadowSm,
        offset: Offset(0, 1),
        blurRadius: 2,
      ),
      BoxShadow(
        color: AppColors.lightShadowLg,
        offset: Offset(0, 10),
        blurRadius: 26,
        spreadRadius: -14,
      ),
    ],
    accentGlow: BoxShadow(
      color: Color(0xBFDE602A),
      offset: Offset(0, 6),
      blurRadius: 22,
      spreadRadius: -6,
    ),
    danger: AppColors.dangerLight,
    onDanger: AppColors.white,
    star: AppColors.starGold,
  );

  static const AppPalette dark = AppPalette(
    bg: AppColors.black,
    surface: AppColors.char,
    soft: AppColors.darkSoft,
    text: AppColors.porcelain,
    muted: AppColors.darkMuted,
    line: AppColors.darkLine,
    hi: AppColors.flame,
    onHi: AppColors.black,
    alt: AppColors.apricot,
    onAlt: AppColors.black,
    navPill: AppColors.darkSoft,
    navActive: AppColors.flame,
    pill: AppColors.darkPill,
    onPill: AppColors.apricot,
    cardShadows: [
      BoxShadow(
        color: AppColors.darkShadowSm,
        offset: Offset(0, 1),
        blurRadius: 2,
      ),
      BoxShadow(
        color: AppColors.darkShadowLg,
        offset: Offset(0, 10),
        blurRadius: 26,
        spreadRadius: -14,
      ),
    ],
    accentGlow: BoxShadow(
      color: Color(0xBFFFb38A),
      offset: Offset(0, 6),
      blurRadius: 22,
      spreadRadius: -6,
    ),
    danger: AppColors.dangerDark,
    onDanger: AppColors.black,
    star: AppColors.apricot,
  );

  @override
  AppPalette copyWith({
    Color? bg,
    Color? surface,
    Color? soft,
    Color? text,
    Color? muted,
    Color? line,
    Color? hi,
    Color? onHi,
    Color? alt,
    Color? onAlt,
    Color? navPill,
    Color? navActive,
    Color? pill,
    Color? onPill,
    List<BoxShadow>? cardShadows,
    BoxShadow? accentGlow,
    Color? danger,
    Color? onDanger,
    Color? star,
  }) {
    return AppPalette(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      soft: soft ?? this.soft,
      text: text ?? this.text,
      muted: muted ?? this.muted,
      line: line ?? this.line,
      hi: hi ?? this.hi,
      onHi: onHi ?? this.onHi,
      alt: alt ?? this.alt,
      onAlt: onAlt ?? this.onAlt,
      navPill: navPill ?? this.navPill,
      navActive: navActive ?? this.navActive,
      pill: pill ?? this.pill,
      onPill: onPill ?? this.onPill,
      cardShadows: cardShadows ?? this.cardShadows,
      accentGlow: accentGlow ?? this.accentGlow,
      danger: danger ?? this.danger,
      onDanger: onDanger ?? this.onDanger,
      star: star ?? this.star,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      soft: Color.lerp(soft, other.soft, t)!,
      text: Color.lerp(text, other.text, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      line: Color.lerp(line, other.line, t)!,
      hi: Color.lerp(hi, other.hi, t)!,
      onHi: Color.lerp(onHi, other.onHi, t)!,
      alt: Color.lerp(alt, other.alt, t)!,
      onAlt: Color.lerp(onAlt, other.onAlt, t)!,
      navPill: Color.lerp(navPill, other.navPill, t)!,
      navActive: Color.lerp(navActive, other.navActive, t)!,
      pill: Color.lerp(pill, other.pill, t)!,
      onPill: Color.lerp(onPill, other.onPill, t)!,
      cardShadows: BoxShadow.lerpList(cardShadows, other.cardShadows, t)!,
      accentGlow: BoxShadow.lerp(accentGlow, other.accentGlow, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      onDanger: Color.lerp(onDanger, other.onDanger, t)!,
      star: Color.lerp(star, other.star, t)!,
    );
  }
}
```

### `lib/core/theme/app_theme.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Centralized Material 3 theme builder matching the Kulineria UI Kit.
class AppTheme {
  const AppTheme._();

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusCard = 16;
  static const double radiusNav = 20;
  static const double radiusPill = 999;

  static BoxDecoration cardDecoration(BuildContext context) {
    final palette = AppColors.of(context);
    return BoxDecoration(
      color: palette.surface,
      borderRadius: BorderRadius.circular(radiusCard),
      boxShadow: palette.cardShadows,
    );
  }

  static Widget cardContainer({
    required BuildContext context,
    required Widget child,
  }) {
    return Container(
      decoration: cardDecoration(context),
      clipBehavior: Clip.antiAlias,
      child: Material(type: MaterialType.transparency, child: child),
    );
  }

  static ThemeData light() => _build(Brightness.light, AppPalette.light);

  static ThemeData dark() => _build(Brightness.dark, AppPalette.dark);

  static ThemeData _build(Brightness brightness, AppPalette p) {
    final bool isDark = brightness == Brightness.dark;
    final ColorScheme scheme = ColorScheme(
      brightness: brightness,
      primary: p.alt,
      onPrimary: p.onAlt,
      secondary: p.hi,
      onSecondary: p.onHi,
      error: p.danger,
      onError: p.onDanger,
      surface: p.surface,
      onSurface: p.text,
      outline: p.line,
      surfaceContainerHighest: p.soft,
    );

    final TextTheme baseBody = GoogleFonts.dmSansTextTheme(
      ThemeData(brightness: brightness).textTheme,
    );
    final TextTheme headingFont = GoogleFonts.bricolageGrotesqueTextTheme(
      baseBody,
    );

    final TextTheme textTheme = baseBody.copyWith(
      displaySmall: headingFont.displaySmall?.copyWith(
        fontWeight: FontWeight.w800,
        color: p.text,
        letterSpacing: -0.5,
      ),
      headlineMedium: headingFont.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        color: p.text,
        letterSpacing: -0.3,
      ),
      headlineSmall: headingFont.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: p.text,
        letterSpacing: -0.2,
      ),
      titleLarge: headingFont.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: p.text,
      ),
      titleMedium: headingFont.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: p.text,
      ),
      titleSmall: baseBody.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: p.text,
      ),
      bodyLarge: baseBody.bodyLarge?.copyWith(color: p.text, height: 1.5),
      bodyMedium: baseBody.bodyMedium?.copyWith(color: p.text, height: 1.5),
      bodySmall: baseBody.bodySmall?.copyWith(color: p.muted, height: 1.4),
      labelLarge: baseBody.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      labelMedium: baseBody.labelMedium?.copyWith(fontWeight: FontWeight.w500),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.bg,
      textTheme: textTheme,
      extensions: [p],
      appBarTheme: AppBarTheme(
        backgroundColor: p.bg,
        foregroundColor: p.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: p.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
      dividerTheme: DividerThemeData(color: p.line, thickness: 1, space: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.soft,
        hintStyle: TextStyle(
          color: p.muted.withValues(alpha: 0.8),
          fontSize: 15,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: p.hi, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: p.danger, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: p.danger, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style:
            FilledButton.styleFrom(
              backgroundColor: isDark ? p.hi : p.alt,
              foregroundColor: isDark ? p.onHi : p.onAlt,
              shadowColor: p.alt.withValues(alpha: 0.75),
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: const StadiumBorder(),
              textStyle: textTheme.labelLarge?.copyWith(fontSize: 15),
            ).copyWith(
              elevation: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) return 0;
                return 8;
              }),
            ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
              foregroundColor: p.text,
              side: BorderSide.none,
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: const StadiumBorder(),
              textStyle: textTheme.labelLarge?.copyWith(fontSize: 15),
            ).copyWith(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.pressed) ||
                    states.contains(WidgetState.hovered)) {
                  return Color.lerp(p.soft, p.text, 0.05);
                }
                return p.soft;
              }),
            ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.hi,
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(shape: const CircleBorder()),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        shape: CircleBorder(),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.text,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: p.bg,
          fontWeight: FontWeight.w600,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: BorderSide.none,
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark ? p.hi : p.alt;
          }
          return p.line;
        }),
        checkColor: WidgetStateProperty.all(isDark ? p.onHi : p.onAlt),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.bg,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
    );
  }
}
```

### `lib/data/culinary_repository.dart`
```dart
import 'dart:convert';

import 'package:flutter/services.dart';

import '../core/constants/asset_paths.dart';
import '../models/culinary.dart';

/// Loads read-only Nusantara culinary catalog items from bundled JSON assets.
class CulinaryRepository {
  CulinaryRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<List<Culinary>> loadAll() async {
    final raw = await _bundle.loadString(AssetPaths.culinariesJson);
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => Culinary.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
```

### `lib/data/local_storage_service.dart`
```dart
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/favorite.dart';
import '../models/note.dart';
import '../models/user_profile.dart';

/// Single gateway for all on-device persistence via SharedPreferences.
class LocalStorageService {
  static const String _keyFavorites = 'kulineria_favorites';
  static const String _keyNotes = 'kulineria_notes';
  static const String _keyProfile = 'kulineria_profile';
  static const String _keyPassword = 'kulineria_password';
  static const String _keyLoggedIn = 'kulineria_logged_in';
  static const String _keyRememberMe = 'kulineria_remember_me';
  static const String _keyDarkTheme = 'kulineria_dark_theme';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  // Favorites
  Future<List<Favorite>> loadFavorites() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_keyFavorites);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => Favorite.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveFavorites(List<Favorite> favorites) async {
    final prefs = await _prefs;
    final encoded = jsonEncode(favorites.map((e) => e.toJson()).toList());
    await prefs.setString(_keyFavorites, encoded);
  }

  // Notes
  Future<List<Note>> loadNotes() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_keyNotes);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list.map((e) => Note.fromJson(e as Map<String, dynamic>)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveNotes(List<Note> notes) async {
    final prefs = await _prefs;
    final encoded = jsonEncode(notes.map((e) => e.toJson()).toList());
    await prefs.setString(_keyNotes, encoded);
  }

  // Auth & Profile
  Future<UserProfile?> loadProfile() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_keyProfile);
    if (raw == null || raw.isEmpty) return null;
    try {
      return UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await _prefs;
    await prefs.setString(_keyProfile, jsonEncode(profile.toJson()));
  }

  Future<String?> loadPassword() async {
    final prefs = await _prefs;
    return prefs.getString(_keyPassword);
  }

  Future<void> savePassword(String password) async {
    final prefs = await _prefs;
    await prefs.setString(_keyPassword, password);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyLoggedIn) ?? false;
  }

  Future<void> setLoggedIn(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyLoggedIn, value);
  }

  Future<bool> isRememberMe() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyRememberMe) ?? true;
  }

  Future<void> setRememberMe(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyRememberMe, value);
  }

  Future<void> clearAccountData() async {
    final prefs = await _prefs;
    await prefs.remove(_keyProfile);
    await prefs.remove(_keyPassword);
    await prefs.remove(_keyLoggedIn);
    await prefs.remove(_keyRememberMe);
    await prefs.remove(_keyFavorites);
    await prefs.remove(_keyNotes);
  }

  // Theme
  Future<bool> isDarkTheme() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyDarkTheme) ?? false;
  }

  Future<void> setDarkTheme(bool isDark) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyDarkTheme, isDark);
  }
}
```

### `lib/models/culinary.dart`
```dart
/// Read-only culinary catalog item loaded from bundled JSON seed data.
class Culinary {
  const Culinary({
    required this.id,
    required this.name,
    required this.image,
    required this.region,
    required this.province,
    required this.island,
    required this.category,
    required this.description,
    required this.mainIngredients,
    required this.characteristics,
    required this.rating,
    required this.reviewCount,
    required this.isFeatured,
  });

  final String id;
  final String name;
  final String image;
  final String region;
  final String province;
  final String island;
  final String category;
  final String description;
  final List<String> mainIngredients;
  final List<String> characteristics;
  final double rating;
  final int reviewCount;
  final bool isFeatured;

  String get fullOrigin => '$region, $province';

  factory Culinary.fromJson(Map<String, dynamic> json) {
    return Culinary(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      image: json['image'] as String? ?? '',
      region: json['region'] as String? ?? '',
      province: json['province'] as String? ?? '',
      island: json['island'] as String? ?? '',
      category: json['category'] as String? ?? '',
      description: json['description'] as String? ?? '',
      mainIngredients: (json['mainIngredients'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      characteristics: (json['characteristics'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
      isFeatured: json['isFeatured'] as bool? ?? false,
    );
  }
}
```

### `lib/models/favorite.dart`
```dart
/// Local favorite entry linking a culinary ID to the timestamp saved.
class Favorite {
  const Favorite({required this.culinaryId, required this.createdAt});

  final String culinaryId;
  final DateTime createdAt;

  factory Favorite.fromJson(Map<String, dynamic> json) {
    return Favorite(
      culinaryId: json['culinaryId'] as String? ?? '',
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'culinaryId': culinaryId, 'createdAt': createdAt.toIso8601String()};
  }
}
```

### `lib/models/note.dart`
```dart
/// Local personal note attached to a specific culinary item.
class Note {
  const Note({
    required this.id,
    required this.culinaryId,
    required this.text,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String culinaryId;
  final String text;
  final DateTime createdAt;
  final DateTime updatedAt;

  Note copyWith({
    String? id,
    String? culinaryId,
    String? text,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      culinaryId: culinaryId ?? this.culinaryId,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    final created =
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now();
    return Note(
      id: json['id'] as String? ?? '',
      culinaryId: json['culinaryId'] as String? ?? '',
      text: json['text'] as String? ?? '',
      createdAt: created,
      updatedAt:
          DateTime.tryParse(json['updatedAt'] as String? ?? '') ?? created,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'culinaryId': culinaryId,
      'text': text,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
```

### `lib/models/user_profile.dart`
```dart
/// Local user profile persisted on device.
class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.email,
    required this.domicile,
  });

  final String fullName;
  final String email;
  final String domicile;

  String get firstName {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return 'Teman';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  String get initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'KU';
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  UserProfile copyWith({String? fullName, String? email, String? domicile}) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      domicile: domicile ?? this.domicile,
    );
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      domicile: json['domicile'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'fullName': fullName, 'email': email, 'domicile': domicile};
  }
}
```

### `lib/providers/theme_provider.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../data/local_storage_service.dart';

/// Manages light/dark theme mode with local persistence.
class ThemeProvider extends ChangeNotifier {
  ThemeProvider(this._storage);

  final LocalStorageService _storage;
  bool _isDark = false;

  bool get isDark => _isDark;
  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  Future<void> init() async {
    _isDark = await _storage.isDarkTheme();
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _isDark = !_isDark;
    notifyListeners();
    await _storage.setDarkTheme(_isDark);
  }
}
```

### `lib/providers/auth_provider.dart`
```dart
import 'package:flutter/foundation.dart';

import '../core/constants/strings.dart';
import '../data/local_storage_service.dart';
import '../models/user_profile.dart';

/// Manages local-only authentication and user profile state.
class AuthProvider extends ChangeNotifier {
  AuthProvider(this._storage);

  final LocalStorageService _storage;

  UserProfile? _profile;
  bool _isLoggedIn = false;
  bool _rememberMe = true;
  bool _isInitialized = false;
  String? _errorMessage;

  UserProfile? get profile => _profile;
  bool get isLoggedIn => _isLoggedIn;
  bool get rememberMe => _rememberMe;
  bool get isInitialized => _isInitialized;
  String? get errorMessage => _errorMessage;
  String? get rememberedEmail => _rememberMe ? _profile?.email : null;

  Future<void> init() async {
    _profile = await _storage.loadProfile();
    _isLoggedIn = await _storage.isLoggedIn();
    _rememberMe = await _storage.isRememberMe();
    _isInitialized = true;
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }

  Future<bool> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    _errorMessage = null;
    final savedProfile = await _storage.loadProfile();
    final savedPassword = await _storage.loadPassword();

    if (savedProfile == null || savedPassword == null) {
      _errorMessage = AppStrings.errorAccountNotFound;
      notifyListeners();
      return false;
    }

    final normalizedEmail = email.trim().toLowerCase();
    if (savedProfile.email.toLowerCase() != normalizedEmail ||
        savedPassword != password) {
      _errorMessage = AppStrings.errorWrongCredentials;
      notifyListeners();
      return false;
    }

    _profile = savedProfile;
    _isLoggedIn = true;
    _rememberMe = rememberMe;
    await _storage.setLoggedIn(true);
    await _storage.setRememberMe(rememberMe);
    notifyListeners();
    return true;
  }

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    _errorMessage = null;
    final newProfile = UserProfile(
      fullName: fullName.trim(),
      email: email.trim(),
      domicile: '',
    );
    await _storage.saveProfile(newProfile);
    await _storage.savePassword(password);
    await _storage.setLoggedIn(true);
    await _storage.setRememberMe(true);

    _profile = newProfile;
    _isLoggedIn = true;
    _rememberMe = true;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String fullName,
    required String email,
    required String domicile,
  }) async {
    final updated = UserProfile(
      fullName: fullName.trim(),
      email: email.trim(),
      domicile: domicile.trim(),
    );
    _profile = updated;
    await _storage.saveProfile(updated);
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    await _storage.setLoggedIn(false);
    notifyListeners();
  }

  Future<void> deleteAccount() async {
    await _storage.clearAccountData();
    _profile = null;
    _isLoggedIn = false;
    _rememberMe = true;
    _errorMessage = null;
    notifyListeners();
  }
}
```

### `lib/providers/culinary_provider.dart`
```dart
import 'package:flutter/foundation.dart';

import '../core/constants/strings.dart';
import '../data/culinary_repository.dart';
import '../models/culinary.dart';

enum CulinarySort { relevance, rating, name }

/// Provides catalog data, home category filtering, and combined search/filter state.
class CulinaryProvider extends ChangeNotifier {
  CulinaryProvider(this._repository);

  final CulinaryRepository _repository;

  List<Culinary> _items = [];
  bool _isLoading = false;
  String? _errorMessage;

  String _homeCategory = AppStrings.all;
  String _searchQuery = '';
  String _selectedCategory = AppStrings.all;
  String _selectedIsland = AppStrings.all;
  CulinarySort _sortBy = CulinarySort.relevance;

  List<Culinary> get allItems => List.unmodifiable(_items);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get homeCategory => _homeCategory;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  String get selectedIsland => _selectedIsland;
  CulinarySort get sortBy => _sortBy;

  bool get hasActiveFilters =>
      _selectedCategory != AppStrings.all || _selectedIsland != AppStrings.all;

  List<Culinary> get featuredItems =>
      _items.where((item) => item.isFeatured).toList();

  List<Culinary> get homeItems {
    if (_homeCategory == AppStrings.all) return allItems;
    return _items.where((item) => item.category == _homeCategory).toList();
  }

  List<Culinary> get searchResults {
    final results = _filterItems(
      query: _searchQuery,
      category: _selectedCategory,
      island: _selectedIsland,
    );

    switch (_sortBy) {
      case CulinarySort.relevance:
        if (_searchQuery.trim().isNotEmpty) {
          final q = _searchQuery.trim().toLowerCase();
          results.sort((a, b) {
            final aStarts = a.name.toLowerCase().startsWith(q) ? 0 : 1;
            final bStarts = b.name.toLowerCase().startsWith(q) ? 0 : 1;
            if (aStarts != bStarts) return aStarts.compareTo(bStarts);
            return b.rating.compareTo(a.rating);
          });
        }
        break;
      case CulinarySort.rating:
        results.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case CulinarySort.name:
        results.sort((a, b) => a.name.compareTo(b.name));
        break;
    }
    return results;
  }

  Culinary? findById(String id) {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  Future<void> loadCatalog() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _items = await _repository.loadAll();
    } catch (_) {
      _errorMessage = AppStrings.catalogLoadError;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setHomeCategory(String category) {
    if (_homeCategory == category) return;
    _homeCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void setSelectedIsland(String island) {
    if (_selectedIsland == island) return;
    _selectedIsland = island;
    notifyListeners();
  }

  void applyFilters({required String category, required String island}) {
    if (_selectedCategory == category && _selectedIsland == island) return;
    _selectedCategory = category;
    _selectedIsland = island;
    notifyListeners();
  }

  void resetFilters() {
    if (!hasActiveFilters) return;
    _selectedCategory = AppStrings.all;
    _selectedIsland = AppStrings.all;
    notifyListeners();
  }

  void resetSearchAndFilters() {
    if (_searchQuery.isEmpty &&
        !hasActiveFilters &&
        _sortBy == CulinarySort.relevance) {
      return;
    }
    _searchQuery = '';
    _selectedCategory = AppStrings.all;
    _selectedIsland = AppStrings.all;
    _sortBy = CulinarySort.relevance;
    notifyListeners();
  }

  void setSortBy(CulinarySort sort) {
    if (_sortBy == sort) return;
    _sortBy = sort;
    notifyListeners();
  }

  int countMatchesForFilter({
    required String category,
    required String island,
  }) {
    return _filterItems(
      query: _searchQuery,
      category: category,
      island: island,
    ).length;
  }

  List<Culinary> _filterItems({
    required String query,
    required String category,
    required String island,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return _items.where((item) {
      final matchesCategory =
          category == AppStrings.all || item.category == category;
      final matchesIsland = island == AppStrings.all || item.island == island;
      if (!matchesCategory || !matchesIsland) return false;
      if (normalizedQuery.isEmpty) return true;
      return item.name.toLowerCase().contains(normalizedQuery) ||
          item.region.toLowerCase().contains(normalizedQuery) ||
          item.province.toLowerCase().contains(normalizedQuery) ||
          item.island.toLowerCase().contains(normalizedQuery);
    }).toList();
  }
}
```

### `lib/providers/favorites_provider.dart`
```dart
import 'package:flutter/foundation.dart';

import '../core/constants/strings.dart';
import '../data/local_storage_service.dart';
import '../models/culinary.dart';
import '../models/favorite.dart';

/// Manages locally persisted favorite culinary items.
class FavoritesProvider extends ChangeNotifier {
  FavoritesProvider(this._storage);

  final LocalStorageService _storage;
  List<Favorite> _favorites = [];

  List<Favorite> get favorites => List.unmodifiable(_favorites);
  int get count => _favorites.length;

  Future<void> init() async {
    _favorites = await _storage.loadFavorites();
    _favorites.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    notifyListeners();
  }

  bool isFavorite(String culinaryId) {
    return _favorites.any((fav) => fav.culinaryId == culinaryId);
  }

  /// Toggles favorite status and returns `true` when added, `false` when removed.
  Future<bool> toggleFavorite(String culinaryId) async {
    final index = _favorites.indexWhere((fav) => fav.culinaryId == culinaryId);
    final bool added;
    if (index >= 0) {
      _favorites.removeAt(index);
      added = false;
    } else {
      _favorites.insert(
        0,
        Favorite(culinaryId: culinaryId, createdAt: DateTime.now()),
      );
      added = true;
    }
    notifyListeners();
    await _storage.saveFavorites(_favorites);
    return added;
  }

  List<Culinary> resolveCulinaries(
    List<Culinary> catalog, {
    String category = AppStrings.all,
    bool newestFirst = true,
  }) {
    final byId = {for (final item in catalog) item.id: item};
    final sorted = List<Favorite>.from(_favorites)
      ..sort(
        (a, b) => newestFirst
            ? b.createdAt.compareTo(a.createdAt)
            : a.createdAt.compareTo(b.createdAt),
      );

    final result = <Culinary>[];
    for (final fav in sorted) {
      final dish = byId[fav.culinaryId];
      if (dish == null) continue;
      if (category != AppStrings.all && dish.category != category) continue;
      result.add(dish);
    }
    return result;
  }

  int countForCategory(List<Culinary> catalog, String category) {
    if (category == AppStrings.all) {
      return resolveCulinaries(catalog).length;
    }
    return resolveCulinaries(catalog, category: category).length;
  }

  void clear() {
    _favorites = [];
    notifyListeners();
  }
}
```

### `lib/providers/notes_provider.dart`
```dart
import 'package:flutter/foundation.dart';

import '../data/local_storage_service.dart';
import '../models/note.dart';

/// Manages locally persisted personal culinary notes (CRUD).
class NotesProvider extends ChangeNotifier {
  NotesProvider(this._storage);

  final LocalStorageService _storage;
  List<Note> _notes = [];

  List<Note> get notes => List.unmodifiable(_notes);
  int get count => _notes.length;

  Future<void> init() async {
    _notes = await _storage.loadNotes();
    _sortByLatest();
    notifyListeners();
  }

  List<Note> notesFor(String culinaryId) {
    return _notes.where((note) => note.culinaryId == culinaryId).toList();
  }

  Future<void> addNote({
    required String culinaryId,
    required String text,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final now = DateTime.now();
    final note = Note(
      id: now.microsecondsSinceEpoch.toString(),
      culinaryId: culinaryId,
      text: trimmed,
      createdAt: now,
      updatedAt: now,
    );
    _notes.insert(0, note);
    notifyListeners();
    await _storage.saveNotes(_notes);
  }

  Future<void> updateNote({required String id, required String text}) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final index = _notes.indexWhere((n) => n.id == id);
    if (index < 0) return;

    _notes[index] = _notes[index].copyWith(
      text: trimmed,
      updatedAt: DateTime.now(),
    );
    _sortByLatest();
    notifyListeners();
    await _storage.saveNotes(_notes);
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
    await _storage.saveNotes(_notes);
  }

  void clear() {
    _notes = [];
    notifyListeners();
  }

  void _sortByLatest() {
    _notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }
}
```

### `lib/widgets/app_bottom_nav.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../core/constants/strings.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';

/// 4-tab WhatsApp-style bottom navigation bar matching the new Kulineria UI Kit.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final baseLabel = Theme.of(context).textTheme.labelMedium;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 6, 14, 10),
        child: Container(
          padding: const EdgeInsets.fromLTRB(6, 10, 6, 8),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(AppTheme.radiusNav),
            boxShadow: palette.cardShadows,
          ),
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              backgroundColor: Colors.transparent,
              elevation: 0,
              height: 58,
              indicatorColor: palette.pill,
              indicatorShape: const StadiumBorder(),
              labelPadding: const EdgeInsets.only(top: 4),
              iconTheme: WidgetStateProperty.resolveWith((states) {
                final selected = states.contains(WidgetState.selected);
                return IconThemeData(
                  size: 22,
                  color: selected ? palette.onPill : palette.muted,
                );
              }),
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                final selected = states.contains(WidgetState.selected);
                return baseLabel?.copyWith(
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? palette.text : palette.muted,
                );
              }),
            ),
            child: NavigationBar(
              selectedIndex: currentIndex,
              onDestinationSelected: onTap,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: AppStrings.navHome,
                ),
                NavigationDestination(
                  icon: Icon(Icons.search),
                  selectedIcon: Icon(Icons.search),
                  label: AppStrings.navSearch,
                ),
                NavigationDestination(
                  icon: Icon(Icons.favorite_border),
                  selectedIcon: Icon(Icons.favorite),
                  label: AppStrings.navFavorites,
                ),
                NavigationDestination(
                  icon: Icon(Icons.sticky_note_2_outlined),
                  selectedIcon: Icon(Icons.sticky_note_2),
                  label: AppStrings.navNotes,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

### `lib/widgets/category_chip.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Pill-shaped selectable chip styled after the Kulineria UI Kit.
class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color activeBg = isDark ? palette.hi : palette.alt;
    final Color activeFg = isDark ? palette.onHi : palette.onAlt;

    return Material(
      color: selected ? activeBg : palette.soft,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 16,
                  color: selected ? activeFg : palette.muted,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 13.5,
                  color: selected ? activeFg : palette.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### `lib/widgets/empty_state.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Shared empty/error state view with icon, message, and optional CTA button.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: palette.soft,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 34, color: palette.alt),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: palette.muted),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 20),
              FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
```

### `lib/widgets/culinary_image.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Displays a bundled dish asset image decoded near its display size with error fallback.
class CulinaryImage extends StatelessWidget {
  const CulinaryImage({
    super.key,
    required this.imagePath,
    this.width,
    this.height,
    this.cacheWidth,
    this.cacheHeight,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.iconSize = 36,
  });

  final String imagePath;
  final double? width;
  final double? height;
  final int? cacheWidth;
  final int? cacheHeight;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final double dpr = MediaQuery.devicePixelRatioOf(context);
    final int? resolvedCacheWidth =
        cacheWidth ?? (width != null ? (width! * dpr).round() : null);
    final int? resolvedCacheHeight =
        cacheHeight ?? (height != null ? (height! * dpr).round() : null);

    Widget child = Image.asset(
      imagePath,
      width: width,
      height: height,
      cacheWidth: resolvedCacheWidth,
      cacheHeight: resolvedCacheHeight,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: palette.soft,
          alignment: Alignment.center,
          child: Icon(
            Icons.restaurant_rounded,
            size: iconSize,
            color: palette.hi,
          ),
        );
      },
    );

    if (borderRadius != null) {
      child = ClipRRect(borderRadius: borderRadius!, child: child);
    }
    return child;
  }
}
```

### `lib/widgets/culinary_card.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/culinary.dart';
import '../providers/favorites_provider.dart';
import 'culinary_image.dart';

/// Grid card displaying photo, category badge, favorite toggle, name, and origin.
class CulinaryCard extends StatelessWidget {
  const CulinaryCard({
    super.key,
    required this.culinary,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Culinary culinary;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AppTheme.cardContainer(
      context: context,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CulinaryImage(imagePath: culinary.image, cacheWidth: 480),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: palette.surface.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(
                          AppTheme.radiusPill,
                        ),
                      ),
                      child: Text(
                        culinary.category,
                        style: textTheme.labelMedium?.copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: palette.text,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Selector<FavoritesProvider, bool>(
                      selector: (_, fav) => fav.isFavorite(culinary.id),
                      builder: (context, isFavorite, _) {
                        return _FavoriteCircleButton(
                          isFavorite: isFavorite,
                          onTap: onToggleFavorite,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          culinary.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleMedium?.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 13,
                              color: palette.muted,
                            ),
                            const SizedBox(width: 3),
                            Expanded(
                              child: Text(
                                culinary.region,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  fontSize: 12.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.star_rounded, size: 15, color: palette.star),
                        const SizedBox(width: 3),
                        Text(
                          culinary.rating.toStringAsFixed(1),
                          style: textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: palette.text,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            culinary.island,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 11.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoriteCircleButton extends StatelessWidget {
  const _FavoriteCircleButton({required this.isFavorite, required this.onTap});

  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Material(
      color: isFavorite ? palette.pill : palette.soft,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            size: 18,
            color: isFavorite ? palette.hi : palette.muted,
          ),
        ),
      ),
    );
  }
}
```

### `lib/widgets/culinary_list_tile.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/culinary.dart';
import '../providers/favorites_provider.dart';
import 'culinary_image.dart';

/// Horizontal row card used on Search and Favorites screens.
class CulinaryListTile extends StatelessWidget {
  const CulinaryListTile({
    super.key,
    required this.culinary,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Culinary culinary;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final String primaryTag = culinary.characteristics.isNotEmpty
        ? culinary.characteristics.first
        : culinary.category;

    return AppTheme.cardContainer(
      context: context,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              CulinaryImage(
                imagePath: culinary.image,
                width: 82,
                height: 82,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      culinary.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: palette.muted,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            '${culinary.region}, ${culinary.province}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: palette.soft,
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusPill,
                            ),
                          ),
                          child: Text(
                            primaryTag,
                            style: textTheme.labelMedium?.copyWith(
                              fontSize: 11.5,
                              color: palette.text,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: palette.star,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              culinary.rating.toStringAsFixed(1),
                              style: textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Selector<FavoritesProvider, bool>(
                selector: (_, fav) => fav.isFavorite(culinary.id),
                builder: (context, isFavorite, _) {
                  return IconButton(
                    onPressed: onToggleFavorite,
                    style: IconButton.styleFrom(
                      backgroundColor: isFavorite ? palette.pill : palette.soft,
                    ),
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFavorite ? palette.hi : palette.muted,
                    ),
                    tooltip: isFavorite ? 'Hapus favorit' : 'Simpan favorit',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### `lib/screens/main_shell.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../widgets/app_bottom_nav.dart';
import 'favorites/favorites_screen.dart';
import 'home/home_screen.dart';
import 'notes/notes_screen.dart';
import 'search/search_screen.dart';

/// Main 4-tab navigation shell hosting Beranda, Cari, Favorit, and Catatan.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void _switchTab(int index) {
    if (_currentIndex == index) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onOpenSearch: () => _switchTab(1)),
      const SearchScreen(),
      FavoritesScreen(onExploreTap: () => _switchTab(1)),
      const NotesScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _switchTab,
      ),
    );
  }
}
```

### `lib/screens/auth/sign_in_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/auth_provider.dart';
import 'sign_up_screen.dart';

/// Local-only Sign In screen matching the Kulineria mockup & UI Kit.
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _rememberMe = true;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthProvider>();
    _rememberMe = auth.rememberMe;
    _emailController = TextEditingController(text: auth.rememberedEmail ?? '');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final auth = context.read<AuthProvider>();
    auth.clearError();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    final success = await auth.signIn(
      email: _emailController.text,
      password: _passwordController.text,
      rememberMe: _rememberMe,
    );
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    if (!success && auth.errorMessage != null) {
      showAppToast(context, auth.errorMessage!);
    }
  }

  String? _validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.errorEmailRequired;
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(v)) return AppStrings.errorEmailInvalid;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: palette.alt,
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusMd,
                            ),
                          ),
                          child: Icon(
                            Icons.local_fire_department_rounded,
                            color: palette.onAlt,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          AppStrings.appName,
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Text(
                      AppStrings.signInTitle,
                      style: textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppStrings.signInSubtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        color: palette.muted,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(AppStrings.emailLabel, style: textTheme.titleSmall),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: _validateEmail,
                      decoration: const InputDecoration(
                        hintText: AppStrings.emailHint,
                        prefixIcon: Icon(Icons.mail_outline_rounded),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(AppStrings.passwordLabel, style: textTheme.titleSmall),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submit(),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return AppStrings.errorPasswordRequired;
                        }
                        if (v.length < 8) {
                          return AppStrings.errorPasswordLength;
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: AppStrings.passwordHint,
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(
                              () => _obscurePassword = !_obscurePassword,
                            );
                          },
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              setState(() => _rememberMe = !_rememberMe);
                            },
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusSm,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: _rememberMe,
                                  onChanged: (value) {
                                    setState(() => _rememberMe = value ?? true);
                                  },
                                ),
                                Flexible(
                                  child: Text(
                                    AppStrings.rememberMe,
                                    style: textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            showAppToast(
                              context,
                              AppStrings.forgotPasswordSoon,
                            );
                          },
                          child: const Text(AppStrings.forgotPassword),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: _isSubmitting ? null : _submit,
                      child: const Text(AppStrings.signInButton),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            AppStrings.orSignInWith,
                            style: textTheme.bodySmall,
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () {
                        showAppToast(context, AppStrings.comingSoon);
                      },
                      icon: const Icon(Icons.g_mobiledata_rounded, size: 26),
                      label: const Text(AppStrings.continueWithGoogle),
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          AppStrings.noAccountPrompt,
                          style: textTheme.bodyMedium?.copyWith(
                            color: palette.muted,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const SignUpScreen(),
                              ),
                            );
                          },
                          child: Text(
                            AppStrings.registerNow,
                            style: textTheme.titleSmall?.copyWith(
                              color: palette.hi,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

### `lib/screens/auth/sign_up_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/auth_provider.dart';

/// Local-only Sign Up screen matching the Kulineria mockup & UI Kit.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _acceptedTerms = false;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_acceptedTerms) {
      showAppToast(context, AppStrings.errorTermsRequired);
      return;
    }

    setState(() => _isSubmitting = true);
    await context.read<AuthProvider>().signUp(
      fullName: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  String? _validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.errorEmailRequired;
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(v)) return AppStrings.errorEmailInvalid;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appName)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      AppStrings.signUpTitle,
                      style: textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppStrings.signUpSubtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        color: palette.muted,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(AppStrings.fullNameLabel, style: textTheme.titleSmall),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return AppStrings.errorNameRequired;
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        hintText: AppStrings.fullNameHint,
                        prefixIcon: Icon(Icons.person_outline_rounded),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(AppStrings.emailLabel, style: textTheme.titleSmall),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: _validateEmail,
                      decoration: const InputDecoration(
                        hintText: AppStrings.emailHint,
                        prefixIcon: Icon(Icons.mail_outline_rounded),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(AppStrings.passwordLabel, style: textTheme.titleSmall),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return AppStrings.errorPasswordRequired;
                        }
                        if (v.length < 8) {
                          return AppStrings.errorPasswordLength;
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: AppStrings.passwordMinHint,
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(
                              () => _obscurePassword = !_obscurePassword,
                            );
                          },
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () {
                        setState(() => _acceptedTerms = !_acceptedTerms);
                      },
                      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: _acceptedTerms,
                            onChanged: (value) {
                              setState(() => _acceptedTerms = value ?? false);
                            },
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Text(
                                AppStrings.termsLabel,
                                style: textTheme.bodySmall?.copyWith(
                                  color: palette.text,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _isSubmitting ? null : _submit,
                      child: const Text(AppStrings.signUpButton),
                    ),
                    const SizedBox(height: 14),
                    OutlinedButton.icon(
                      onPressed: () {
                        showAppToast(context, AppStrings.comingSoon);
                      },
                      icon: const Icon(Icons.g_mobiledata_rounded, size: 26),
                      label: const Text(AppStrings.continueWithGoogle),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          AppStrings.hasAccountPrompt,
                          style: textTheme.bodyMedium?.copyWith(
                            color: palette.muted,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Text(
                            AppStrings.signInHere,
                            style: textTheme.titleSmall?.copyWith(
                              color: palette.hi,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

### `lib/screens/home/widgets/home_header.dart`
```dart
import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// Pinned frosted top bar for HomeScreen wrapped in a RepaintBoundary.
class FrostedHomeHeaderDelegate extends SliverPersistentHeaderDelegate {
  const FrostedHomeHeaderDelegate({
    required this.height,
    required this.topPadding,
    required this.child,
  });

  final double height;
  final double topPadding;
  final Widget child;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final palette = AppColors.of(context);
    return RepaintBoundary(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            color: palette.bg.withValues(alpha: 0.82),
            padding: EdgeInsets.only(top: topPadding),
            child: child,
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant FrostedHomeHeaderDelegate oldDelegate) {
    return height != oldDelegate.height ||
        topPadding != oldDelegate.topPadding ||
        child != oldDelegate.child;
  }
}
```

### `lib/screens/home/widgets/hero_featured_card.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/culinary.dart';
import '../../../providers/favorites_provider.dart';
import '../../../widgets/culinary_image.dart';

/// Featured culinary hero card used in HomeScreen's horizontal carousel.
class HeroFeaturedCard extends StatelessWidget {
  const HeroFeaturedCard({
    super.key,
    required this.culinary,
    required this.onTap,
    required this.onToggleFavorite,
  });

  final Culinary culinary;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AppTheme.cardContainer(
      context: context,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CulinaryImage(imagePath: culinary.image, cacheWidth: 720),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    palette.bg.withValues(alpha: 0.05),
                    AppColors.black.withValues(alpha: 0.78),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: palette.alt,
                  borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star_rounded, size: 14, color: palette.onAlt),
                    const SizedBox(width: 4),
                    Text(
                      'Pilihan · ${culinary.rating.toStringAsFixed(1)}',
                      style: textTheme.labelMedium?.copyWith(
                        color: palette.onAlt,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Selector<FavoritesProvider, bool>(
                selector: (_, fav) => fav.isFavorite(culinary.id),
                builder: (context, isFavorite, _) {
                  return Material(
                    color: isFavorite ? palette.pill : palette.soft,
                    shape: const CircleBorder(),
                    child: InkWell(
                      onTap: onToggleFavorite,
                      customBorder: const CircleBorder(),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 20,
                          color: isFavorite ? palette.hi : palette.muted,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    culinary.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.porcelain,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppColors.sand,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${culinary.region}, ${culinary.province}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.sand,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### `lib/screens/home/home_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../models/culinary.dart';
import '../../providers/auth_provider.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/culinary_card.dart';
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';
import '../profile/profile_screen.dart';
import '../search/filter_sheet.dart';
import 'widgets/hero_featured_card.dart';
import 'widgets/home_header.dart';

/// Home screen ("Beranda") with frosted header, hero featured card, and 2-column grid.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenSearch});

  final VoidCallback onOpenSearch;

  String _greetingText(String firstName) {
    final hour = DateTime.now().hour;
    final String salutation;
    if (hour >= 4 && hour < 11) {
      salutation = 'Selamat pagi';
    } else if (hour >= 11 && hour < 15) {
      salutation = 'Selamat siang';
    } else if (hour >= 15 && hour < 18) {
      salutation = 'Selamat sore';
    } else {
      salutation = 'Selamat malam';
    }
    return '$salutation, $firstName';
  }

  Future<void> _openFilterSheet(BuildContext context) async {
    final applied = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const FilterSheet(),
    );
    if (applied == true && context.mounted) {
      onOpenSearch();
    }
  }

  Future<void> _toggleFav(BuildContext context, Culinary dish) async {
    final added = await context.read<FavoritesProvider>().toggleFavorite(
      dish.id,
    );
    if (!context.mounted) return;
    showAppToast(
      context,
      added ? AppStrings.favoriteAddedToast : AppStrings.favoriteRemovedToast,
    );
  }

  void _openDetail(BuildContext context, Culinary dish) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(culinaryId: dish.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    final firstName = context.select<AuthProvider, String>(
      (a) => a.profile?.firstName ?? 'Teman',
    );
    final initials = context.select<AuthProvider, String>(
      (a) => a.profile?.initials ?? 'KU',
    );
    final isDark = context.select<ThemeProvider, bool>((t) => t.isDark);

    final isLoading = context.select<CulinaryProvider, bool>(
      (c) => c.isLoading,
    );
    final errorMessage = context.select<CulinaryProvider, String?>(
      (c) => c.errorMessage,
    );
    final homeCategory = context.select<CulinaryProvider, String>(
      (c) => c.homeCategory,
    );
    final featured = context.select<CulinaryProvider, List<Culinary>>(
      (c) => c.featuredItems,
    );
    final items = context.select<CulinaryProvider, List<Culinary>>(
      (c) => c.homeItems,
    );

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return EmptyState(
        icon: Icons.error_outline_rounded,
        title: AppStrings.homeEmptyTitle,
        message: errorMessage,
        actionLabel: AppStrings.retry,
        onAction: context.read<CulinaryProvider>().loadCatalog,
      );
    }

    final double topInset = MediaQuery.paddingOf(context).top;

    return CustomScrollView(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: FrostedHomeHeaderDelegate(
            height: topInset + 78,
            topPadding: topInset,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _greetingText(firstName),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          AppStrings.homeSubtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyMedium?.copyWith(
                            color: palette.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: context.read<ThemeProvider>().toggleTheme,
                    tooltip: isDark ? 'Mode Terang' : 'Mode Gelap',
                    style: IconButton.styleFrom(backgroundColor: palette.soft),
                    icon: Icon(
                      isDark
                          ? Icons.light_mode_outlined
                          : Icons.dark_mode_outlined,
                      color: palette.text,
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                    customBorder: const CircleBorder(),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CircleAvatar(
                          radius: 21,
                          backgroundColor: palette.alt,
                          foregroundColor: palette.onAlt,
                          child: Text(
                            initials,
                            style: textTheme.titleSmall?.copyWith(
                              color: palette.onAlt,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 11,
                            height: 11,
                            decoration: BoxDecoration(
                              color: palette.hi,
                              shape: BoxShape.circle,
                              border: Border.all(color: palette.bg, width: 2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                Expanded(
                  child: Material(
                    color: palette.soft,
                    shape: const StadiumBorder(),
                    child: InkWell(
                      onTap: onOpenSearch,
                      customBorder: const StadiumBorder(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 13,
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search_rounded, color: palette.muted),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                AppStrings.searchBarHint,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: palette.muted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: () => _openFilterSheet(context),
                  tooltip: AppStrings.filterButton,
                  style: IconButton.styleFrom(
                    backgroundColor: palette.soft,
                    minimumSize: const Size(48, 48),
                  ),
                  icon: Icon(Icons.tune_rounded, color: palette.text),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: AppStrings.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = AppStrings.categories[index];
                return CategoryChip(
                  label: cat,
                  selected: homeCategory == cat,
                  onTap: () =>
                      context.read<CulinaryProvider>().setHomeCategory(cat),
                );
              },
            ),
          ),
        ),
        if (featured.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppStrings.featuredTitle, style: textTheme.titleLarge),
                  TextButton(
                    onPressed: () {
                      context.read<CulinaryProvider>().resetSearchAndFilters();
                      onOpenSearch();
                    },
                    child: const Text(AppStrings.seeAll),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 208,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: featured.length,
                separatorBuilder: (_, _) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final dish = featured[index];
                  return SizedBox(
                    key: ValueKey(dish.id),
                    width: MediaQuery.sizeOf(context).width * 0.80 > 340
                        ? 340
                        : MediaQuery.sizeOf(context).width * 0.80,
                    child: HeroFeaturedCard(
                      culinary: dish,
                      onTap: () => _openDetail(context, dish),
                      onToggleFavorite: () => _toggleFav(context, dish),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
          sliver: SliverToBoxAdapter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppStrings.exploreTitle, style: textTheme.titleLarge),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: palette.soft,
                    borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  ),
                  child: Text(
                    AppStrings.dishCount(items.length),
                    style: textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: palette.hi,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (items.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyState(
              icon: Icons.restaurant_menu_rounded,
              title: AppStrings.homeEmptyTitle,
              message: AppStrings.homeEmptyMessage,
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                final int crossAxisCount = constraints.crossAxisExtent >= 620
                    ? 3
                    : 2;
                return SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.78,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final dish = items[index];
                    return CulinaryCard(
                      key: ValueKey(dish.id),
                      culinary: dish,
                      onTap: () => _openDetail(context, dish),
                      onToggleFavorite: () => _toggleFav(context, dish),
                    );
                  }, childCount: items.length),
                );
              },
            ),
          ),
      ],
    );
  }
}
```

### `lib/screens/search/filter_sheet.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/culinary_provider.dart';
import '../../widgets/category_chip.dart';

/// Modal bottom sheet allowing combined Category and Island/Region filtering.
class FilterSheet extends StatefulWidget {
  const FilterSheet({super.key});

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late String _category;
  late String _island;

  @override
  void initState() {
    super.initState();
    final provider = context.read<CulinaryProvider>();
    _category = provider.selectedCategory;
    _island = provider.selectedIsland;
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final provider = context.watch<CulinaryProvider>();
    final int matchCount = provider.countMatchesForFilter(
      category: _category,
      island: _island,
    );

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: palette.line,
                    borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.filterSheetTitle,
                    style: textTheme.titleLarge,
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                AppStrings.categoryHeading,
                style: textTheme.labelMedium?.copyWith(
                  color: palette.muted,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AppStrings.categories.map((cat) {
                  return CategoryChip(
                    label: cat,
                    selected: _category == cat,
                    onTap: () => setState(() => _category = cat),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              Text(
                AppStrings.regionHeading,
                style: textTheme.labelMedium?.copyWith(
                  color: palette.muted,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AppStrings.islands.map((island) {
                  return CategoryChip(
                    label: island,
                    selected: _island == island,
                    onTap: () => setState(() => _island = island),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: palette.soft,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.restaurant_menu_rounded,
                      size: 18,
                      color: palette.hi,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        AppStrings.filterMatchCount(matchCount),
                        style: textTheme.bodySmall?.copyWith(
                          color: palette.text,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _category = AppStrings.all;
                          _island = AppStrings.all;
                        });
                      },
                      child: const Text(AppStrings.resetFilter),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: () {
                        provider.applyFilters(
                          category: _category,
                          island: _island,
                        );
                        Navigator.of(context).pop(true);
                      },
                      child: const Text(AppStrings.applyFilter),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### `lib/screens/search/search_screen.dart`
```dart
import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../models/culinary.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/culinary_list_tile.dart';
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';
import 'filter_sheet.dart';

/// Search screen ("Cari Kuliner") with 250 ms debounced keyword search & filters.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: context.read<CulinaryProvider>().searchQuery,
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      context.read<CulinaryProvider>().setSearchQuery(value);
    });
    setState(() {});
  }

  void _setQueryImmediate(String value) {
    _debounce?.cancel();
    _controller.text = value;
    _controller.selection = TextSelection.collapsed(offset: value.length);
    context.read<CulinaryProvider>().setSearchQuery(value);
  }

  String _sortLabel(CulinarySort sort) {
    switch (sort) {
      case CulinarySort.relevance:
        return AppStrings.sortRelevance;
      case CulinarySort.rating:
        return AppStrings.sortRating;
      case CulinarySort.name:
        return AppStrings.sortName;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    final results = context.select<CulinaryProvider, List<Culinary>>(
      (c) => c.searchResults,
    );
    final query = context.select<CulinaryProvider, String>(
      (c) => c.searchQuery,
    );
    final selectedCategory = context.select<CulinaryProvider, String>(
      (c) => c.selectedCategory,
    );
    final selectedIsland = context.select<CulinaryProvider, String>(
      (c) => c.selectedIsland,
    );
    final hasActiveFilters = context.select<CulinaryProvider, bool>(
      (c) => c.hasActiveFilters,
    );
    final sortBy = context.select<CulinaryProvider, CulinarySort>(
      (c) => c.sortBy,
    );

    final String countText = query.trim().isNotEmpty
        ? AppStrings.searchResultFor(results.length, query.trim())
        : AppStrings.searchResultAll(results.length);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppStrings.searchTitle, style: textTheme.headlineSmall),
                OutlinedButton.icon(
                  onPressed: () {
                    showModalBottomSheet<bool>(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => const FilterSheet(),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 38),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  icon: Icon(
                    Icons.tune_rounded,
                    size: 18,
                    color: hasActiveFilters ? palette.alt : palette.text,
                  ),
                  label: Text(
                    AppStrings.filterButton,
                    style: textTheme.labelLarge?.copyWith(
                      color: hasActiveFilters ? palette.alt : palette.text,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _controller,
              onChanged: _onSearchChanged,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: AppStrings.searchInputHint,
                prefixIcon: const Icon(Icons.search_rounded),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusPill),
                  borderSide: BorderSide(color: palette.hi, width: 1.5),
                ),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        onPressed: () => _setQueryImmediate(''),
                        icon: const Icon(Icons.close_rounded),
                      )
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: AppStrings.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = AppStrings.categories[index];
                return CategoryChip(
                  label: cat,
                  selected: selectedCategory == cat,
                  onTap: () =>
                      context.read<CulinaryProvider>().setSelectedCategory(cat),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: AppStrings.islands.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final island = AppStrings.islands[index];
                return CategoryChip(
                  label: island,
                  selected: selectedIsland == island,
                  onTap: () => context
                      .read<CulinaryProvider>()
                      .setSelectedIsland(island),
                );
              },
            ),
          ),
          if (query.trim().isEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
              child: Text(
                AppStrings.popularSearchesTitle,
                style: textTheme.labelLarge?.copyWith(color: palette.muted),
              ),
            ),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: AppStrings.popularSearches.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final term = AppStrings.popularSearches[index];
                  return ActionChip(
                    label: Text(term),
                    backgroundColor: palette.soft,
                    side: BorderSide.none,
                    shape: const StadiumBorder(),
                    onPressed: () => _setQueryImmediate(term),
                  );
                },
              ),
            ),
          ],
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 12, 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    countText,
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                PopupMenuButton<CulinarySort>(
                  initialValue: sortBy,
                  onSelected: context.read<CulinaryProvider>().setSortBy,
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: CulinarySort.relevance,
                      child: Text(AppStrings.sortRelevance),
                    ),
                    PopupMenuItem(
                      value: CulinarySort.rating,
                      child: Text(AppStrings.sortRating),
                    ),
                    PopupMenuItem(
                      value: CulinarySort.name,
                      child: Text(AppStrings.sortName),
                    ),
                  ],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.sort_rounded, size: 18, color: palette.hi),
                        const SizedBox(width: 4),
                        Text(
                          _sortLabel(sortBy),
                          style: textTheme.labelLarge?.copyWith(
                            color: palette.hi,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? EmptyState(
                    icon: Icons.search_off_rounded,
                    title: AppStrings.searchEmptyTitle,
                    message: AppStrings.searchEmptyMessage,
                    actionLabel: AppStrings.resetFilter,
                    onAction: () {
                      _setQueryImmediate('');
                      context.read<CulinaryProvider>().resetSearchAndFilters();
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final dish = results[index];
                      return CulinaryListTile(
                        key: ValueKey(dish.id),
                        culinary: dish,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DetailScreen(culinaryId: dish.id),
                            ),
                          );
                        },
                        onToggleFavorite: () async {
                          final added = await context
                              .read<FavoritesProvider>()
                              .toggleFavorite(dish.id);
                          if (!context.mounted) return;
                          showAppToast(
                            context,
                            added
                                ? AppStrings.favoriteAddedToast
                                : AppStrings.favoriteRemovedToast,
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
```

### `lib/screens/detail/widgets/detail_info_card.dart`
```dart
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

/// Compact metadata info card displayed on DetailScreen.
class DetailInfoCard extends StatelessWidget {
  const DetailInfoCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AppTheme.cardContainer(
      context: context,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: palette.alt),
            const SizedBox(height: 8),
            Text(label, style: textTheme.bodySmall),
            const SizedBox(height: 2),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleSmall,
            ),
          ],
        ),
      ),
    );
  }
}
```

### `lib/screens/detail/detail_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../models/culinary.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/notes_provider.dart';
import '../../widgets/culinary_image.dart';
import '../../widgets/empty_state.dart';
import 'widgets/detail_info_card.dart';

/// Culinary detail screen showing description, ingredients, origin map link, and quick notes.
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.culinaryId});

  final String culinaryId;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _openExternalMap(Culinary dish) async {
    final query = Uri.encodeComponent(
      '${dish.region}, ${dish.province}, Indonesia',
    );
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$query',
    );
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        showAppToast(context, AppStrings.mapUnavailable);
      }
    } catch (_) {
      if (mounted) {
        showAppToast(context, AppStrings.mapUnavailable);
      }
    }
  }

  Future<void> _shareDish(Culinary dish) async {
    await Share.share(
      AppStrings.shareMessage(dish.name, dish.region, dish.province),
    );
  }

  Future<void> _submitQuickNote(String culinaryId) async {
    final text = _noteController.text.trim();
    if (text.isEmpty) return;
    await context.read<NotesProvider>().addNote(
      culinaryId: culinaryId,
      text: text,
    );
    if (!mounted) return;
    _noteController.clear();
    FocusScope.of(context).unfocus();
    showAppToast(context, AppStrings.noteAddedToast);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final dish = context.select<CulinaryProvider, Culinary?>(
      (c) => c.findById(widget.culinaryId),
    );

    if (dish == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.restaurant_menu_rounded,
          title: AppStrings.searchEmptyTitle,
          message: AppStrings.catalogLoadError,
        ),
      );
    }

    final dishNotes = context.select<NotesProvider, List<dynamic>>(
      (n) => n.notesFor(dish.id),
    );
    final formattedReviews = NumberFormat.decimalPattern('id_ID')
        .format(dish.reviewCount);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: IconButton(
                style: IconButton.styleFrom(backgroundColor: palette.soft),
                icon: Icon(Icons.arrow_back_rounded, color: palette.text),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: IconButton(
                  style: IconButton.styleFrom(backgroundColor: palette.soft),
                  icon: Icon(Icons.share_outlined, color: palette.text),
                  onPressed: () => _shareDish(dish),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 12, 8),
                child: Selector<FavoritesProvider, bool>(
                  selector: (_, fav) => fav.isFavorite(dish.id),
                  builder: (context, isFav, _) {
                    return IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: isFav ? palette.pill : palette.soft,
                      ),
                      icon: Icon(
                        isFav
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: isFav ? palette.hi : palette.muted,
                      ),
                      onPressed: () async {
                        final added = await context
                            .read<FavoritesProvider>()
                            .toggleFavorite(dish.id);
                        if (!context.mounted) return;
                        showAppToast(
                          context,
                          added
                              ? AppStrings.favoriteAddedToast
                              : AppStrings.favoriteRemovedToast,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: CulinaryImage(
                imagePath: dish.image,
                cacheWidth: 960,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: palette.alt,
                        borderRadius: BorderRadius.circular(
                          AppTheme.radiusPill,
                        ),
                      ),
                      child: Text(
                        dish.category,
                        style: textTheme.labelMedium?.copyWith(
                          color: palette.onAlt,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.star_rounded, size: 20, color: palette.star),
                    const SizedBox(width: 4),
                    Text(
                      dish.rating.toStringAsFixed(1),
                      style: textTheme.titleSmall,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '($formattedReviews ${AppStrings.reviewCountText(dish.reviewCount).split(' ').last})',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(dish.name, style: textTheme.headlineMedium),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: palette.muted,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        '${dish.region}, ${dish.province} · ${dish.island}',
                        style: textTheme.bodyMedium?.copyWith(
                          color: palette.muted,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: dish.characteristics.map((tag) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: palette.soft,
                        borderRadius: BorderRadius.circular(
                          AppTheme.radiusPill,
                        ),
                      ),
                      child: Text(
                        tag,
                        style: textTheme.labelMedium?.copyWith(
                          color: palette.text,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 22),
                Text(AppStrings.descriptionTitle, style: textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(dish.description, style: textTheme.bodyLarge),
                const SizedBox(height: 22),
                Text(
                  AppStrings.mainIngredientsTitle,
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                AppTheme.cardContainer(
                  context: context,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: dish.mainIngredients.map((ingredient) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                size: 18,
                                color: palette.alt,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  ingredient,
                                  style: textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(AppStrings.infoTitle, style: textTheme.titleLarge),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: DetailInfoCard(
                        icon: Icons.category_outlined,
                        label: AppStrings.categoryLabel,
                        value: dish.category,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DetailInfoCard(
                        icon: Icons.public_rounded,
                        label: AppStrings.islandLabel,
                        value: dish.island,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                AppTheme.cardContainer(
                  context: context,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: palette.soft,
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusMd,
                            ),
                          ),
                          child: Icon(Icons.map_outlined, color: palette.hi),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.originTitle,
                                style: textTheme.bodySmall,
                              ),
                              Text(
                                '${dish.region}, ${dish.province}',
                                style: textTheme.titleSmall,
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () => _openExternalMap(dish),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 38),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                          ),
                          child: const Text(AppStrings.openMap),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(AppStrings.quickNoteTitle, style: textTheme.titleLarge),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _noteController,
                        minLines: 1,
                        maxLines: 3,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _submitQuickNote(dish.id),
                        decoration: const InputDecoration(
                          hintText: AppStrings.quickNoteHint,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    FilledButton(
                      onPressed: () => _submitQuickNote(dish.id),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(48, 48),
                        padding: EdgeInsets.zero,
                      ),
                      child: const Icon(Icons.send_rounded),
                    ),
                  ],
                ),
                if (dishNotes.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  ...dishNotes.map((note) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: AppTheme.cardContainer(
                        context: context,
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(note.text, style: textTheme.bodyMedium),
                              const SizedBox(height: 6),
                              Text(
                                DateFormat('d MMM yyyy, HH:mm')
                                    .format(note.updatedAt),
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
```

### `lib/screens/favorites/favorites_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/culinary_list_tile.dart';
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';

/// Favorites screen ("Favorit") with category counts, sort toggle, and empty state.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key, required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  String _selectedCategory = AppStrings.all;
  bool _newestFirst = true;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final catalog = context.watch<CulinaryProvider>().allItems;
    final favorites = context.watch<FavoritesProvider>();

    final allFavDishes = favorites.resolveCulinaries(
      catalog,
      newestFirst: _newestFirst,
    );

    if (allFavDishes.isEmpty) {
      return SafeArea(
        bottom: false,
        child: EmptyState(
          icon: Icons.favorite_border_rounded,
          title: AppStrings.favoritesEmptyTitle,
          message: AppStrings.favoritesEmptyMessage,
          actionLabel: AppStrings.exploreCulinaryButton,
          onAction: widget.onExploreTap,
        ),
      );
    }

    final filtered = favorites.resolveCulinaries(
      catalog,
      category: _selectedCategory,
      newestFirst: _newestFirst,
    );

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.favoritesTitle,
                        style: textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppStrings.favoritesCount(allFavDishes.length),
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() => _newestFirst = !_newestFirst);
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 38),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  icon: Icon(
                    _newestFirst
                        ? Icons.arrow_downward_rounded
                        : Icons.arrow_upward_rounded,
                    size: 16,
                  ),
                  label: Text(_newestFirst ? AppStrings.sortNewest : 'Terlama'),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: AppStrings.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = AppStrings.categories[index];
                final count = favorites.countForCategory(catalog, cat);
                return CategoryChip(
                  label: '$cat ($count)',
                  selected: _selectedCategory == cat,
                  onTap: () => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: palette.soft,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline_rounded, size: 18, color: palette.hi),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      AppStrings.favoritesOfflineBanner,
                      style: textTheme.bodySmall?.copyWith(color: palette.text),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filtered.isEmpty
                ? const EmptyState(
                    icon: Icons.category_outlined,
                    title: AppStrings.favoritesCategoryEmptyTitle,
                    message: AppStrings.favoritesCategoryEmptyMessage,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final dish = filtered[index];
                      return CulinaryListTile(
                        key: ValueKey(dish.id),
                        culinary: dish,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DetailScreen(culinaryId: dish.id),
                            ),
                          );
                        },
                        onToggleFavorite: () async {
                          await favorites.toggleFavorite(dish.id);
                          if (!context.mounted) return;
                          showAppToast(
                            context,
                            AppStrings.favoriteRemovedToast,
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
```

### `lib/screens/notes/widgets/note_card.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/culinary.dart';
import '../../../models/note.dart';
import '../../../widgets/culinary_image.dart';

/// Card displaying a single personal note with linked dish thumbnail and edit/delete actions.
class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.note,
    required this.dish,
    required this.onOpenDish,
    required this.onEdit,
    required this.onDelete,
  });

  final Note note;
  final Culinary? dish;
  final VoidCallback? onOpenDish;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final dateText = DateFormat('d MMM yyyy, HH:mm').format(note.updatedAt);

    return AppTheme.cardContainer(
      context: context,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(note.text, style: textTheme.bodyLarge),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: onOpenDish,
                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                    child: Row(
                      children: [
                        if (dish != null)
                          CulinaryImage(
                            imagePath: dish!.image,
                            width: 36,
                            height: 36,
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusSm,
                            ),
                            iconSize: 18,
                          )
                        else
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: palette.soft,
                              borderRadius: BorderRadius.circular(
                                AppTheme.radiusSm,
                              ),
                            ),
                            child: Icon(
                              Icons.restaurant_rounded,
                              size: 18,
                              color: palette.hi,
                            ),
                          ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dish?.name ?? note.culinaryId,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleSmall,
                              ),
                              Text(dateText, style: textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onEdit,
                  icon: Icon(Icons.edit_outlined, size: 20, color: palette.hi),
                  tooltip: 'Edit',
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    size: 20,
                    color: palette.danger,
                  ),
                  tooltip: 'Hapus',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```

### `lib/screens/notes/notes_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/app_toast.dart';
import '../../models/culinary.dart';
import '../../models/note.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/notes_provider.dart';
import '../../widgets/empty_state.dart';
import '../detail/detail_screen.dart';
import 'widgets/note_card.dart';

/// Notes screen ("Catatan") with full CRUD and dish linking.
class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final _inputController = TextEditingController();
  String? _selectedDishId;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  Future<void> _addNote(List<Culinary> catalog) async {
    final text = _inputController.text.trim();
    if (text.isEmpty || catalog.isEmpty) return;

    final dishId = _selectedDishId ?? catalog.first.id;
    await context.read<NotesProvider>().addNote(culinaryId: dishId, text: text);
    if (!mounted) return;
    _inputController.clear();
    FocusScope.of(context).unfocus();
    showAppToast(context, AppStrings.noteAddedToast);
  }

  Future<void> _editNoteDialog(Note note) async {
    final editController = TextEditingController(text: note.text);
    final updatedText = await showDialog<String>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text(AppStrings.editNoteTitle),
          content: TextField(
            controller: editController,
            maxLines: 4,
            minLines: 2,
            autofocus: true,
            decoration: const InputDecoration(hintText: AppStrings.newNoteHint),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.of(ctx).pop(editController.text.trim()),
              child: const Text(AppStrings.save),
            ),
          ],
        );
      },
    );
    editController.dispose();
    if (updatedText == null || updatedText.isEmpty || !mounted) return;

    await context.read<NotesProvider>().updateNote(
      id: note.id,
      text: updatedText,
    );
    if (!mounted) return;
    showAppToast(context, AppStrings.noteUpdatedToast);
  }

  Future<void> _deleteNoteDialog(Note note) async {
    final palette = AppColors.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text(AppStrings.deleteNoteTitle),
          content: const Text(AppStrings.deleteNoteConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: palette.danger,
                foregroundColor: palette.onDanger,
              ),
              child: const Text(AppStrings.delete),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;

    await context.read<NotesProvider>().deleteNote(note.id);
    if (!mounted) return;
    showAppToast(context, AppStrings.noteDeletedToast);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final catalogProvider = context.watch<CulinaryProvider>();
    final catalog = catalogProvider.allItems;
    final notesProvider = context.watch<NotesProvider>();
    final notes = notesProvider.notes;

    final String? effectiveDishId = catalog.isEmpty
        ? null
        : (catalog.any((c) => c.id == _selectedDishId)
              ? _selectedDishId
              : catalog.first.id);

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.notesTitle, style: textTheme.headlineSmall),
                const SizedBox(height: 2),
                Text(
                  AppStrings.notesCount(notes.length),
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Expanded(
            child: notes.isEmpty
                ? const EmptyState(
                    icon: Icons.edit_note_rounded,
                    title: AppStrings.notesEmptyTitle,
                    message: AppStrings.notesEmptyMessage,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                    itemCount: notes.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final note = notes[index];
                      final dish = catalogProvider.findById(note.culinaryId);
                      return NoteCard(
                        key: ValueKey(note.id),
                        note: note,
                        dish: dish,
                        onOpenDish: dish == null
                            ? null
                            : () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        DetailScreen(culinaryId: dish.id),
                                  ),
                                );
                              },
                        onEdit: () => _editNoteDialog(note),
                        onDelete: () => _deleteNoteDialog(note),
                      );
                    },
                  ),
          ),
          if (catalog.isNotEmpty)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: BoxDecoration(
                color: palette.surface,
                border: Border(top: BorderSide(color: palette.line)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        '${AppStrings.selectDishLabel}:',
                        style: textTheme.labelMedium?.copyWith(
                          color: palette.muted,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: effectiveDishId,
                            isDense: true,
                            isExpanded: true,
                            dropdownColor: palette.surface,
                            style: textTheme.labelLarge,
                            items: catalog.map((dish) {
                              return DropdownMenuItem<String>(
                                value: dish.id,
                                child: Text(
                                  '${dish.name} (${dish.region})',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() => _selectedDishId = value);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputController,
                          minLines: 1,
                          maxLines: 3,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _addNote(catalog),
                          decoration: const InputDecoration(
                            hintText: AppStrings.newNoteHint,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      FilledButton(
                        onPressed: () => _addNote(catalog),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(48, 48),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Icon(Icons.send_rounded),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
```

### `lib/screens/profile/profile_screen.dart`
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_toast.dart';
import '../../providers/auth_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/notes_provider.dart';

/// Profile screen ("Profil saya") for editing profile, logging out, or deleting account.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _domicileController;

  @override
  void initState() {
    super.initState();
    final profile = context.read<AuthProvider>().profile;
    _nameController = TextEditingController(text: profile?.fullName ?? '');
    _emailController = TextEditingController(text: profile?.email ?? '');
    _domicileController = TextEditingController(text: profile?.domicile ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _domicileController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.errorEmailRequired;
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(v)) return AppStrings.errorEmailInvalid;
    return null;
  }

  Future<void> _saveProfile() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await context.read<AuthProvider>().updateProfile(
      fullName: _nameController.text,
      email: _emailController.text,
      domicile: _domicileController.text,
    );
    if (!mounted) return;
    FocusScope.of(context).unfocus();
    showAppToast(context, AppStrings.profileSavedToast);
  }

  Future<void> _logout() async {
    await context.read<AuthProvider>().logout();
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  Future<void> _confirmDeleteAccount() async {
    final palette = AppColors.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text(AppStrings.deleteAccountDialogTitle),
          content: const Text(AppStrings.deleteAccountDialogBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: palette.danger,
                foregroundColor: palette.onDanger,
              ),
              child: const Text(AppStrings.deleteAccountButton),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;

    context.read<FavoritesProvider>().clear();
    context.read<NotesProvider>().clear();
    await context.read<AuthProvider>().deleteAccount();
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final profile = context.watch<AuthProvider>().profile;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profileTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.cardContainer(
                  context: context,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: palette.alt,
                          foregroundColor: palette.onAlt,
                          child: Text(
                            profile?.initials ?? 'KU',
                            style: textTheme.titleLarge?.copyWith(
                              color: palette.onAlt,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Halo, ${profile?.firstName ?? 'Teman'}!',
                                style: textTheme.titleLarge,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                profile?.email ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(AppStrings.fullNameLabel, style: textTheme.titleSmall),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return AppStrings.errorNameRequired;
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    hintText: AppStrings.fullNameHint,
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                Text(AppStrings.emailLabel, style: textTheme.titleSmall),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: _validateEmail,
                  decoration: const InputDecoration(
                    hintText: AppStrings.emailHint,
                    prefixIcon: Icon(Icons.mail_outline_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                Text(AppStrings.domicileLabel, style: textTheme.titleSmall),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _domicileController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    hintText: AppStrings.domicileHint,
                    prefixIcon: Icon(Icons.location_city_outlined),
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _saveProfile,
                  child: const Text(AppStrings.saveChanges),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _logout,
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text(AppStrings.logoutButton),
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: palette.surface,
                    borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                    border: Border.all(color: palette.danger, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            color: palette.danger,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            AppStrings.dangerZoneTitle,
                            style: textTheme.titleMedium?.copyWith(
                              color: palette.danger,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppStrings.deleteAccountWarning,
                        style: textTheme.bodySmall,
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton(
                        onPressed: _confirmDeleteAccount,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: palette.danger,
                          side: BorderSide(color: palette.danger, width: 1.5),
                        ),
                        child: const Text(AppStrings.deleteAccountButton),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

---

## 5. Format `assets/data/culinaries.json` (JANGAN di-commit bagian panduan ini)

File berisi **array** objek. Field `image` adalah path asset lengkap (dipakai langsung oleh `Image.asset`).

```json
[
  {
    "id": "rendang",
    "name": "Rendang",
    "image": "assets/images/rendang.webp",
    "region": "Padang",
    "province": "Sumatera Barat",
    "island": "Sumatera",
    "category": "Makanan Berat",
    "description": "Masakan Minangkabau dari daging sapi yang dimasak perlahan dalam santan dan rempah.",
    "mainIngredients": ["Daging sapi", "Santan kelapa", "Cabai merah", "Lengkuas, serai, daun kunyit"],
    "characteristics": ["Gurih", "Pedas", "Kaya Rempah"],
    "rating": 4.9,
    "reviewCount": 2310,
    "isFeatured": true
  }
]
```

Aturan nilai:
- `category` harus salah satu: `Makanan Berat`, `Camilan`, `Minuman`, `Dessert`.
- `island` harus salah satu: `Sumatera`, `Jawa`, `Kalimantan`, `Sulawesi`, `Bali & Nusa Tenggara`, `Maluku & Papua`.
- `isFeatured: true` akan muncul di carousel **Kuliner Pilihan**.
- Kalau mau `test/widget_test.dart` lolos, katalog harus berisi 20 item termasuk `rendang` dan `es_pisang_ijo` (Minuman, Sulawesi).

---

## 6. Catatan penting untuk project baru

- Semua `import` memakai path relatif, jadi struktur folder di §2 harus dipertahankan persis.
- Sintaks `(_, _)` di `separatorBuilder` butuh Dart 3.7+. SDK ^3.13.1 sudah mendukung.
- **Jangan mencampur** `package:flutter/material.dart` dan `package:material_ui/material_ui.dart` di satu project. Kelas dengan nama sama (`ThemeData`, `TextTheme`, `ColorScheme`) dari dua pustaka itu dianggap tipe berbeda dan menyebabkan error saat dikompilasi.
- File yang hanya butuh `package:flutter/foundation.dart`, `package:flutter/services.dart`, atau `dart:ui` tidak berubah.
- File **tidak** disertakan di dokumen ini karena bukan bagian `lib/`: `assets/`, `pubspec.yaml`, `test/`, serta folder platform (`android/`, `ios/`, `web/`, `windows/`) yang dibuat otomatis oleh `flutter create`.
- Sebelum rilis, ganti `applicationId` / bundle ID `com.example.kulineria`.
- Password saat ini disimpan sebagai teks biasa di `SharedPreferences`. Aman untuk tugas kuliah, **tidak untuk produksi**.

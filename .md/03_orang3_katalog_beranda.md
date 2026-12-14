# Guide Orang 3: Katalog & Beranda (branch `feat/katalog-beranda`)

Kode lengkap tiap file: lihat `kulineria_lib.md` (md).

**Mulai kerja setelah M1.** Provider katalog milikmu menjadi dasar bagi Orang 4 dan 5, jadi **commit 1–2 secepatnya**.

---

## Commit 1: `feat(data): model Culinary, repository, dan katalog awal`

**Butuh:** M1.
**File (salin dari md):** `lib/models/culinary.dart`, `lib/data/culinary_repository.dart`

**Aset:**
- `assets/data/culinaries.json`: 4 item Sumatera (wajib ada `rendang`; contoh lain: `pempek`, `soto_padang`, `es_kacang_merah`). Template item ada di `00_urutan_merge.md`.
- `assets/images/rendang.webp` dll. (kalau belum ada foto, taruh `assets/images/.gitkeep`; aplikasi tetap jalan karena ada `errorBuilder`).

`pubspec.yaml`, tambahkan di bagian `assets:`:
```yaml
  assets:
    - assets/data/culinaries.json
    - assets/images/
    - assets/google_fonts/
```

Tes kecil `test/culinary_repository_test.dart`:
```dart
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
```
**Cek:** `flutter test` hijau, dan `flutter run` tetap jalan seperti sebelumnya.

---

## Commit 2: `feat(provider): CulinaryProvider dan daftar sementara di Beranda`

**Butuh:** commit 1.
**File (salin dari md):** `lib/providers/culinary_provider.dart` (**seluruh file**, termasuk logika cari & filter; Orang 4 hanya memakai UI-nya)

`lib/app.dart`: tambah import & provider
```dart
import 'data/culinary_repository.dart';
import 'providers/culinary_provider.dart';
...
// di constructor:
const KulineriaApp({super.key, this.storageService, this.repository});
final CulinaryRepository? repository;
...
// di build():
final repo = repository ?? CulinaryRepository();
...
ChangeNotifierProvider(
  lazy: false,
  create: (_) => CulinaryProvider(repo)..loadCatalog(),
),
```

Timpa `lib/screens/home/home_screen.dart` (**sementara**):
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../providers/culinary_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenSearch});

  final VoidCallback onOpenSearch;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CulinaryProvider>();
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            AppStrings.exploreTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          Text(AppStrings.dishCount(provider.allItems.length)),
          for (final dish in provider.allItems)
            ListTile(title: Text(dish.name), subtitle: Text(dish.fullOrigin)),
        ],
      ),
    );
  }
}
```
**Cek:** daftar nama kuliner + "4 kuliner" tampil.

> ✅ Beri tahu Orang 4 dan 5: **model & provider katalog sudah di main.**

---

## Commit 3: `feat(ui): CulinaryImage, CulinaryCard, dan grid sementara`

**Butuh:** O4-1 (`FavoritesProvider` ada, karena kartu memakainya).
**File (salin dari md):** `lib/widgets/culinary_image.dart`, `lib/widgets/culinary_card.dart`

Ganti isi `build` di `home_screen.dart` sementara:
```dart
import '../../core/utils/app_toast.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/culinary_card.dart';
...
@override
Widget build(BuildContext context) {
  final provider = context.watch<CulinaryProvider>();
  if (provider.isLoading) {
    return const Center(child: CircularProgressIndicator());
  }
  final items = provider.homeItems;
  return SafeArea(
    child: GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.78,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final dish = items[i];
        return CulinaryCard(
          key: ValueKey(dish.id),
          culinary: dish,
          onTap: () => showAppToast(context, dish.name),
          onToggleFavorite: () =>
              context.read<FavoritesProvider>().toggleFavorite(dish.id),
        );
      },
    ),
  );
}
```
Hapus import yang kini tidak terpakai di file itu (`import '../../core/constants/strings.dart';`), supaya `flutter analyze` bersih.

**Cek:** grid kartu 2 kolom dengan foto, badge kategori, rating. Tap hati → berubah warna. Tap kartu → toast nama.

> Orang 5 mengganti `onTap` jadi buka Detail di commit O5-3. Orang 2 menambah tombol Profil sementara di O2-4.

---

## Commit 4: `feat(home): header, kartu pilihan, dan Beranda lengkap`

**Butuh:** M7 → O2-1, O2-4 (ProfileScreen), O4-1, O4-2 (FilterSheet), O5-3 (DetailScreen) sudah di `main`.
**File (salin dari md):** `lib/screens/home/widgets/home_header.dart`, `lib/screens/home/widgets/hero_featured_card.dart`, `lib/screens/home/home_screen.dart` (**timpa versi sementara**; tombol sementara dari Orang 2 ikut hilang)

Tidak ada edit kode lain, karena semua import sudah ada di `main`.

**Cek (semua harus jalan):**
- Sapaan sesuai jam + nama depan.
- Tombol tema (bulan/matahari), avatar → Profil.
- Search pill → pindah ke tab Cari. Ikon filter → bottom sheet → "Terapkan" pindah ke Cari.
- Chip kategori memfilter grid dan angka "N kuliner".
- Kartu pilihan (carousel) tampil untuk item `isFeatured: true`.
- Tap kartu → halaman Detail.
- Tampilan terang dan gelap.

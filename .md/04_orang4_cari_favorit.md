# Guide Orang 4: Cari, Filter & Favorit (branch `feat/cari-favorit`)

Kode lengkap tiap file: lihat `kulineria_lib.md` (md).

Logika cari/filter sudah ada di `culinary_provider.dart` (milik Orang 3). Kamu membuat **UI-nya** dan **fitur favorit**.
Kamu mulai setelah **O3-1** (model Culinary) ada di `main`.

---

## Commit 1: `feat(favorites): FavoritesProvider`

**Butuh:** O3-1 (karena `favorites_provider` meng-import `models/culinary.dart`).
**File (salin dari md):** `lib/providers/favorites_provider.dart`

`lib/app.dart`: tambah import dan ganti komentar "Orang 4":
```dart
import 'providers/favorites_provider.dart';
...
ChangeNotifierProvider(
  lazy: false,
  create: (_) => FavoritesProvider(storage)..init(),
),
```

Timpa `lib/screens/favorites/favorites_screen.dart` (**sementara**):
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../providers/favorites_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<FavoritesProvider>();
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppStrings.favoritesCount(favs.count)),
            FilledButton(
              onPressed: () => favs.toggleFavorite('rendang'),
              child: const Text('Uji: toggle rendang'),
            ),
          ],
        ),
      ),
    );
  }
}
```
**Cek:** tab Favorit → tekan tombol → angka "1 kuliner tersimpan" ↔ "0 kuliner tersimpan". Tutup & buka aplikasi → angka tetap (tersimpan lokal).

> ✅ Beri tahu Orang 3: **FavoritesProvider sudah di main** (mereka butuh untuk kartu).

---

## Commit 2: `feat(filter): bottom sheet filter lanjutan`

**Butuh:** O3-2 (`CulinaryProvider`) dan O1-5 (`CategoryChip`).
**File (salin dari md):** `lib/screens/search/filter_sheet.dart`

Timpa `lib/screens/search/search_screen.dart` (**sementara**):
```dart
import 'package:material_ui/material_ui.dart';

import '../../core/constants/strings.dart';
import 'filter_sheet.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: FilledButton(
          onPressed: () => showModalBottomSheet<bool>(
            context: context,
            isScrollControlled: true,
            builder: (_) => const FilterSheet(),
          ),
          child: const Text(AppStrings.filterButton),
        ),
      ),
    );
  }
}
```
**Cek:** tombol "Filter" → sheet muncul. Pilih kategori + wilayah → teks "N kuliner cocok dengan filter ini" berubah langsung. "Atur ulang" mengembalikan "Semua". "Terapkan" menutup sheet.

---

## Commit 3: `feat(ui): CulinaryListTile dan daftar hasil sederhana`

**Butuh:** O3-3 (`CulinaryImage`), O5-3 (`DetailScreen`), commit 1.
**File (salin dari md):** `lib/widgets/culinary_list_tile.dart`

Ganti isi `search_screen.dart` sementara:
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../models/culinary.dart';
import '../../providers/culinary_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/culinary_list_tile.dart';
import '../detail/detail_screen.dart';
import 'filter_sheet.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final results = context.select<CulinaryProvider, List<Culinary>>(
      (c) => c.searchResults,
    );
    return SafeArea(
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => showModalBottomSheet<bool>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const FilterSheet(),
              ),
              child: const Text(AppStrings.filterButton),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: results.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final dish = results[i];
                return CulinaryListTile(
                  key: ValueKey(dish.id),
                  culinary: dish,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => DetailScreen(culinaryId: dish.id),
                    ),
                  ),
                  onToggleFavorite: () => context
                      .read<FavoritesProvider>()
                      .toggleFavorite(dish.id),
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
**Cek:** daftar baris (foto kecil, nama, daerah, rating, hati). Filter "Terapkan" → daftar menyempit. Tap baris → Detail.

---

## Commit 4: `feat(search): layar cari lengkap`

**Butuh:** M8 → O4-3, O5-3, O3-4 sudah di `main`.
**File (salin dari md):** `lib/screens/search/search_screen.dart` (**timpa versi sementara**)

**Cek:**
- Ketik di kolom cari → hasil berubah setelah jeda ±250 ms; tombol ✕ menghapus teks.
- Chip Kategori + Wilayah memfilter bersamaan dengan teks.
- Menu urut: Relevansi / Rating tertinggi / Nama A-Z.
- "Pencarian Populer" mengisi kolom cari.
- Hasil kosong → empty state + tombol "Atur ulang".
- Pindah tab lalu kembali → teks dan filter masih ada.
- Dari Beranda, search pill dan ikon filter membuka tab Cari.

---

## Commit 5: `feat(favorites): layar favorit lengkap`

**Butuh:** commit 4, O5-3.
**File (salin dari md):** `lib/screens/favorites/favorites_screen.dart` (**timpa versi sementara**)

**Cek:**
- Kosong → empty state + tombol "Jelajahi Kuliner" pindah ke tab Cari.
- Setelah menambah favorit di Beranda/Cari/Detail → muncul di sini.
- Tombol urut Terbaru ↔ Terlama.
- Chip kategori menampilkan jumlah, mis. "Camilan (1)".
- Banner "tersimpan lokal" tampil.
- Hapus favorit → baris hilang + toast.

---

## Commit 6: `data: tambah 4 kuliner Sulawesi` (tahap M9)

**Butuh:** O3-1.
Tambah 4 item `Sulawesi` di `assets/data/culinaries.json`, **wajib** termasuk `es_pisang_ijo` (kategori `Minuman`, island `Sulawesi`), + 4 foto.
**Cek:** filter Minuman + Sulawesi → hanya `es_pisang_ijo` (jika tidak ada minuman Sulawesi lain).

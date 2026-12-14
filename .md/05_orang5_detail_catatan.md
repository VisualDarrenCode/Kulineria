# Guide Orang 5: Detail & Catatan (branch `feat/detail-catatan`)

Kode lengkap tiap file: lihat `kulineria_lib.md` (md).

Kamu mulai setelah **M1**. Commit 1–2 tidak bergantung pada orang lain.

---

## Commit 1: `feat(notes): NotesProvider`

**Butuh:** M1.
**File (salin dari md):** `lib/providers/notes_provider.dart`

`lib/app.dart`: tambah import dan ganti komentar "Orang 5":
```dart
import 'providers/notes_provider.dart';
...
ChangeNotifierProvider(
  lazy: false,
  create: (_) => NotesProvider(storage)..init(),
),
```

Timpa `lib/screens/notes/notes_screen.dart` (**sementara**):
```dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/strings.dart';
import '../../providers/notes_provider.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NotesProvider>();
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppStrings.notesCount(notes.count)),
            FilledButton(
              onPressed: () =>
                  notes.addNote(culinaryId: 'rendang', text: 'Catatan uji'),
              child: const Text('Uji: tambah catatan'),
            ),
          ],
        ),
      ),
    );
  }
}
```
**Cek:** tombol → angka "N catatan pribadi" bertambah. Tutup & buka aplikasi → angka tetap.

---

## Commit 2: `chore(android): izinkan url_launcher membuka link https`

**Butuh:** M1.
**File:** `android/app/src/main/AndroidManifest.xml`

Di dalam `<queries>` (sudah ada elemen `<intent>` bawaan), tambahkan:
```xml
<intent>
    <action android:name="android.intent.action.VIEW"/>
    <data android:scheme="https"/>
</intent>
```
**Cek:** `flutter run` di Android tetap jalan. (Efeknya baru terlihat di commit 3 saat "Buka Peta".)

---

## Commit 3: `feat(detail): kartu info dan halaman detail kuliner`

**Butuh:** M5 → O3-3 (`CulinaryImage`, grid), O4-1 (`FavoritesProvider`), O5-1.
**File (salin dari md):** `lib/screens/detail/widgets/detail_info_card.dart`, `lib/screens/detail/detail_screen.dart`

Ubah **sementara** `onTap` di grid `home_screen.dart` (versi grid dari Orang 3):
```dart
import '../detail/detail_screen.dart';
...
onTap: () => Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (_) => DetailScreen(culinaryId: dish.id),
  ),
),
```
(Orang 3 menimpa file ini di O3-4, dan navigasi ke Detail sudah ada di versi akhirnya.)

**Cek:**
- Tap kartu → halaman Detail: foto besar, kategori, rating, nama, tag, deskripsi, bahan utama, info kartu.
- Hati di atas → favorit tersimpan, toast tampil.
- Bagikan → sheet share terbuka.
- **Buka Peta** → Google Maps terbuka (di Android dan web).
- Isi catatan cepat → kirim → catatan muncul di bawahnya.
- Kembali → posisi grid tetap.

---

## Commit 4: `feat(notes): kartu catatan dan layar catatan lengkap`

**Butuh:** M8 → commit 3 (Detail), O3-4.
**File (salin dari md):** `lib/screens/notes/widgets/note_card.dart`, `lib/screens/notes/notes_screen.dart` (**timpa versi sementara**)

**Cek:**
- Kosong → empty state.
- Dropdown "Pilih kuliner" + kolom teks → kirim → kartu catatan muncul dengan foto kecil dan tanggal.
- Edit (pensil) → dialog → "Simpan" → toast.
- Hapus (tempat sampah) → dialog konfirmasi → toast.
- Tap nama kuliner di kartu → halaman Detail.
- Catatan yang dibuat dari Detail ikut muncul di sini.
- Tutup & buka aplikasi → catatan tetap.

---

## Commit 5: `data: tambah 4 kuliner Maluku, Papua, dan Jawa` (tahap M9)

**Butuh:** O3-1.
Tambah 4 item di `assets/data/culinaries.json`: 2 dengan island `Maluku & Papua` (contoh: `papeda`, `ikan_kuah_kuning`) dan 2 lain (mis. Jawa), campur kategori, + 4 foto WebP.
**Cek:** filter "Maluku & Papua" menampilkan item barumu. Setelah semua orang selesai, `flutter test` (dari Orang 1) harus melihat total **20** item.

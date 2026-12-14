# 00. Urutan Merge & Aturan Tim (BACA DULU, semua anggota)

Tujuan: **setiap commit di `main` harus bisa `flutter run` dan tampil**, tanpa error import.
Kode lengkap tiap file ada di `kulineria_lib.md` (disebut "md" di guide ini).

## Prasyarat versi (semua anggota, sebelum mulai)

- **Flutter 3.47 atau lebih baru:** `flutter upgrade`, lalu `flutter --version`. Seluruh anggota harus di versi yang sama.
- Project memakai **`google_fonts ^9.0.0`** dan **`material_ui`**. Semua file mengimpor `package:material_ui/material_ui.dart`.
- **Jangan pernah** mengimpor `package:flutter/material.dart`. Cek sebelum push:
```bash
grep -rn "flutter/material.dart" lib test     # hasilnya harus kosong
```
PowerShell: `Get-ChildItem lib,test -Recurse -Filter *.dart | Select-String "flutter/material.dart"`
- Setelah upgrade Flutter atau paket besar, jalankan `flutter clean` + `flutter pub get`, lalu **stop dan run ulang** (jangan hot reload).
- Error aneh dari folder `flutter/lib/src/...` (mis. `ui.Hyphens`): jalankan `flutter precache --web --force`, lalu `flutter clean`, dan run ulang.

## Aturan wajib

1. **Sebelum push:** `flutter pub get` → `flutter analyze` (harus 0 error) → `flutter run` (cek manual).
2. **Satu commit = satu langkah** di guide masing-masing. Jangan digabung, jangan dilompati.
3. **Branch per orang:** `feat/fondasi`, `feat/akun`, `feat/katalog-beranda`, `feat/cari-favorit`, `feat/detail-catatan`.
4. **Sebelum merge:** `git pull --rebase origin main`, lalu jalankan lagi `flutter analyze` dan `flutter run`.
5. **Pesan commit:** `feat(area): deskripsi singkat`, `fix(area): ...`, `chore: ...`, `data: ...`.
6. **Cek tabel di bawah.** Commit baru boleh di-merge hanya kalau semua "Butuh" sudah ada di `main`.
7. Jangan mengubah file milik orang lain, kecuali yang disebut eksplisit di guide ("Kode kecil").
8. Folder `guide/` dan `kulineria_lib.md` **tidak perlu di-commit** ke repo.
9. **Import Material selalu dari `package:material_ui/material_ui.dart`.** Kalau snippet atau tutorial lain memakai `package:flutter/material.dart`, ganti dulu.

## Conflict di `app.dart` (pasti terjadi, mudah diatasi)

Orang 2, 3, 4, 5 sama-sama menambah baris di `lib/app.dart` (daftar provider, import). Saat `git pull --rebase` muncul conflict:
- **Simpan semua baris dari kedua sisi** (hapus hanya penanda `<<<<<<<`, `=======`, `>>>>>>>`).
- Pastikan tidak ada import ganda dan setiap provider hanya muncul sekali.
- Jalankan `flutter analyze` sebelum `git rebase --continue`.

## Perubahan dibanding pembagian awal

- Model `favorite`, `note`, `user_profile` dipegang **Orang 1**, karena `LocalStorageService` membutuhkannya.
- Seluruh `culinary_provider.dart` (termasuk logika cari/filter) dipegang **Orang 3**. Orang 4 hanya membuat UI-nya.
- Font **ikut di-commit** (±500 KB) supaya anggota lain tidak perlu download ulang.

## Urutan merge global (M1 → M9)

| Tahap | Commit | Butuh (sudah di main) |
|---|---|---|
| **M1** | O1-1, O1-2, O1-3, O1-4, O1-5 | none (mulai di sini, selesai dulu) |
| **M2** | O3-1, O3-2 | M1 |
| **M2** | O2-1, O2-2, O2-3 (merge berurutan, cepat) | M1 |
| **M2** | O5-1, O5-2 | M1 |
| **M3** | O4-1 | O3-1 (model Culinary) |
| **M4** | O3-3 | O4-1 |
| **M5** | O5-3 (detail) | O3-3, O4-1, O5-1 |
| **M5** | O4-2 (filter sheet) | O3-2 |
| **M5** | O4-3 (list tile) | O3-3, O5-3 |
| **M6** | O2-4 (profil) | O2-1, O4-1, O5-1, O3-3 |
| **M7** | O3-4 (beranda lengkap) | O2-1, O2-4, O4-1, O4-2, O5-3 |
| **M8** | O4-4 (cari), O4-5 (favorit), O5-4 (catatan) | O4-3, O5-3, O3-4 |
| **M9** | data (O1–O5), O1-6 (test + README) | semua |

> Aturan praktis: **kerjakan sesuai nomor commit di guide masing-masing, tapi tunggu tahap di tabel ini sebelum merge.** Di branch sendiri boleh terus lanjut.

## Daftar file tiap orang (ringkas)

| Orang | File akhir |
|---|---|
| O1 Fondasi | `main.dart`, `app.dart` (awal), `core/*`, `models/favorite|note|user_profile`, `data/local_storage_service`, `providers/theme_provider`, `widgets/app_bottom_nav|empty_state|category_chip`, `screens/main_shell`, stub 4 layar |
| O2 Akun | `providers/auth_provider`, `screens/auth/*`, `screens/profile/profile_screen` |
| O3 Katalog & Beranda | `models/culinary`, `data/culinary_repository`, `assets/data/culinaries.json`, `providers/culinary_provider`, `widgets/culinary_image|culinary_card`, `screens/home/*` |
| O4 Cari & Favorit | `providers/favorites_provider`, `screens/search/*`, `widgets/culinary_list_tile`, `screens/favorites/favorites_screen` |
| O5 Detail & Catatan | `providers/notes_provider`, `screens/detail/*`, `screens/notes/*`, AndroidManifest (queries) |

## Pembagian data kuliner (total 20)

Tiap orang menambah **4 item** di `assets/data/culinaries.json` + 4 foto WebP di `assets/images/`.
Jangan lupa: **gabungkan semua kategori** (`Makanan Berat`, `Camilan`, `Minuman`, `Dessert`) di seluruh katalog.

| Orang | Wilayah | Commit |
|---|---|---|
| O3 | Sumatera (termasuk `rendang`, `pempek`) | O3-1 (awal) |
| O1 | Jawa | O1-6a |
| O2 | Kalimantan + Bali & Nusa Tenggara | O2-5 |
| O4 | Sulawesi (termasuk `es_pisang_ijo`, kategori Minuman) | O4-6 |
| O5 | Maluku & Papua + 1–2 dari Jawa | O5-5 |

Template satu item (`id` snake_case, `image` path penuh):
```json
{
  "id": "rendang",
  "name": "Rendang",
  "image": "assets/images/rendang.webp",
  "region": "Padang",
  "province": "Sumatera Barat",
  "island": "Sumatera",
  "category": "Makanan Berat",
  "description": "Deskripsi singkat 1-2 kalimat.",
  "mainIngredients": ["Daging sapi", "Santan", "Cabai"],
  "characteristics": ["Gurih", "Pedas"],
  "rating": 4.9,
  "reviewCount": 2310,
  "isFeatured": true
}
```
`island` harus salah satu: `Sumatera`, `Jawa`, `Kalimantan`, `Sulawesi`, `Bali & Nusa Tenggara`, `Maluku & Papua`.
Saat conflict di JSON (sama-sama menambah di akhir array), **simpan kedua blok**, pastikan ada koma di antara item.

## Tampilan `app.dart` akhir (patokan)

Setelah semua tahap selesai, `app.dart` harus sama dengan `lib/app.dart` di md (5 provider: Theme, Auth, Culinary, Favorites, Notes).

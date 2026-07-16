# UAS Pemrograman Berorientasi Objek (Dart)

## Identitas Mahasiswa
- **Nama** : Ahmad Yusuf
- **NIM**  : 251240001656

## Tema Aplikasi
**Sistem Perpustakaan** — aplikasi manajemen koleksi perpustakaan berbasis terminal (CLI).

## Fitur Program
Program memiliki menu berikut:

```
===== MENU =====
1. Tambah Data      -> menambah koleksi (Buku atau Majalah)
2. Lihat Semua Data -> menampilkan seluruh koleksi
3. Cari Data        -> mencari koleksi berdasarkan kata kunci nama
4. Hitung Total     -> menghitung total harga seluruh koleksi
5. Simpan Data      -> simulasi penyimpanan data (async)
6. Keluar           -> menutup program
```

## Konsep OOP yang Diterapkan
| Konsep | Penerapan |
|--------|-----------|
| Class & Object | `Item`, `Buku`, `Majalah`, `Manager` |
| Encapsulation | Field private `_nama`, `_harga` dengan getter/setter + validasi |
| Inheritance | `Buku` dan `Majalah` mewarisi `Item` |
| Polymorphism | Method `tampilkanInfo()` di-override, objek disimpan dalam `List<Item>` |
| Collection | `List<Item>` pada `Manager` |
| Higher Order Function | `.where()` (cari) dan `.fold()` (hitung total) |
| Exception | Custom `DataTidakValidException` + `try-catch` |
| Async/Await | `simpanData()` dengan `Future.delayed` |

## Struktur Folder
```
project_uas/
│
├── bin/
│   └── main.dart
│
├── lib/
│   ├── models/
│   │   ├── item.dart
│   │   ├── buku.dart
│   │   └── majalah.dart
│   │
│   ├── controllers/
│   │   └── manager.dart
│   │
│   └── exceptions/
│       └── data_tidak_valid_exception.dart
│
└── README.md
```

## Cara Menjalankan Program
1. Pastikan Dart SDK sudah terpasang (`dart --version`).
2. Buka terminal di folder `project_uas`.
3. Jalankan perintah:

```bash
dart bin/main.dart
```

4. Ikuti menu yang tampil di terminal.

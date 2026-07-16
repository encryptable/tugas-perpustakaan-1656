// ============================================================
// UJIAN AKHIR SEMESTER (UAS)
// Mata Kuliah : Pemrograman Berorientasi Objek (Dart)
// Tema        : Sistem Perpustakaan
// Nama        : Ahmad Yusuf
// NIM         : 251240001656
// ============================================================

import 'dart:io';

import '../lib/models/buku.dart';
import '../lib/models/majalah.dart';
import '../lib/controllers/manager.dart';
import '../lib/exceptions/data_tidak_valid_exception.dart';

Future<void> main() async {
  final manager = Manager();

  var jalan = true;
  while (jalan) {
    tampilkanMenu();
    stdout.write('Pilih menu: ');
    final pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahData(manager);
        break;
      case '2':
        print('\n===== DAFTAR KOLEKSI =====');
        manager.tampilkanSemua();
        break;
      case '3':
        cariData(manager);
        break;
      case '4':
        print(
          '\nTotal harga koleksi: Rp ${manager.hitungTotal().toStringAsFixed(0)}',
        );
        break;
      case '5':
        await manager.simpanData();
        break;
      case '6':
        print('Terima kasih. Program selesai.');
        jalan = false;
        break;
      default:
        print('Pilihan tidak valid. Silakan pilih 1-6.');
    }
    print('');
  }
}

void tampilkanMenu() {
  print('===== MENU =====');
  print('1. Tambah Data');
  print('2. Lihat Semua Data');
  print('3. Cari Data');
  print('4. Hitung Total');
  print('5. Simpan Data');
  print('6. Keluar');
}

void tambahData(Manager manager) {
  try {
    print('\nJenis data:');
    print('1. Buku');
    print('2. Majalah');
    stdout.write('Pilih jenis (1/2): ');
    final jenis = stdin.readLineSync();

    stdout.write('Nama: ');
    final nama = stdin.readLineSync() ?? '';

    stdout.write('Harga: ');
    final hargaInput = stdin.readLineSync() ?? '';
    final harga = double.tryParse(hargaInput);
    if (harga == null) {
      throw DataTidakValidException('Harga harus berupa angka');
    }

    if (jenis == '1') {
      stdout.write('Penulis: ');
      final penulis = stdin.readLineSync() ?? '';
      if (penulis.trim().isEmpty) {
        throw DataTidakValidException('Penulis tidak boleh kosong');
      }
      manager.tambah(Buku(nama, harga, penulis));
      print('Buku berhasil ditambahkan.');
    } else if (jenis == '2') {
      stdout.write('Edisi: ');
      final edisiInput = stdin.readLineSync() ?? '';
      final edisi = int.tryParse(edisiInput);
      if (edisi == null) {
        throw DataTidakValidException('Edisi harus berupa angka');
      }
      manager.tambah(Majalah(nama, harga, edisi));
      print('Majalah berhasil ditambahkan.');
    } else {
      throw DataTidakValidException('Jenis data tidak dikenali');
    }
  } on DataTidakValidException catch (e) {
    print(e);
  } catch (e) {
    print('Terjadi kesalahan: $e');
  }
}

void cariData(Manager manager) {
  stdout.write('\nMasukkan kata kunci: ');
  final keyword = stdin.readLineSync() ?? '';
  print('===== HASIL PENCARIAN =====');
  manager.cari(keyword);
}

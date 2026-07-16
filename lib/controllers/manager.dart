import '../models/item.dart';

/// Controller untuk mengelola koleksi perpustakaan.
class Manager {
  // Collection: List
  final List<Item> _items = [];

  // Menambah data ke dalam List<Item> (Polymorphism: menampung objek turunan)
  void tambah(Item item) {
    _items.add(item);
  }

  // Menampilkan semua data
  void tampilkanSemua() {
    if (_items.isEmpty) {
      print('Belum ada data.');
      return;
    }
    for (var item in _items) {
      item.tampilkanInfo();
    }
  }

  // Mencari data menggunakan Higher Order Function: .where()
  void cari(String keyword) {
    var hasil = _items.where(
      (i) => i.nama.toLowerCase().contains(keyword.toLowerCase()),
    );
    if (hasil.isEmpty) {
      print('Data dengan kata kunci "$keyword" tidak ditemukan.');
      return;
    }
    for (var item in hasil) {
      item.tampilkanInfo();
    }
  }

  // Menghitung total harga menggunakan Higher Order Function: .fold()
  double hitungTotal() {
    return _items.fold(0, (total, item) => total + item.harga);
  }

  // Simulasi penyimpanan data menggunakan Async/Await
  Future<void> simpanData() async {
    print('Menyimpan data...');
    await Future.delayed(Duration(seconds: 2));
    print('Data berhasil disimpan.');
  }
}

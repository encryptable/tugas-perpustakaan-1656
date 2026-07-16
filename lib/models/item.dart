import '../exceptions/data_tidak_valid_exception.dart';

/// Class induk (abstract) untuk seluruh koleksi perpustakaan.
abstract class Item {
  // Field private (Encapsulation)
  String _nama;
  double _harga;

  Item(this._nama, this._harga) {
    // Validasi saat objek pertama kali dibuat
    if (_nama.trim().isEmpty) {
      throw DataTidakValidException('Nama tidak boleh kosong');
    }
    if (_harga < 0) {
      throw DataTidakValidException('Harga tidak boleh negatif');
    }
  }

  // Getter
  String get nama => _nama;
  double get harga => _harga;

  // Setter dengan validasi
  set nama(String value) {
    if (value.trim().isEmpty) {
      throw DataTidakValidException('Nama tidak boleh kosong');
    }
    _nama = value;
  }

  set harga(double value) {
    if (value < 0) {
      throw DataTidakValidException('Harga tidak boleh negatif');
    }
    _harga = value;
  }

  // Method abstract untuk di-override (Polymorphism)
  void tampilkanInfo();
}

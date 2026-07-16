import 'item.dart';

/// Class turunan: Majalah
class Majalah extends Item {
  int edisi;

  Majalah(String nama, double harga, this.edisi) : super(nama, harga);

  @override
  void tampilkanInfo() {
    print('Majalah | $nama | Rp ${harga.toStringAsFixed(0)} | Edisi: $edisi');
  }
}

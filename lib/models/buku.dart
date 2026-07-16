import 'item.dart';

/// Class turunan: Buku
class Buku extends Item {
  String penulis;

  Buku(String nama, double harga, this.penulis) : super(nama, harga);

  @override
  void tampilkanInfo() {
    print('Buku    | $nama | Rp ${harga.toStringAsFixed(0)} | Penulis: $penulis');
  }
}

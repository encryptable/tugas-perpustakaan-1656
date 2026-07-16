/// Custom Exception untuk data yang tidak valid.
class DataTidakValidException implements Exception {
  final String pesan;

  DataTidakValidException(this.pesan);

  @override
  String toString() => 'Error: $pesan';
}

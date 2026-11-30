import 'exceptions.dart';

abstract class Produk {
  final String kode;
  String nama;
  String kategori;
  double _harga; // Private: tidak bisa diakses langsung dari luar file
  int _stok; // Private
  bool tersedia;

  // Field nullable baru (Pertemuan 10)
  String? catatan;
  DateTime? waktuRestockTerakhir;

  Produk(this.kode, this.nama, this.kategori, this._harga, this._stok)
      : tersedia = _stok > 0;

  Produk.baru(String kode, String nama, String kategori, double harga)
      : this(kode, nama, kategori, harga, 0);

  Produk.restok(
      String kode,
      String nama,
      String kategori,
      double harga,
      int stokAwal,
      ) : this(kode, nama, kategori, harga, stokAwal);

  double get harga => _harga;
  int get stok => _stok;


  set harga(double nilai) {
    if (nilai < 0) throw ArgumentError('Harga tidak boleh negatif');
    _harga = nilai;
  }

  String tampilkanInfo(String prefix) =>
      '$prefix$nama - Rp${harga.toStringAsFixed(0)}';

  void tambahStok(int jumlah, [String? catatan]) {
    _stok += jumlah;
    tersedia = _stok > 0;
    waktuRestockTerakhir = DateTime.now();
    if (catatan != null) this.catatan = catatan;
  }

  void kurangiStok(int jumlah) {
    if (jumlah > _stok) {
      throw StokTidakCukupException(
        'Stok $nama tidak cukup (tersedia: $_stok, diminta: $jumlah)',
      );
    }
    _stok -= jumlah;
    tersedia = _stok > 0;
  }

  void aturDiskon({required double persen, String? alasan}) {
    final potongan = harga * persen / 100;
    harga = harga - potongan;
    print('Diskon $persen% diterapkan${alasan != null ? ' ($alasan)' : ''}');
  }

  String cetakStruk({bool includeDiskon = false}) {
    final buffer = StringBuffer()
      ..writeln('$nama ($kategori)')
      ..writeln('Harga: Rp${harga.toStringAsFixed(0)}')
      ..writeln('Stok tersisa: $_stok');
    return buffer.toString();
  }

  double hitungPajak();
}
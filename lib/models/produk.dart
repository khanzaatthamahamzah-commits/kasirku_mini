abstract class Produk {
  // --- Properti ---
  final String kode;
  String nama;
  String kategori;

  double _harga; // private: tidak bisa diakses produk.harga = -5000 dari luar
  int _stok;
  bool tersedia;

  // --- Constructors ---
  Produk(this.kode, this.nama, this.kategori, this._harga, this._stok)
      : tersedia = _stok > 0;

  Produk.baru(String kode, String nama, String kategori, double harga)
      : this(kode, nama, kategori, harga, 0);

  Produk.restok(String kode, String nama, String kategori, double harga, int stokAwal)
      : this(kode, nama, kategori, harga, stokAwal);

  // --- Getters & Setters ---

  // Getter: cara BACA _harga dari luar class.
  double get harga => _harga;

  // Setter: cara UBAH _harga dari luar class, sekaligus tempat validasi.
  set harga(double nilai) {
    if (nilai < 0) throw ArgumentError('Harga tidak boleh negatif');
    _harga = nilai;
  }

  // Getter untuk stok (hanya read-only dari luar class)
  int get stok => _stok;

  // --- Methods ---

  String tampilkanInfo(String prefix) =>
      '$prefix$nama - Rp${harga.toStringAsFixed(0)}';

  void tambahStok(int jumlah, [String? catatan]) {
    _stok += jumlah; // Ubah langsung properti private _stok
    tersedia = _stok > 0;
    if (catatan != null) print('Catatan restok: $catatan');
  }

  void aturDiskon({required double persen, String? alasan}) {
    final potongan = harga * persen / 100;
    harga -= potongan; // Ini otomatis memanggil setter 'harga' yang ada validasi negatifnya
    print('Diskon $persen% diterapkan${alasan != null ? ' ($alasan)' : ''}');
  }

  String cetakStruk({bool includeDiskon = false}) {
    final buffer = StringBuffer()
      ..writeln('$nama ($kategori)')
      ..writeln('Harga: Rp${harga.toStringAsFixed(0)}')
      ..writeln('Stok tersisa: $stok'); // Memanggil getter stok
    return buffer.toString();
  }
  double hitungPajak();
}
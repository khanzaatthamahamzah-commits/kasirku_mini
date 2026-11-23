import 'produk.dart';
class ProductBiasa extends Produk {
  ProductBiasa(String kode, String nama, String kategori, double harga, int stok)
      : super(kode, nama, kategori, harga, stok);

  ProductBiasa.baru(String kode, String nama, String kategori, double harga)
      : super.baru(kode, nama, kategori, harga);

  ProductBiasa.restok(String kode, String nama, String kategori, double harga, int stokAwal)
      : super.restok(kode, nama, kategori, harga, stokAwal);

  @override
  double hitungPajak() => harga * 0.10; // pajak barang 10%
}
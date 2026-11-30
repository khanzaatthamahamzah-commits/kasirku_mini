
import 'produk.dart';
import 'transaksi.dart';
import 'exceptions.dart';

class Keranjang {
  final List<Produk> isi = [];
  final Map<String, int> jumlahPerProduk = {};

  // Menambahkan produk ke keranjang
  void tambah(Produk produk, {int jumlah = 1}) {
    if (!jumlahPerProduk.containsKey(produk.kode)) {
      isi.add(produk);
      jumlahPerProduk[produk.kode] = jumlah;
    } else {
      jumlahPerProduk[produk.kode] =
          jumlahPerProduk[produk.kode]! + jumlah;
    }
  }

  // Mengosongkan keranjang
  void kosongkan() {
    isi.clear();
    jumlahPerProduk.clear();
  }

  // Melakukan checkout
  Transaksi checkout() {
    if (isi.isEmpty) {
      throw KeranjangKosongException(
        'Keranjang masih kosong, tidak bisa checkout',
      );
    }

    // Memeriksa kecukupan stok
    for (final produk in isi) {
      final jumlah = jumlahPerProduk[produk.kode] ?? 0;

      if (jumlah > produk.stok) {
        throw StokTidakCukupException(
          'Stok ${produk.nama} tidak cukup',
        );
      }
    }

    // Membuat transaksi baru
    final transaksi = Transaksi(
      'TRX${DateTime.now().millisecondsSinceEpoch}',
    );

    // Memproses produk dalam keranjang
    for (final produk in isi) {
      final jumlah = jumlahPerProduk[produk.kode] ?? 0;

      produk.kurangiStok(jumlah);
      transaksi.tambahItem(produk, jumlah);
    }

    // Mengosongkan keranjang setelah checkout
    kosongkan();

    return transaksi;
  }
}

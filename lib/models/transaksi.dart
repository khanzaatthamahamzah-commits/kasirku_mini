import 'item_transaksi.dart';
import 'produk.dart';

class Transaksi {
  final String idTransaksi;

  // Teks yang terpotong disatukan menjadi satu baris komentar
  final List<ItemTransaksi> _items = []; // private: hanya Transaksi yang boleh mengisi

  Transaksi(this.idTransaksi);

  // Teks yang terpotong disatukan menjadi satu baris komentar
  // Satu-satunya cara menambah item: Transaksi sendiri yang membuat ItemTransaksi-nya.

  // Hapus underscore (_) sebelum void
  void tambahItem(Produk produk, int jumlah) {
    _items.add(ItemTransaksi(produk, jumlah));
  }

  List<ItemTransaksi> get items => List.unmodifiable(_items);

  // Melengkapi logika fold yang terpotong (asumsi ItemTransaksi punya properti subtotal/total)
  // Anda perlu menyesuaikan bagian 'item.subtotal' dengan properti yang ada di class ItemTransaksi
  double get totalHarga => _items.fold(0.0, (sum, item) => sum + item.subtotal);
}
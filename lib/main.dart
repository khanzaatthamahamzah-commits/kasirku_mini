import 'models/models.dart';

void main() {
    final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
    final keranjang = Keranjang()..tambah(produk, jumlah: 5);

    try {
      final transaksi = keranjang.checkout();
      print('Checkout berhasil: ${transaksi.idTransaksi}');
    } on StokTidakCukupException catch (e) {
      print('Gagal: ${e.pesan}');
    } on KeranjangKosongException catch (e) {
      print('Gagal: ${e.pesan}');
    } finally {
      print('Proses checkout selesai diproses.');
    }
}
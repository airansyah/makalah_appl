public class Main {
    public static void main(String[] args) {
        Menu nasi = new Menu("Nasi goreng", 13000, 5);
        DaftarMenu daftar = new DaftarMenu();
        daftar.tambah(nasi);
        daftar.tambah(new Menu("Mi ayam", 12000, 0));
        daftar.tambah(new Menu("Ayam geprek", 15000, 1));

        for (Menu m : daftar) {                          // Iterator
            System.out.println(m.getNama() + " Rp" + m.getHarga());
        }

        ItemPesanan item =                               // Decorator
                new TambahKeju(new TambahTelur(nasi));

        LayananPemesanan layanan = new LayananPemesanan( // Facade
                new LayananStok(), new LayananPembayaran(true));
        Pesanan pesanan = layanan.pesan("Stan 1", nasi, item);

        pesanan.tambahPengamat(new NotifikasiMahasiswa()); // Observer
        pesanan.tambahPengamat(new LayarAntrean());
        pesanan.setStatus(StatusPesanan.DIPROSES);
        pesanan.setStatus(StatusPesanan.SIAP);
    }
}

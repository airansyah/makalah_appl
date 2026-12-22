class LayananPemesanan {
    private final LayananStok stok;
    private final LayananPembayaran pembayaran;

    LayananPemesanan(LayananStok s, LayananPembayaran p) {
        this.stok = s;
        this.pembayaran = p;
    }

    Pesanan pesan(String stan, Menu menu, ItemPesanan item) {
        if (!stok.kurangi(menu)) {
            throw new IllegalStateException("Stok habis");
        }
        if (!pembayaran.bayarQris(item.getHarga())) {
            stok.kembalikan(menu);
            throw new IllegalStateException("Pembayaran gagal");
        }
        int nomor = PengelolaAntrean.getInstansi()
                                    .ambilNomor(stan);
        return new Pesanan(nomor, item);
    }
}

class LayananStok {
    boolean kurangi(Menu menu) {
        if (!menu.tersedia()) return false;
        menu.ubahStok(-1);
        return true;
    }
    void kembalikan(Menu menu) { menu.ubahStok(1); }
}

class LayananPembayaran {
    private final boolean berhasil;
    LayananPembayaran(boolean berhasil) { this.berhasil = berhasil; }

    boolean bayarQris(int total) {
        System.out.println("QRIS Rp" + total
                + (berhasil ? " lunas" : " gagal"));
        return berhasil;
    }
}

class NotifikasiMahasiswa implements PengamatPesanan {
    public void perbarui(Pesanan p) {
        System.out.println("[Ponsel] " + p.getItem().getNama()
                + ": " + p.getStatus());
    }
}

class LayarAntrean implements PengamatPesanan {
    public void perbarui(Pesanan p) {
        if (p.getStatus() == StatusPesanan.SIAP) {
            System.out.println("[Layar]  Nomor " + p.getNomor()
                    + " silakan diambil");
        }
    }
}

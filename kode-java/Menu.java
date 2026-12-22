class Menu implements ItemPesanan {
    private final String nama;
    private final int harga;
    private int stok;

    Menu(String nama, int harga, int stok) {
        this.nama = nama;
        this.harga = harga;
        this.stok = stok;
    }

    public String getNama() { return nama; }
    public int getHarga()   { return harga; }
    boolean tersedia()      { return stok > 0; }
    void ubahStok(int n)    { stok += n; }
}

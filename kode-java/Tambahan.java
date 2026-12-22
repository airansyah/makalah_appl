abstract class Tambahan implements ItemPesanan {
    protected final ItemPesanan item;

    protected Tambahan(ItemPesanan item) {
        this.item = item;
    }
}

class TambahTelur extends Tambahan {
    TambahTelur(ItemPesanan item) { super(item); }

    public String getNama() { return item.getNama() + " + telur"; }
    public int getHarga()   { return item.getHarga() + 4000; }
}

class TambahKeju extends Tambahan {
    TambahKeju(ItemPesanan item) { super(item); }

    public String getNama() { return item.getNama() + " + keju"; }
    public int getHarga()   { return item.getHarga() + 3000; }
}

import java.util.ArrayList;
import java.util.List;

enum StatusPesanan { MENUNGGU, DIPROSES, SIAP }

interface PengamatPesanan {
    void perbarui(Pesanan pesanan);
}

class Pesanan {
    private final List<PengamatPesanan> pengamat =
            new ArrayList<>();
    private final int nomor;
    private final ItemPesanan item;
    private StatusPesanan status = StatusPesanan.MENUNGGU;

    Pesanan(int nomor, ItemPesanan item) {
        this.nomor = nomor;
        this.item = item;
    }

    void tambahPengamat(PengamatPesanan p) { pengamat.add(p); }
    void hapusPengamat(PengamatPesanan p)  { pengamat.remove(p); }

    void setStatus(StatusPesanan baru) {
        status = baru;
        beriTahu();
    }

    private void beriTahu() {
        for (PengamatPesanan p : pengamat) p.perbarui(this);
    }

    int getNomor()            { return nomor; }
    ItemPesanan getItem()     { return item; }
    StatusPesanan getStatus() { return status; }
}

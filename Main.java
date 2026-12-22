import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

// ===== PROGRAM UTAMA (Kode 6) =====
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

// ===== SINGLETON (Kode 1) =====
final class PengelolaAntrean {
    private static final PengelolaAntrean instansi =
            new PengelolaAntrean();
    private final Map<String, Integer> nomorTerakhir =
            new HashMap<>();

    private PengelolaAntrean() { }

    public static PengelolaAntrean getInstansi() {
        return instansi;
    }

    public synchronized int ambilNomor(String stan) {
        return nomorTerakhir.merge(stan, 1, Integer::sum);
    }
}

// ===== FACADE (Kode 2) =====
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

// ===== Subsistem yang dipakai Facade =====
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

// ===== DECORATOR (Kode 3) =====
interface ItemPesanan {
    String getNama();
    int getHarga();
}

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

// ===== Objek dasar Decorator =====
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

// ===== OBSERVER (Kode 4) =====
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

// ===== ITERATOR (Kode 5) =====
class DaftarMenu implements Iterable<Menu> {
    private final List<Menu> isi = new ArrayList<>();

    void tambah(Menu menu) { isi.add(menu); }

    public Iterator<Menu> iterator() {
        return new IteratorMenuTersedia(isi);
    }
}

class IteratorMenuTersedia implements Iterator<Menu> {
    private final List<Menu> isi;
    private int posisi = 0;

    IteratorMenuTersedia(List<Menu> isi) { this.isi = isi; }

    public boolean hasNext() {
        while (posisi < isi.size()
                && !isi.get(posisi).tersedia()) {
            posisi++;               // lewati menu yang habis
        }
        return posisi < isi.size();
    }

    public Menu next() {
        if (!hasNext()) throw new NoSuchElementException();
        return isi.get(posisi++);
    }
}
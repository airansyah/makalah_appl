import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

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

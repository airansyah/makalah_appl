import java.util.HashMap;
import java.util.Map;

public final class PengelolaAntrean {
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

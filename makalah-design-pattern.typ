#let judul   = "Penggunaan Design Pattern pada Sistem Manajemen Pemesanan Kantin Kampus  Berbasis Antrean Digital"
#let penulis = (
  (nama: "Airansyah Muhafiz Halizamni", nim: "103012500332"),// bagian identitas diri
)
#let kelas   = "IF-49-09"
#let dosen   = ""            
#let kota    = "Bandung"
#let waktu   = "Desember 2026"
#let tahun   = "2026"


#set document(title: judul, author: penulis.map(p => p.nama))
#set page(paper: "a4", margin: (left: 4cm, top: 3cm, right: 3cm, bottom: 3cm))
#set text(font: ("Times New Roman", "Liberation Serif", "TeX Gyre Termes"),
          size: 12pt, lang: "id", hyphenate: true)
#set text(top-edge: 0.7em, bottom-edge: -0.3em)
#set par(justify: true, leading: 0.725em, spacing: 0.725em,
         first-line-indent: (amount: 1.25cm, all: true))
#set list(indent: 0.6cm, body-indent: 0.4cm)
#set enum(indent: 0.6cm, body-indent: 0.4cm)

#let bab-romawi(n) = numbering("I", n)
#set heading(numbering: (..n) => {
  let a = n.pos()
  if a.len() == 1 { "BAB " + bab-romawi(a.at(0)) } else { numbering("1.1", ..a) }
})
#show heading: set text(size: 12pt, hyphenate: false)
#show heading: set par(first-line-indent: 0pt, justify: false)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  align(center, text(size: 14pt, weight: "bold")[
    #if it.numbering != none [#counter(heading).display(it.numbering)\ ]
    #upper(it.body)
  ])
  v(0.6cm)
}
#show heading.where(level: 2): it => block(above: 0.9cm, below: 0.45cm, sticky: true,
  grid(columns: (1cm, 1fr), counter(heading).display(it.numbering), it.body))
#show heading.where(level: 3): it => block(above: 0.65cm, below: 0.35cm, sticky: true,
  text(style: "italic", it.body))

// ---------- GAMBAR, TABEL, KODE 
#let rapat(isi) = {
  set text(top-edge: "cap-height", bottom-edge: "baseline")
  set par(leading: 0.6em, spacing: 0.6em, first-line-indent: 0pt, justify: false)
  isi
}
#set figure(gap: 0.35cm)
#set figure.caption(separator: [. ])
#show figure.caption: it => rapat(text(size: 11pt, it))
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: raw): set figure.caption(position: top)
#show figure.where(kind: raw): set figure(supplement: "Kode")
#show figure: set block(above: 0.6cm, below: 0.7cm)
// potongan kode boleh terbagi ke halaman berikutnya
#show figure.where(kind: raw): set block(breakable: true)
#show figure.where(kind: raw): it => block(above: 0.6cm, below: 0.7cm, width: 100%, breakable: true, {
  align(center, block(sticky: true, below: 0.35cm, it.caption))
  it.body
})
#set table(stroke: none, inset: (x: 5pt, y: 5pt))
#show table: it => rapat(text(size: 10.5pt, hyphenate: false, it))
#show raw.where(block: false): it => text(font: "DejaVu Sans Mono", size: 1.08em, hyphenate: false, it.text)
#show raw.where(block: true): it => rapat(block(
  width: 100%, breakable: true, fill: luma(247), stroke: (left: 2pt + rgb("#b3272d")),
  inset: (left: 9pt, right: 4pt, y: 8pt),
  align(left, text(font: "DejaVu Sans Mono", size: 8.6pt, hyphenate: false, it))))
#let kode(judul-kode, isi) = figure(isi, caption: judul-kode, kind: raw, supplement: "Kode")
#let tabel(judul-tabel, kolom, ..sel) = figure(caption: judul-tabel, kind: table,
  table(columns: kolom, align: left + top,
    table.hline(stroke: 0.9pt), ..sel, table.hline(stroke: 0.9pt)))
#let kepala(..k) = (table.header(..k.pos().map(x => strong(x))), table.hline(stroke: 0.5pt))

#set underline(offset: 1.6pt, stroke: 0.5pt)

// ---------- DIAGRAM UML (satuan cm) ----------
#let kotak-uml(x, y, w, nama, atribut: (), operasi: (), stereo: none) = {
  let baris = 0.43cm
  let isi-baris(daftar) = if daftar.len() == 0 { box(height: 0.2cm) } else {
    stack(..daftar.map(s => box(height: baris, inset: (x: 4pt), align(horizon + left, s))))
  }
  place(dx: x * 1cm, dy: y * 1cm, block(width: w * 1cm, fill: white, stroke: 0.7pt, spacing: 0pt, stack(
    block(width: 100%, height: if stereo == none { 0.6cm } else { 0.9cm }, fill: rgb("#f6e3e3"), stroke: 0.7pt,
      align(center + horizon, {
        if stereo != none [«#stereo»\ ]
        strong(nama)
      })),
    line(length: 100%, stroke: 0.7pt),
    block(width: 100%, inset: (y: 2pt), isi-baris(atribut)),
    line(length: 100%, stroke: 0.7pt),
    block(width: 100%, inset: (y: 2pt), isi-baris(operasi)),
  )))
}
#let garis(..titik, ujung: "buka", putus: false, pangkal: none) = {
  let t = titik.pos()
  let g = if putus { (paint: black, thickness: 0.7pt, dash: "dashed") } else { 0.7pt + black }
  for i in range(t.len() - 1) {
    place(line(start: (t.at(i).at(0) * 1cm, t.at(i).at(1) * 1cm),
               end: (t.at(i + 1).at(0) * 1cm, t.at(i + 1).at(1) * 1cm), stroke: g))
  }
  let kepala-di(p, q, jenis) = { // kepala di q, arah dari p ke q
    let dx = q.at(0) - p.at(0)
    let dy = q.at(1) - p.at(1)
    let r = calc.sqrt(dx * dx + dy * dy)
    let (ux, uy) = (dx / r, dy / r)
    let ttk(a, b) = ((q.at(0) - ux * a - uy * b) * 1cm, (q.at(1) - uy * a + ux * b) * 1cm)
    if jenis == "segitiga" {
      place(polygon(fill: white, stroke: 0.7pt, ttk(0, 0), ttk(0.3, 0.17), ttk(0.3, -0.17)))
    } else if jenis == "buka" {
      place(line(start: ttk(0, 0), end: ttk(0.24, 0.12), stroke: 0.7pt))
      place(line(start: ttk(0, 0), end: ttk(0.24, -0.12), stroke: 0.7pt))
    } else if jenis == "belah" {
      place(polygon(fill: white, stroke: 0.7pt, ttk(0, 0), ttk(0.2, 0.12), ttk(0.4, 0), ttk(0.2, -0.12)))
    }
  }
  kepala-di(t.at(-2), t.at(-1), ujung)
  if pangkal != none { kepala-di(t.at(1), t.at(0), pangkal) }
}
#let label-uml(x, y, isi) = place(dx: x * 1cm, dy: y * 1cm, isi)
#let diagram(judul-gambar, tinggi, isi) = figure(caption: judul-gambar, kind: image,
  rapat(align(left, block(width: 14cm, height: tinggi * 1cm, {
    set text(font: ("Arial", "Liberation Sans"), size: 8pt, hyphenate: false)
    set par(leading: 0.35em)
    isi
  }))))

// ============================================================
//  HALAMAN JUDUL
// ============================================================
#page(numbering: none, margin: (left: 3cm, right: 3cm, top: 3cm, bottom: 3cm))[
  #set par(first-line-indent: 0pt, justify: false)
  #set align(center)
  #text(size: 14pt, weight: "bold")[MAKALAH]
  #v(0.5cm)
  #text(size: 14pt, weight: "bold", hyphenate: false)[PENGGUNAAN DESIGN PATTERN\
         PADA SISTEM MANAJEMEN PEMESANAN KANTIN KAMPUS \ BERBASIS ANTREAN DIGITAL]
  #v(0.2cm)

  #v(0.8cm)
  Disusun untuk memenuhi tugas \ mata kuliah
  Analisis dan Perancangan Perangkat Lunak 
  #if dosen != "" [\ Dosen Pengampu: #dosen]
  #v(1fr)
  #image("logo_telkom.png", width: 7cm)
  #v(1fr)
  Disusun oleh:
  #v(0.1cm)
  #grid(columns: 2, column-gutter: 1cm, row-gutter: 0.25cm, align: left,
    ..penulis.map(p => (p.nama, p.nim)).flatten())
  #v(0.1cm)
  Kelas #kelas
  #v(1fr)
  #text(weight: "bold")[
    PROGRAM STUDI S1 INFORMATIKA\
    FAKULTAS INFORMATIKA\
    UNIVERSITAS TELKOM\
    #upper(kota)\
    #tahun
  ]
]

#set page(numbering: "i", number-align: center)
#counter(page).update(2)

#heading(level: 1, numbering: none)[Kata Pengantar]

Puji syukur diucapkan kehadirat Allah Swt atas segala rahmat-Nya sehingga makalah yang berjudul "#judul" dapat tersusun sampai selesai. Makalah ini disusun untuk memenuhi tugas mata kuliah Analisis dan Perancangan Perangkat Lunak.

Makalah ini membahas pengertian _design pattern_, pengelompokannya, serta penggunaan lima pola pada satu kasus yang dekat dengan kehidupan mahasiswa, yaitu pemesanan makanan di kantin kampus. Setiap pola dijelaskan mulai dari masalah yang muncul, rancangan kelasnya, contoh kodenya, sampai konsekuensi pemakaiannya.

Penulis berterima kasih kepada dosen pengampu dan semua pihak yang telah membantu. Kritik dan saran yang membangun sangat penulis harapkan untuk perbaikan makalah ini.

#v(0.6cm)
#align(right, block(align(left)[#set par(first-line-indent: 0pt)
  #kota, #waktu\ \ Penulis]))

#heading(level: 1, numbering: none, outlined: false)[Daftar Isi]
#show outline.entry.where(level: 1): it => { v(0.15cm, weak: true); strong(it) }
#set outline.entry(fill: repeat([.], gap: 0.12cm))
#[
  #set par(first-line-indent: 0pt, leading: 0.5em, spacing: 0.5em)
  #show outline.entry: it => link(it.element.location(), it.indented(
    if it.prefix() == none { none } else { it.prefix() }, it.inner(), gap: 0.35cm))
  #outline(title: none, depth: 2, indent: 0.6cm)
]

// ============================================================
#pagebreak(weak: true)
#set page(numbering: "1")
#counter(page).update(1)

= Pendahuluan

== Latar Belakang

Perancangan perangkat lunak yang dapat dipakai ulang bukanlah pekerjaan yang mudah. Seorang perancang harus menemukan pembagian masalah yang tepat sekaligus menjaga rancangan tetap fleksibel dan modular. Oleh karena itu, rancangan yang baik sering kali baru diperoleh setelah melalui beberapa kali percobaan @tim. Padahal, banyak masalah perancangan timbul secara berulang pada proyek yang berbeda. Sebagai contoh, dua sistem yang berbeda sama-sama membutuhkan satu objek pengelola tunggal atau perlu memberi tahu beberapa bagian sistem ketika suatu data berubah.

Bidang rekayasa lain telah lama menyiasati masalah berulang tersebut dengan cara memakai ulang rancangan yang terbukti berhasil. Perancang mobil, misalnya, tidak memulai setiap rancangannya dari hukum fisika dasar @tim. Dalam rekayasa perangkat lunak, gagasan yang sama diwujudkan melalui design pattern atau pola perancangan. Istilah ini dikenal luas setelah Gamma, Helm, Johnson, dan Vlissides—yang dijuluki Gang of Four (GoF)—membukukan 23 pola perancangan pada tahun 1994 @gof.

Meski demikian, pengembang tidak cukup hanya mengenal nama dan definisi sebuah pola. Kesulitan yang paling sering muncul adalah menentukan kapan suatu pola benar-benar dibutuhkan dalam sebuah kasus nyata. Karena itu, makalah ini membahas penerapan design pattern melalui satu studi kasus yang dekat dengan lingkungan mahasiswa, yaitu Sistem Manajemen Pemesanan Kantin Kampus Berbasis Antrean Digital. Sistem ini dipilih karena melibatkan alur proses dan interaksi objek yang beragam, mulai dari pemilihan menu, pembayaran melalui QRIS, pembagian nomor antrean per stan, hingga pembaruan status saat pesanan siap diambil.

== Rumusan Masalah

+ Bagaimana konsep dan pengelompokan _design pattern_ dalam perancangan perangkat lunak?
+ Bagaimana penggunaan pola Singleton, Facade, Decorator, Observer, dan Iterator pada sistem pemesanan kantin?
+ Bagaimana manfaat dan risiko penggunaan _design pattern_ dalam perancangan perangkat lunak?

== Tujuan

+ Menjelaskan pengertian, unsur, dan pengelompokan _design pattern_.
+ Menjelaskan penggunaan lima pola tersebut melalui diagram kelas dan contoh kode.
+ Menjelaskan manfaat dan risiko penggunaan _design pattern_.

== Batasan Pembahasan

Pembahasan dibatasi pada lima pola yang mewakili ketiga kelompok GoF. Contoh ditulis dalam bahasa Java dan disederhanakan agar struktur polanya terlihat jelas. Antarmuka pengguna, basis data, dan hubungan ke penyedia QRIS yang sebenarnya tidak termasuk dalam contoh.

= LANDASAN TEORI

== Pengertian Design Pattern

_Design pattern_ adalah solusi umum bagi masalah perancangan yang berulang. Pola mengabstraksikan struktur rancangan, yaitu kelas atau objek beserta ketergantungan dan interaksinya, lalu memberinya nama yang jelas @tim. Hal yang dipakai ulang adalah gagasan penyelesaiannya, bukan potongan kodenya. Oleh sebab itu, pola tidak terikat pada bahasa pemrograman tertentu dan tetap harus diterjemahkan oleh pengembang ke dalam konteks aplikasinya.

Pola juga muncul pada tingkat yang berbeda. Pada tingkat kode terdapat _idiom_, pada tingkat sistem terdapat gaya arsitektur seperti _client/server_ dan _layers_, sedangkan _design pattern_ berada di antara keduanya, yaitu pada tingkat subsistem @tim.

== Unsur Design Pattern

Sebuah pola memiliki empat unsur pokok @gof.

+ *Nama*, yang menjadi kosakata bersama antarperancang.
+ *Masalah*, yang menerangkan keadaan ketika pola layak dipakai.
+ *Solusi*, yang menggambarkan susunan kelas dan objek beserta tanggung jawabnya.
+ *Konsekuensi*, yang memuat hasil serta untung rugi pemakaian pola.

Unsur keempat membantu perancang menimbang apakah sebuah pola sepadan dengan kerumitannya. Pembahasan setiap pola pada Bab III mengikuti urutan masalah, solusi, dan konsekuensi ini.

== Pengelompokan Design Pattern

GoF mengelompokkan pola berdasarkan dua hal, yaitu tujuan dan cakupan. Berdasarkan tujuannya, pola terbagi menjadi tiga kelompok.

- *Creational*, yang mengatur cara objek dibuat sehingga sistem tidak bergantung pada kelas konkret tertentu.
- *Structural*, yang mengatur cara kelas dan objek disusun menjadi struktur yang lebih besar.
- *Behavioral*, yang mengatur pembagian tanggung jawab dan komunikasi antarobjek.

Berdasarkan cakupannya, pola kelas bekerja melalui pewarisan yang ditetapkan saat kompilasi, sedangkan pola objek bekerja melalui hubungan antarobjek yang dapat berubah saat program berjalan. @tab-gof memperlihatkan pengelompokan ke-23 pola tersebut. Pola yang dibahas dalam makalah ini dicetak tebal.

#tabel([Pengelompokan 23 pola GoF @gof], (1.9cm, 1fr, 1fr, 1.25fr),
  ..kepala[Cakupan][Creational][Structural][Behavioral],
  [Kelas], [Factory Method], [Adapter (kelas)], [Interpreter\ Template Method],
  table.hline(stroke: 0.3pt),
  [Objek], [Abstract Factory\ Builder\ Prototype\ *Singleton*],
  [Adapter (objek)\ Bridge\ Composite\ *Decorator*\ *Facade*\ Flyweight\ Proxy],
  [Chain of Responsibility\ Command\ *Iterator*\ Mediator\ Memento\ *Observer*\ State\ Strategy\ Visitor],
) <tab-gof>

== Prinsip yang Mendasari Design Pattern

Sebagian besar pola GoF berpijak pada beberapa prinsip berikut @gof.

+ *Memprogram terhadap antarmuka, bukan implementasi.* Klien cukup mengetahui operasi yang tersedia. Kelas konkret di baliknya dapat diganti tanpa mengubah klien.
+ *Mengutamakan komposisi daripada pewarisan.* Pewarisan membuka rincian kelas induk kepada kelas turunan (_white-box reuse_). Komposisi hanya bergantung pada antarmuka (_black-box reuse_) sehingga susunannya dapat diubah saat program berjalan.
+ *Delegasi.* Sebuah objek meneruskan pekerjaan kepada objek lain. Cara ini luwes, tetapi alur program dapat menjadi lebih sulit dibaca.

= Pembahasan

== Gambaran Kasus dan Pemilihan Pola

Pada sistem pemesanan kantin, mahasiswa melihat menu yang tersedia, menambahkan pelengkap, lalu membayar dengan QRIS. Setelah pembayaran berhasil, sistem memberikan nomor antrean sesuai stan. Penjual memperbarui status pesanan, dan mahasiswa mengambil makanan ketika statusnya sudah siap.

Pemilihan pola dimulai dari masalahnya, bukan dari polanya. @tab-peta merangkum masalah yang ditemukan dalam alur tersebut dan pola yang dipilih untuk menyelesaikannya.

#tabel([Pemetaan masalah ke pola], (1.45fr, 2.1cm, 1.5fr),
  ..kepala[Masalah pada sistem][Pola][Alasan pemilihan],
  [Nomor antrean satu stan tidak boleh ganda], [Singleton], [Pencatat nomor harus tunggal dan dapat diakses oleh semua proses pemesanan],
  table.hline(stroke: 0.3pt),
  [Satu kali pemesanan melibatkan stok, pembayaran, dan antrean], [Facade], [Halaman pemesanan cukup memanggil satu operasi],
  table.hline(stroke: 0.3pt),
  [Pelengkap menu dapat dikombinasikan dengan bebas], [Decorator], [Tidak perlu membuat kelas untuk setiap kombinasi],
  table.hline(stroke: 0.3pt),
  [Perubahan status harus diketahui beberapa tampilan], [Observer], [Pesanan tidak perlu mengenal setiap tampilan],
  table.hline(stroke: 0.3pt),
  [Hanya menu yang tersedia yang ditampilkan], [Iterator], [Aturan penelusuran dipisahkan dari halaman menu],
) <tab-peta>

== Singleton

=== Masalah

Nomor antrean dihitung untuk setiap stan. Jika dua bagian program masing-masing membuat objek penghitung sendiri, keduanya dapat mengeluarkan nomor yang sama. Variabel global memang dapat diakses dari mana saja, tetapi melanggar enkapsulasi karena nilainya dapat diubah oleh siapa pun.

=== Solusi

Singleton memastikan sebuah kelas hanya memiliki satu instansi dan menyediakan satu titik akses ke instansi tersebut. Caranya, konstruktor dibuat privat, instansi disimpan pada atribut statis, dan klien memperolehnya melalui operasi statis. Pada @gbr-singleton, tanda garis bawah menunjukkan anggota yang bersifat statis.

#diagram([Diagram kelas Singleton pada pengelola antrean], 3.1, {
  kotak-uml(0.6, 0.55, 3.6, "LayananPemesanan", operasi: ("+ pesan(stan, menu, item)",))
  kotak-uml(7.2, 0, 6.2, "PengelolaAntrean",
    atribut: (underline[− instansi: PengelolaAntrean], [− nomorTerakhir: Map]),
    operasi: ([− PengelolaAntrean()], underline("+ getInstansi(): PengelolaAntrean"), "+ ambilNomor(stan: String): int"))
  garis((4.2, 1.3), (7.2, 1.3), putus: true)
  label-uml(5.2, 0.98, [«use»])
}) <gbr-singleton>

#kode([Kelas `PengelolaAntrean`])[
```java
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
```
]

Kata kunci `synchronized` diperlukan karena beberapa mahasiswa dapat memesan pada saat yang sama. Tanpa kata kunci itu, dua _thread_ dapat membaca nomor terakhir yang sama sebelum salah satunya sempat memperbaruinya.

=== Konsekuensi

Pola ini memberikan kendali atas pembuatan objek tanpa menambah variabel global. Namun, ketunggalannya hanya berlaku dalam satu proses aplikasi. Jika sistem kelak dijalankan pada beberapa server, setiap server memiliki instansinya sendiri sehingga nomor ganda dapat muncul kembali. Pada keadaan itu, nomor antrean sebaiknya dijaga oleh basis data. Singleton juga menyulitkan perubahan rancangan apabila kelas tersebut suatu saat membutuhkan banyak instansi.

== Facade

=== Masalah

Satu pemesanan melewati beberapa langkah: memeriksa dan mengurangi stok, memproses pembayaran, lalu mengambil nomor antrean. Jika halaman pemesanan memanggil semua layanan itu secara langsung, halaman tersebut harus mengetahui urutan langkah sekaligus cara membatalkannya ketika pembayaran gagal. Setiap perubahan alur akan ikut mengubah halaman.

=== Solusi

Facade menyediakan satu kelas antarmuka yang menyederhanakan akses ke kumpulan kelas di belakangnya. Pada @gbr-facade, halaman hanya mengenal `LayananPemesanan`, sedangkan pekerjaan sebenarnya tetap dilakukan oleh kelas-kelas subsistem.

#diagram([Diagram kelas Facade pada proses pemesanan], 5.85, {
  kotak-uml(0, 0.15, 3.5, "HalamanPemesanan", operasi: ("+ tekanPesan()",))
  kotak-uml(5, 0, 4.6, "LayananPemesanan", stereo: "facade", operasi: ("+ pesan(stan, menu, item)",))
  garis((3.5, 0.85), (5, 0.85))
  kotak-uml(0, 3.7, 4.3, "LayananStok", operasi: ("+ kurangi(menu)", "+ kembalikan(menu)"))
  kotak-uml(4.85, 3.7, 4.3, "LayananPembayaran", operasi: ("+ bayarQris(total)",))
  kotak-uml(9.7, 3.7, 4.3, "PengelolaAntrean", operasi: ("+ ambilNomor(stan)",))
  garis((6, 1.77), (6, 2.7), (2.15, 2.7), (2.15, 3.7))
  garis((7.0, 1.77), (7.0, 3.7))
  garis((8.4, 1.77), (8.4, 2.7), (11.85, 2.7), (11.85, 3.7), putus: true)
}) <gbr-facade>

#block(breakable: false)[#kode([Kelas `LayananPemesanan` sebagai facade])[
```java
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
```
]]

Perhatikan bahwa stok dikembalikan ketika pembayaran gagal, dan nomor antrean baru diambil setelah pembayaran berhasil. Aturan tersebut kini berada di satu tempat. Pembayaran pada contoh ini dibuat langsung memberikan hasil, sedangkan pada sistem nyata konfirmasi QRIS diterima beberapa saat kemudian dari penyedia layanan.

=== Konsekuensi

Klien menjadi lebih sederhana dan tidak bergantung pada subsistem. Risikonya, facade dapat membengkak apabila semua fungsi sistem dimasukkan ke dalamnya. Karena itu, `LayananPemesanan` dibatasi pada urusan pemesanan, sementara pengelolaan menu dan laporan ditangani oleh kelas lain.

== Decorator

=== Masalah

Mahasiswa dapat menambahkan telur, keju, atau keduanya pada satu menu. Jika setiap kombinasi dibuat sebagai subkelas, jumlah kelas akan cepat bertambah. Tiga jenis pelengkap saja sudah menghasilkan delapan kemungkinan kombinasi, termasuk tanpa pelengkap, untuk setiap menu.

=== Solusi

Decorator menambahkan tanggung jawab kepada objek saat program berjalan dengan cara membungkusnya. Pembungkus memiliki antarmuka yang sama dengan objek yang dibungkus sehingga klien tidak perlu membedakan keduanya. Pada @gbr-decorator, `Tambahan` mewujudkan `ItemPesanan` sekaligus menyimpan rujukan ke sebuah `ItemPesanan`.

#diagram([Diagram kelas Decorator pada pelengkap menu], 7.95, {
  kotak-uml(4.6, 0, 4.2, "ItemPesanan", stereo: "interface", operasi: ("+ getNama(): String", "+ getHarga(): int"))
  kotak-uml(0.6, 3.1, 4.2, "Menu", atribut: ("− nama: String", "− harga: int", "− stok: int"), operasi: ("+ getNama(): String", "+ getHarga(): int"))
  kotak-uml(7.6, 3.1, 4.2, [_Tambahan_], atribut: ("# item: ItemPesanan",))
  kotak-uml(5.4, 5.95, 3.9, "TambahTelur", operasi: ("+ getNama(): String", "+ getHarga(): int"))
  kotak-uml(10.1, 5.95, 3.9, "TambahKeju", operasi: ("+ getNama(): String", "+ getHarga(): int"))
  // realisasi
  garis((2.7, 3.1), (2.7, 2.6), (5.8, 2.6), (5.8, 2.24), ujung: "segitiga", putus: true)
  garis((8.7, 3.1), (8.7, 2.6), (7.6, 2.6), (7.6, 2.24), ujung: "segitiga", putus: true)
  // agregasi
  garis((11.8, 3.6), (12.9, 3.6), (12.9, 1.0), (8.8, 1.0), pangkal: "belah")
  label-uml(9.0, 0.65, [1])
  label-uml(11.4, 0.65, [\+ item])
  // pewarisan
  garis((7.35, 5.95), (7.35, 5.3), (9.7, 5.3), (9.7, 4.65), ujung: "segitiga")
  garis((12.05, 5.95), (12.05, 5.3), (9.7, 5.3), (9.7, 4.65), ujung: "segitiga")
}) <gbr-decorator>

#kode([Antarmuka `ItemPesanan` dan kelas-kelas decorator])[
```java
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
```
]

Kelas `Menu` berperan sebagai objek dasar. Ungkapan `new TambahKeju(new TambahTelur(nasi))` membentuk rantai tiga objek. Ketika `getHarga()` dipanggil, permintaan diteruskan sampai ke `Menu`, lalu setiap pembungkus menambahkan harganya masing-masing. Untuk nasi goreng seharga Rp13.000, telur Rp4.000, dan keju Rp3.000, hasilnya adalah Rp20.000. Cara yang sama digunakan pada pustaka `java.io`, misalnya ketika `BufferedReader` membungkus `InputStreamReader` @tim.

=== Konsekuensi

Pelengkap baru cukup dibuat sebagai satu kelas dan dapat digabungkan dengan pelengkap lain. Sebagai gantinya, sistem memiliki banyak objek kecil yang mirip sehingga penelusuran kesalahan sedikit lebih sulit. Apabila pelengkap hanya berbeda nama dan harga, daftar pelengkap yang disimpan sebagai data sudah memadai. Decorator lebih tepat ketika setiap pelengkap mempunyai perilaku sendiri, misalnya potongan harga dengan syarat tertentu.

== Observer

=== Masalah

Ketika status pesanan berubah, ponsel mahasiswa dan layar antrean di stan harus ikut diperbarui. Jika kelas `Pesanan` memanggil setiap tampilan secara langsung, kelas tersebut harus diubah setiap kali ada tampilan baru.

=== Solusi

Observer menetapkan hubungan satu ke banyak. Saat keadaan subjek berubah, semua pengamat yang terdaftar diberi tahu secara otomatis. Subjek hanya mengenal antarmuka pengamat, bukan kelas konkretnya, seperti tampak pada @gbr-observer.

#diagram([Diagram kelas Observer pada status pesanan], 5.75, {
  kotak-uml(0, 0, 5.2, "Pesanan", atribut: ("− nomor: int", "− status: StatusPesanan"),
    operasi: ("+ tambahPengamat(p)", "+ hapusPengamat(p)", "+ setStatus(baru)", "− beriTahu()"))
  kotak-uml(8.4, 0.2, 5, "PengamatPesanan", stereo: "interface", operasi: ("+ perbarui(pesanan)",))
  garis((5.2, 1.1), (8.4, 1.1))
  label-uml(5.5, 0.72, [\- pengamat])
  label-uml(7.9, 0.72, [0..\*])
  kotak-uml(5.7, 4.2, 3.9, "NotifikasiMahasiswa", operasi: ("+ perbarui(pesanan)",))
  kotak-uml(10.1, 4.2, 3.9, "LayarAntrean", operasi: ("+ perbarui(pesanan)",))
  garis((7.65, 4.2), (7.65, 3.1), (10.9, 3.1), (10.9, 2.0), ujung: "segitiga", putus: true)
  garis((12.05, 4.2), (12.05, 3.1), (10.9, 3.1), (10.9, 2.0), ujung: "segitiga", putus: true)
}) <gbr-observer>

#kode([Bagian utama pola Observer])[
```java
interface PengamatPesanan {
    void perbarui(Pesanan pesanan);
}

// potongan kelas Pesanan (subjek)
void setStatus(StatusPesanan baru) {
    status = baru;
    beriTahu();
}

private void beriTahu() {
    for (PengamatPesanan p : pengamat) p.perbarui(this);
}

// salah satu pengamat konkret
class LayarAntrean implements PengamatPesanan {
    public void perbarui(Pesanan p) {
        if (p.getStatus() == StatusPesanan.SIAP) {
            System.out.println("[Layar]  Nomor " + p.getNomor()
                    + " silakan diambil");
        }
    }
}
```
]

`LayarAntrean` hanya bereaksi ketika status menjadi `SIAP`, sedangkan `NotifikasiMahasiswa` menampilkan setiap perubahan. Perbedaan ini tidak perlu diketahui oleh `Pesanan`.

=== Konsekuensi

Tampilan baru, misalnya dasbor penjual, dapat ditambahkan tanpa mengubah kelas `Pesanan`. Hal yang perlu diwaspadai adalah pengamat yang tidak pernah dihapus akan tetap menerima pemberitahuan dan menahan memori. Selain itu, urutan pemberitahuan sebaiknya tidak dijadikan andalan. Untuk aplikasi web, pengamat di sisi server masih memerlukan saluran seperti WebSocket agar pemberitahuan sampai ke peramban.

== Iterator

=== Masalah

Halaman menu hanya boleh menampilkan menu yang stoknya masih ada. Jika halaman menelusuri daftar secara langsung, halaman harus mengetahui bahwa menu disimpan dalam sebuah `List` dan mengulang pemeriksaan stok di setiap tempat yang membutuhkannya.

=== Solusi

Iterator menyediakan cara mengakses elemen suatu kumpulan secara berurutan tanpa membuka cara penyimpanannya. Aturan penelusuran dibungkus dalam kelas tersendiri. Java sudah menyediakan antarmuka `Iterator` dan `Iterable`, sehingga rancangan pada @gbr-iterator cukup mewujudkan keduanya.

#diagram([Diagram kelas Iterator pada daftar menu], 5.75, {
  kotak-uml(0.4, 0, 4.8, "Iterable<Menu>", stereo: "interface", operasi: ("+ iterator(): Iterator<Menu>",))
  kotak-uml(8.2, 0, 4.8, "Iterator<Menu>", stereo: "interface", operasi: ("+ hasNext(): boolean", "+ next(): Menu"))
  kotak-uml(0.4, 3.0, 4.8, "DaftarMenu", atribut: ("− isi: List<Menu>",), operasi: ("+ tambah(menu)", "+ iterator(): Iterator<Menu>"))
  kotak-uml(8.2, 3.0, 4.8, "IteratorMenuTersedia", atribut: ("− isi: List<Menu>", "− posisi: int"), operasi: ("+ hasNext(): boolean", "+ next(): Menu"))
  garis((2.8, 3.0), (2.8, 1.8), ujung: "segitiga", putus: true)
  garis((10.6, 3.0), (10.6, 2.24), ujung: "segitiga", putus: true)
  garis((5.2, 3.9), (8.2, 3.9), putus: true)
  label-uml(6.1, 3.55, [«create»])
}) <gbr-iterator>

#kode([Kelas `DaftarMenu` dan iteratornya])[
```java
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
```
]

Halaman cukup menulis `for (Menu m : daftar)`. Operasi `hasNext()` dan `next()` sepadan dengan `isDone()`, `increment()`, dan `getCurrentElement()` pada bentuk umum yang dijelaskan dalam materi kuliah @tim.

=== Konsekuensi

Cara penyimpanan dapat diganti tanpa mengubah halaman, dan urutan lain, misalnya dari harga termurah, dapat dibuat sebagai iterator baru. Untuk penelusuran biasa tanpa aturan khusus, iterator bawaan koleksi Java sudah cukup sehingga kelas sendiri tidak diperlukan. Perlu diingat pula bahwa mengubah isi koleksi ketika sedang ditelusuri dapat menimbulkan kesalahan.

== Kerja Sama Antarpola

Kelima pola saling melengkapi dalam satu alur. Iterator menampilkan menu, Decorator menyusun pesanan, Facade menjalankan pemesanan dan memanggil Singleton untuk memperoleh nomor, lalu Observer menyebarkan perubahan status. @kd-main menunjukkan program yang menggabungkan semuanya.

#kode([Program utama])[
```java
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
```
] <kd-main>

Program tersebut telah dikompilasi dan dijalankan. Keluarannya sebagai berikut.

```text
Nasi goreng Rp13000
Ayam geprek Rp15000
QRIS Rp20000 lunas
[Ponsel] Nasi goreng + telur + keju: DIPROSES
[Ponsel] Nasi goreng + telur + keju: SIAP
[Layar]  Nomor 1 silakan diambil
```

Mi ayam tidak tampil karena stoknya nol. Harga Rp20.000 berasal dari rantai decorator, sedangkan pemberitahuan untuk layar antrean hanya muncul sekali, yaitu saat pesanan siap. Pengujian tambahan juga memastikan stok kembali dan nomor antrean tidak terpakai ketika pembayaran gagal, serta 20 _thread_ yang masing-masing mengambil 1.000 nomor menghasilkan hitungan tepat 20.000.

== Manfaat dan Risiko Penggunaan Design Pattern

=== Manfaat

@tab-banding membandingkan bagian yang harus diubah ketika kebutuhan sistem kantin berkembang, tanpa dan dengan pola.

#tabel([Dampak perubahan kebutuhan pada rancangan], (1.1fr, 1.3fr, 1.3fr),
  ..kepala[Perubahan][Tanpa pola][Dengan pola],
  [Menambah pelengkap baru], [Menambah subkelas untuk setiap kombinasi], [Menambah satu kelas decorator],
  table.hline(stroke: 0.3pt),
  [Menambah dasbor penjual], [Mengubah kelas `Pesanan`], [Menambah satu kelas pengamat],
  table.hline(stroke: 0.3pt),
  [Mengubah urutan proses pemesanan], [Mengubah semua halaman yang memanggil layanan], [Mengubah kelas facade],
  table.hline(stroke: 0.3pt),
  [Menampilkan menu dengan urutan lain], [Mengubah perulangan di setiap halaman], [Menambah satu kelas iterator],
) <tab-banding>

Selain membatasi dampak perubahan, nama pola menjadi kosakata bersama. Kalimat "pemesanan memakai facade" sudah cukup untuk menyampaikan struktur rancangan kepada anggota tim lain.

Penelitian juga menunjukkan hasil yang searah, meskipun tidak sama untuk setiap pola. Kevin dan Kurniawan menerapkan lima pola pada sebuah _learning management system_ berbasis Laravel. Rata-rata _maintainability index_ naik dari 63,86 menjadi 69,45, tetapi sekitar 17 kelas baru ikut ditambahkan. Mediator dan Template Method memberikan keuntungan terbesar, sedangkan Singleton hanya menambah jumlah kelas @kevin. Ramadhani dkk. mengganti Chain of Responsibility dengan Observer pada sebuah aplikasi Android dan mendapati _code smell_ berkurang dari 15 menjadi 11 @ramadhani. Kedua penelitian tersebut masing-masing hanya menguji satu aplikasi sehingga hasilnya belum dapat digeneralisasi.

=== Risiko

_Design pattern_ bukan obat untuk segala masalah. Beberapa risiko yang perlu diperhatikan adalah sebagai berikut.

+ *Pemakaian yang dipaksakan.* Pola yang diterapkan hanya karena terlihat cocok dapat menghasilkan keputusan rancangan yang keliru @tim.
+ *Bertambahnya kelas dan lapisan.* Alur program menjadi lebih panjang untuk ditelusuri, terutama bagi anggota tim yang belum mengenal polanya.
+ *Biaya saat program berjalan.* Komposisi dan delegasi menambah jumlah objek serta pemanggilan operasi.

Risiko tersebut dapat dikurangi dengan selalu memulai dari masalah, membandingkan pola dengan solusi yang lebih sederhana, dan mencatat alasan setiap keputusan rancangan.

= Penutup

== Kesimpulan

+ _Design pattern_ adalah solusi umum bagi masalah perancangan yang berulang. Pola terdiri atas nama, masalah, solusi, dan konsekuensi, serta terbagi menjadi kelompok _creational_, _structural_, dan _behavioral_.
+ Pada sistem pemesanan kantin, Singleton menjaga nomor antrean, Facade menyederhanakan proses pemesanan, Decorator menyusun pelengkap menu, Observer menyebarkan perubahan status, dan Iterator menelusuri menu yang tersedia. Kelimanya dapat bekerja sama dalam satu alur program.
+ Manfaat utama pola adalah membatasi dampak perubahan dan menyediakan kosakata bersama. Risikonya adalah bertambahnya kerumitan apabila pola dipakai tanpa masalah yang jelas.

== Saran

Pengembang sebaiknya memahami masalah terlebih dahulu sebelum memilih pola, lalu memeriksa konsekuensinya. Untuk pengembangan sistem kantin selanjutnya, penyimpanan nomor antrean di basis data dan pemrosesan konfirmasi QRIS secara asinkron perlu dirancang lebih lanjut. Pola lain, seperti State untuk mengatur perpindahan status pesanan yang sah dan Strategy untuk pilihan cara pembayaran, juga layak dikaji.

// ============================================================
#heading(level: 1, numbering: none)[Daftar Pustaka]
#[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.5em, spacing: 0.9em)
  #bibliography(bytes("
gof:
  type: book
  title: '{Design Patterns: Elements of Reusable Object-Oriented Software}'
  author: ['Gamma, Erich', 'Helm, Richard', 'Johnson, Ralph', 'Vlissides, John']
  publisher: Addison-Wesley
  location: Reading, MA
  date: 1994
tim:
  type: misc
  title: '{Design Pattern [materi kuliah CAK2AAB3 Analisis dan Perancangan Perangkat Lunak, Fakultas Informatika, Universitas Telkom]}'
  author: { name: Tim Dosen RPL KK SE }
  date: 2024
kevin:
  type: article
  title: '{Analisis Pengaruh Design Pattern Terhadap Pemeliharaan Perangkat Lunak Learning Management System}'
  author: ['Kevin, Albertus', 'Kurniawan, Hans Christian']
  date: 2023
  page-range: 21-31
  serial-number: { doi: 10.61769/telematika.v18i1.543 }
  parent: { type: periodical, title: Jurnal Telematika, volume: 18, issue: 1 }
ramadhani:
  type: article
  title: '{Penerapan Desain Pattern Observer Pada Pengembangan Aplikasi Android (Studi Kasus: Aplikasi KataFilm)}'
  author: ['Ramadhani, Ilham Hadisyah', 'Suharso, Wildan', 'Rizki, Didih']
  date: 2024
  page-range: 1-10
  parent: { type: periodical, title: REPOSITOR, volume: 6, issue: 1 }
"), title: none, style: "ieee")
]

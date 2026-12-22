#let judul   = "Penggunaan Design Pattern pada Sistem Manajemen Pemesanan Kantin Kampus Berbasis Antrean Digital"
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
#show heading.where(level: 3): it => block(above: 0.75cm, below: 0.4cm, sticky: true,
  grid(columns: (1.25cm, 1fr), counter(heading).display(it.numbering), it.body))
#show heading.where(level: 4): it => block(above: 0.6cm, below: 0.35cm, sticky: true,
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
  block(sticky: true, below: 0.35cm, it.body)
  align(center, it.caption)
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
    block(width: 100%, height: if stereo == none { 0.6cm } else { 0.9cm }, fill: white, stroke: 0.7pt,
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

Penulis memanjatkan puji syukur ke hadirat Allah Swt. atas rahmat-Nya sehingga makalah yang berjudul "#judul" dapat diselesaikan. Makalah ini disusun untuk memenuhi tugas mata kuliah Analisis dan Perancangan Perangkat Lunak.

Makalah ini membahas konsep dan pengelompokan _design pattern_, penggunaan lima pola pada sistem pemesanan kantin, serta manfaat dan risiko penggunaannya. Setiap pola dijelaskan berdasarkan masalah, solusi, dan konsekuensinya.

Penulis mengucapkan terima kasih kepada dosen pengampu dan semua pihak yang telah membantu penyusunan makalah ini. Penulis mengharapkan kritik dan saran yang membangun untuk memperbaiki makalah ini.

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
  #outline(title: none, depth: 3, indent: 0.6cm)
]

// ============================================================
#pagebreak(weak: true)
#set page(numbering: "1")
#counter(page).update(1)

= Pendahuluan

== Latar Belakang

Perancangan perangkat lunak yang dapat dipakai ulang bukan pekerjaan yang mudah. Perancang harus menemukan pembagian masalah yang tepat dan menjaga rancangan tetap fleksibel serta modular. Oleh karena itu, rancangan yang baik sering kali baru diperoleh setelah beberapa kali percobaan @tim. Padahal, banyak masalah perancangan muncul secara berulang pada sistem yang berbeda. Sebagai contoh, dua sistem yang berbeda dapat membutuhkan satu objek pengelola tunggal atau mekanisme pemberitahuan ketika suatu data berubah.

Bidang rekayasa lain telah lama mengatasi masalah berulang tersebut dengan memakai ulang rancangan yang terbukti berhasil. Perancang mobil, misalnya, tidak memulai setiap rancangannya dari hukum fisika dasar @tim. Dalam rekayasa perangkat lunak, gagasan yang sama diwujudkan melalui _design pattern_ atau pola perancangan. Istilah ini dikenal luas setelah Gamma, Helm, Johnson, dan Vlissides, yang dijuluki _Gang of Four_ (GoF), membukukan 23 pola perancangan pada tahun 1994 @gof.

Meskipun demikian, pengembang tidak cukup hanya mengenal nama dan definisi sebuah pola. Pengembang juga harus mampu menentukan waktu yang tepat untuk menggunakan pola tersebut. Oleh karena itu, makalah ini membahas penggunaan _design pattern_ melalui satu studi kasus, yaitu Sistem Manajemen Pemesanan Kantin Kampus Berbasis Antrean Digital. Sistem ini dipilih karena melibatkan proses dan interaksi objek yang beragam, mulai dari pemilihan menu, pembayaran melalui QRIS, pemberian nomor antrean setiap stan, hingga pembaruan status pesanan.

== Rumusan Masalah

#block(sticky: true)[#par[Berdasarkan latar belakang tersebut, rumusan masalah dalam makalah ini adalah sebagai berikut.]]

+ Bagaimana konsep dan pengelompokan _design pattern_ dalam perancangan perangkat lunak?
+ Bagaimana penggunaan pola Singleton, Facade, Decorator, Observer, dan Iterator pada sistem pemesanan kantin?
+ Bagaimana pengaruh penggunaan _design pattern_ terhadap perancangan perangkat lunak ditinjau dari manfaat dan risikonya?

== Tujuan

Berdasarkan rumusan masalah tersebut, tujuan penulisan makalah ini adalah sebagai berikut.

+ Menjelaskan konsep dan pengelompokan _design pattern_ dalam perancangan perangkat lunak.
+ Menjelaskan penggunaan pola Singleton, Facade, Decorator, Observer, dan Iterator pada sistem pemesanan kantin melalui diagram kelas dan contoh kode.
+ Menjelaskan pengaruh penggunaan _design pattern_ terhadap perancangan perangkat lunak ditinjau dari manfaat dan risikonya.

== Batasan Pembahasan

Makalah ini membatasi pembahasan pada lima pola yang mewakili ketiga kelompok GoF. Contoh kode ditulis dalam bahasa Java dan disederhanakan agar struktur setiap pola terlihat jelas. Contoh tersebut tidak mencakup antarmuka pengguna, basis data, dan hubungan dengan penyedia layanan QRIS.

= Landasan Teori

== Pengertian Design Pattern

_Design pattern_ adalah solusi umum bagi masalah perancangan yang berulang. Sebuah pola mengabstraksikan struktur rancangan, yaitu kelas atau objek beserta ketergantungan dan interaksinya. Struktur tersebut kemudian diberi nama yang jelas agar mudah dikenali @tim.

== Unsur Design Pattern

Sebuah pola memiliki empat unsur pokok sebagai berikut @gof.

+ *Nama* berfungsi sebagai kosakata bersama antarperancang.
+ *Masalah* menerangkan keadaan yang membutuhkan pola tersebut.
+ *Solusi* menggambarkan susunan kelas dan objek beserta tanggung jawabnya.
+ *Konsekuensi* memuat hasil, keuntungan, dan kerugian penggunaan pola.

== Prinsip Dasar Design Pattern

Sebagian besar pola GoF didasarkan pada tiga prinsip berikut @gof.

+ *Pemrograman terhadap antarmuka.* Klien hanya perlu mengetahui operasi yang tersedia. Dengan demikian, pengembang dapat mengganti kelas konkret tanpa mengubah klien.
+ *Pengutamaan komposisi daripada pewarisan.* Pewarisan membuka rincian kelas induk kepada kelas turunan (_white-box reuse_). Sebaliknya, komposisi hanya bergantung pada antarmuka (_black-box reuse_) sehingga susunan objek dapat diubah saat program berjalan.
+ *Delegasi.* Sebuah objek meneruskan pekerjaan kepada objek lain. Prinsip ini membuat rancangan lebih fleksibel, tetapi alur program dapat menjadi lebih sulit dibaca.

= Pembahasan

== Konsep dan Pengelompokan Design Pattern

=== Konsep Design Pattern dalam Perancangan

_Design pattern_ menekankan pemakaian ulang gagasan penyelesaian masalah, bukan pemakaian ulang kode. Oleh karena itu, sebuah pola tidak terikat pada bahasa pemrograman tertentu. Pengembang tetap harus menyesuaikan pola tersebut dengan konteks aplikasinya @tim.

Pola terdapat pada beberapa tingkat pengembangan. Tingkat kode memiliki _idiom_, sedangkan tingkat sistem memiliki gaya arsitektur, seperti _client/server_ dan _layers_. _Design pattern_ berada di antara kedua tingkat tersebut, yaitu pada tingkat subsistem @tim.

Berdasarkan unsur pokoknya, penggunaan pola dilakukan melalui tiga langkah. Perancang mula-mula mengenali masalah, kemudian menerapkan solusi yang sesuai, dan akhirnya menilai konsekuensinya. Makalah ini menggunakan urutan tersebut untuk membahas setiap pola pada subbab 3.2.

=== Pengelompokan Design Pattern

GoF mengelompokkan pola berdasarkan tujuan dan cakupannya @gof. Berdasarkan tujuannya, pola terbagi menjadi tiga kelompok sebagai berikut.

- *Pola _creational_* mengatur cara pembuatan objek sehingga sistem tidak bergantung pada kelas konkret tertentu.
- *Pola _structural_* mengatur cara penyusunan kelas dan objek menjadi struktur yang lebih besar.
- *Pola _behavioral_* mengatur pembagian tanggung jawab dan komunikasi antarobjek.

Berdasarkan cakupannya, pola terbagi menjadi pola kelas dan pola objek. Pola kelas menggunakan pewarisan yang ditetapkan saat kompilasi, sedangkan pola objek menggunakan hubungan antarobjek yang dapat berubah saat program berjalan. Pengelompokan ke-23 pola tersebut disajikan pada @tab-gof.

#tabel([Pengelompokan 23 pola GoF @gof], (1.9cm, 1fr, 1fr, 1.25fr),
  ..kepala[Cakupan][Creational][Structural][Behavioral],
  [Kelas], [Factory Method], [Adapter (kelas)], [Interpreter\ Template Method],
  table.hline(stroke: 0.3pt),
  [Objek], [Abstract Factory\ Builder\ Prototype\ *Singleton*],
  [Adapter (objek)\ Bridge\ Composite\ *Decorator*\ *Facade*\ Flyweight\ Proxy],
  [Chain of Responsibility\ Command\ *Iterator*\ Mediator\ Memento\ *Observer*\ State\ Strategy\ Visitor],
) <tab-gof>

Pola yang dicetak tebal pada @tab-gof merupakan pola yang digunakan dalam makalah ini. Singleton mewakili kelompok _creational_. Facade dan Decorator mewakili kelompok _structural_. Observer dan Iterator mewakili kelompok _behavioral_.

== Penggunaan Design Pattern pada Sistem Pemesanan Kantin

=== Gambaran Kasus dan Pemilihan Pola

Pada sistem pemesanan kantin, mahasiswa memilih menu yang tersedia, menambahkan pelengkap, dan membayar pesanan melalui QRIS. Setelah pembayaran berhasil, sistem memberikan nomor antrean sesuai dengan stan yang dipilih. Penjual kemudian memperbarui status pesanan, dan mahasiswa mengambil makanan setelah pesanan siap.

Alur tersebut menimbulkan lima masalah perancangan. Setiap masalah diselesaikan dengan satu pola yang sesuai. Hubungan antara masalah dan pola disajikan pada @tab-peta.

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

=== Penggunaan Pola Singleton

==== Masalah

Sistem menghitung nomor antrean untuk setiap stan. Jika dua bagian program membuat objek penghitung yang berbeda, kedua objek tersebut dapat menghasilkan nomor yang sama. Variabel global dapat diakses dari seluruh bagian program, tetapi penggunaannya melanggar prinsip enkapsulasi.

==== Solusi

Pola Singleton memastikan bahwa sebuah kelas hanya memiliki satu instansi. Pola ini juga menyediakan satu titik akses menuju instansi tersebut. Kelas `PengelolaAntrean` menerapkan pola ini melalui konstruktor privat, atribut statis, dan operasi statis. Struktur kelas tersebut disajikan pada @gbr-singleton. Tanda garis bawah pada gambar menunjukkan anggota yang bersifat statis.

#diagram([Diagram kelas Singleton pada pengelola antrean], 3.1, {
  kotak-uml(0.6, 0.55, 3.6, "LayananPemesanan", operasi: ("+ pesan(stan, menu, item)",))
  kotak-uml(7.2, 0, 6.2, "PengelolaAntrean",
    atribut: (underline[− instansi: PengelolaAntrean], [− nomorTerakhir: Map]),
    operasi: ([− PengelolaAntrean()], underline("+ getInstansi(): PengelolaAntrean"), "+ ambilNomor(stan: String): int"))
  garis((4.2, 1.3), (7.2, 1.3), putus: true)
  label-uml(5.2, 0.98, [«use»])
}) <gbr-singleton>



#kode([Kelas PengelolaAntrean])[#image("assets/image.png", width : 100%)
]

Kata kunci `synchronized` mencegah dua _thread_ membaca nomor terakhir yang sama secara bersamaan. Pengamanan ini diperlukan karena beberapa mahasiswa dapat memesan pada waktu yang sama.

==== Konsekuensi

Pola Singleton mengendalikan pembuatan objek tanpa menambah variabel global. Akan tetapi, ketunggalan instansi hanya berlaku dalam satu proses aplikasi. Jika sistem dijalankan pada beberapa server, setiap server akan memiliki instansinya sendiri sehingga nomor ganda dapat muncul. Dalam kondisi tersebut, basis data lebih tepat digunakan untuk menjaga nomor antrean.

=== Penggunaan Pola Facade

==== Masalah

Satu proses pemesanan terdiri atas beberapa langkah, yaitu pengurangan stok, pembayaran, dan pengambilan nomor antrean. Jika halaman pemesanan memanggil setiap layanan secara langsung, halaman tersebut harus mengetahui urutan langkah dan cara pembatalannya. Akibatnya, setiap perubahan alur pemesanan akan mengubah halaman tersebut.

==== Solusi

Pola Facade menyediakan satu kelas yang menyederhanakan akses menuju beberapa kelas lain. Halaman pemesanan hanya mengenal kelas `LayananPemesanan`. Kelas tersebut kemudian meneruskan pekerjaan kepada kelas-kelas subsistem. Struktur kelas pada pola ini disajikan pada @gbr-facade.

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

#kode([Kelas LayananPemesanan sebagai facade])[#image("assets/image-1.png")]

Kelas LayananPemesanan mengembalikan stok ketika pembayaran gagal. Kelas ini juga mengambil nomor antrean hanya setelah pembayaran berhasil. Contoh kode tersebut menganggap hasil pembayaran diterima secara langsung. Pada sistem nyata, penyedia layanan QRIS mengirimkan konfirmasi pembayaran beberapa saat kemudian.

==== Konsekuensi

Pola Facade menyederhanakan klien dan mengurangi ketergantungannya pada subsistem. Akan tetapi, kelas _facade_ dapat menjadi terlalu besar apabila menampung semua fungsi sistem. Oleh karena itu, kelas LayananPemesanan hanya menangani proses pemesanan.

=== Penggunaan Pola Decorator

==== Masalah

Mahasiswa dapat menambahkan telur, keju, atau keduanya pada satu menu. Jika setiap kombinasi dibuat sebagai subkelas, jumlah kelas akan meningkat dengan cepat. Sebagai contoh, tiga jenis pelengkap menghasilkan delapan kemungkinan kombinasi untuk setiap menu, termasuk menu tanpa pelengkap.

==== Solusi

Pola Decorator menambahkan tanggung jawab kepada sebuah objek dengan cara membungkus objek tersebut. Objek pembungkus dan objek yang dibungkus memiliki antarmuka yang sama. Oleh karena itu, klien dapat memperlakukan kedua objek dengan cara yang sama. Struktur kelas pada pola ini disajikan pada @gbr-decorator. Kelas Tambahan mengimplementasikan antarmuka ItemPesanan dan menyimpan rujukan ke objek `ItemPesanan` lain.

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

#kode([Antarmuka ItemPesanan dan kelas-kelas decorator])[#image("assets/image-2.png")
]

Kelas `Menu` berperan sebagai objek dasar. Ungkapan new TambahKeju(new TambahTelur(nasi)) membentuk rantai yang terdiri atas tiga objek. Operasi getHarga() meneruskan permintaan hingga ke objek Menu, kemudian setiap pembungkus menambahkan harganya. Dengan demikian, nasi goreng seharga Rp13.000 dengan telur seharga Rp4.000 dan keju seharga Rp3.000 menghasilkan harga total Rp20.000. Pustaka java.io juga menerapkan pola ini ketika BufferedReader membungkus InputStreamReader @tim.

==== Konsekuensi

Pola Decorator memungkinkan penambahan pelengkap baru melalui satu kelas. Akan tetapi, pola ini menghasilkan banyak objek kecil yang serupa sehingga penelusuran kesalahan menjadi lebih sulit. Jika pelengkap hanya berbeda nama dan harga, daftar pelengkap dalam bentuk data sudah memadai. Pola Decorator lebih sesuai apabila setiap pelengkap memiliki perilaku yang berbeda.

=== Penggunaan Pola Observer

==== Masalah

Sistem harus memperbarui ponsel mahasiswa dan layar antrean ketika status pesanan berubah. Jika kelas `Pesanan` memanggil setiap tampilan secara langsung, pengembang harus mengubah kelas tersebut setiap kali tampilan baru ditambahkan.

==== Solusi

Pola Observer menetapkan hubungan satu ke banyak antara subjek dan pengamat. Subjek memberi tahu semua pengamat yang terdaftar ketika keadaannya berubah. Subjek hanya mengenal antarmuka pengamat dan tidak mengenal kelas konkretnya. Struktur kelas pada pola ini disajikan pada @gbr-observer.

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

#kode([Bagian utama pola Observer])[#image("assets/image-3.png")
]

Kelas LayarAntrean hanya menampilkan pemberitahuan ketika status pesanan menjadi SIAP. Sementara itu, kelas NotifikasiMahasiswa menampilkan setiap perubahan status. Kelas Pesanan tidak perlu mengetahui perbedaan perilaku tersebut.

==== Konsekuensi

Pola Observer memungkinkan penambahan tampilan baru tanpa mengubah kelas Pesanan. Akan tetapi, pengamat yang tidak dihapus akan terus menerima pemberitahuan dan menggunakan memori. Pada aplikasi web, sistem juga memerlukan saluran komunikasi, seperti WebSocket, untuk mengirimkan pemberitahuan ke peramban.

=== Penggunaan Pola Iterator

==== Masalah

Halaman menu hanya boleh menampilkan menu yang masih tersedia. Jika halaman tersebut menelusuri daftar menu secara langsung, halaman harus mengetahui cara penyimpanan menu. Halaman tersebut juga harus mengulang pemeriksaan stok pada setiap penelusuran.

==== Solusi

Pola Iterator menyediakan cara untuk mengakses elemen suatu kumpulan secara berurutan tanpa memperlihatkan cara penyimpanannya. Aturan penelusuran ditempatkan dalam kelas tersendiri. Bahasa Java telah menyediakan antarmuka Iterator dan Iterable untuk menerapkan pola ini. Struktur kelas pada pola ini disajikan pada @gbr-iterator.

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

#kode([Kelas DaftarMenu dan iteratornya])[#image("assets/image-4.png")
]

Halaman menu dapat menelusuri daftar melalui perulangan for (Menu m : daftar). Operasi hasNext() dan next() sepadan dengan operasi isDone(), increment(), dan getCurrentElement() pada bentuk umum pola Iterator @tim.

==== Konsekuensi

Pola Iterator memungkinkan perubahan cara penyimpanan tanpa mengubah halaman menu. Pengembang juga dapat menambahkan urutan penelusuran lain melalui kelas iterator baru. Akan tetapi, perubahan isi kumpulan selama penelusuran dapat menimbulkan kesalahan. Untuk penelusuran tanpa aturan khusus, iterator bawaan Java sudah memadai.

=== Penerapan Kelima Pola dalam Satu Program

Kelima pola tersebut saling melengkapi dalam satu alur pemesanan. Iterator menampilkan menu yang tersedia, dan Decorator menyusun pesanan. Facade menjalankan proses pemesanan dan memanggil Singleton untuk memperoleh nomor antrean. Setelah itu, Observer menyebarkan perubahan status pesanan. Program yang menggabungkan kelima pola tersebut disajikan pada @kd-main.

#kode([Program utama])[#image("assets/image-5.png")
] <kd-main>

Program tersebut menghasilkan keluaran sebagai berikut.
   
#align(center,image("assets/image-6.png",width: 70%))

Menu mi ayam tidak ditampilkan karena stoknya kosong. Harga Rp20.000 diperoleh dari rantai objek pada pola Decorator. Layar antrean hanya menampilkan satu pemberitahuan, yaitu ketika pesanan siap diambil. Hasil tersebut menunjukkan bahwa kelima pola dapat bekerja sama dalam satu program.

== Pengaruh Penggunaan Design Pattern

=== Manfaat Penggunaan Design Pattern

Penggunaan _design pattern_ membatasi dampak perubahan kebutuhan terhadap rancangan. Perbandingan antara rancangan tanpa pola dan rancangan dengan pola pada sistem kantin disajikan pada @tab-banding.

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

_Design pattern_ juga menyediakan kosakata bersama bagi pengembang. Sebagai contoh, istilah _facade_ sudah cukup untuk menyampaikan struktur rancangan kepada anggota tim lain.

Beberapa penelitian mendukung manfaat tersebut. Kevin dan Kurniawan menerapkan lima pola pada sebuah _learning management system_ berbasis Laravel. Rata-rata _maintainability index_ sistem tersebut meningkat dari 63,86 menjadi 69,45, tetapi sekitar 17 kelas baru juga ditambahkan. Pola Mediator dan Template Method memberikan keuntungan terbesar, sedangkan pola Singleton hanya menambah jumlah kelas @kevin. Sementara itu, Ramadhani dkk. mengganti pola Chain of Responsibility dengan pola Observer pada sebuah aplikasi Android. Penggantian tersebut mengurangi jumlah _code smell_ dari 15 menjadi 11 @ramadhani. Setiap penelitian tersebut hanya menguji satu aplikasi sehingga hasilnya belum dapat digeneralisasi.

=== Risiko Penggunaan Design Pattern

Penggunaan _design pattern_ memiliki tiga risiko sebagai berikut.

+ *Penggunaan pola yang tidak sesuai.* Penerapan pola tanpa pertimbangan yang matang dapat menghasilkan keputusan rancangan yang keliru @tim.
+ *Peningkatan kerumitan.* Pola menambah jumlah kelas dan lapisan sehingga alur program menjadi lebih sulit ditelusuri.
+ *Penurunan efisiensi.* Komposisi dan delegasi menambah jumlah objek serta pemanggilan operasi saat program berjalan.

Perancang dapat mengurangi risiko tersebut dengan memahami masalah dan membandingkan pola dengan solusi yang lebih sederhana.

= Penutup

== Kesimpulan

Berdasarkan pembahasan tersebut, kesimpulan makalah ini adalah sebagai berikut.

+ _Design pattern_ merupakan solusi umum bagi masalah perancangan yang berulang. Solusi tersebut menekankan pemakaian ulang gagasan, bukan kode. Berdasarkan tujuannya, GoF mengelompokkan 23 pola menjadi pola _creational_, _structural_, dan _behavioral_. Berdasarkan cakupannya, pola terbagi menjadi pola kelas dan pola objek.
+ Kelima pola digunakan untuk menyelesaikan masalah yang berbeda pada sistem pemesanan kantin. Singleton menjaga nomor antrean, Facade menyederhanakan proses pemesanan, Decorator menyusun pelengkap menu, Observer menyebarkan perubahan status, dan Iterator menelusuri menu yang tersedia.
+ Penggunaan _design pattern_ memberikan manfaat dan risiko bagi perancangan perangkat lunak. Manfaatnya adalah pembatasan dampak perubahan dan penyediaan kosakata bersama. Risikonya adalah penggunaan pola yang tidak sesuai, peningkatan kerumitan, dan penurunan efisiensi.

== Saran

Pengembang sebaiknya memahami masalah dan konsekuensi setiap pola sebelum menggunakannya. Pengembangan sistem kantin selanjutnya dapat mencakup penyimpanan nomor antrean dalam basis data dan pemrosesan konfirmasi QRIS secara asinkron. Penelitian selanjutnya juga dapat mengkaji pola lain, seperti State untuk pengaturan status pesanan dan Strategy untuk pemilihan cara pembayaran.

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

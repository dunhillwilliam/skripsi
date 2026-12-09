#import "@preview/jilid:0.2.0": appendix, frontmatter, jilid, signature, signatures

#show: jilid.with(
  title: [Pengenalan Gestur Dinamis BISINDO Varietas Solo Menggunakan Conv1D–BiGRU dengan Temporal Attention pada Perangkat Android],
  kind: [Proposal Skripsi],
  students: (
    (name: "Dunhill William Putra", id: "L0123045"),
  ),
  lecturers: (
    (name: "Dr. Umi Salamah, S.Si., M.Kom.", id: [197002171997022001]),
  ),
  program: "Program Studi S1 Informatika",
  faculty: "Fakultas Teknologi Informasi dan Sains Data",
  university: "Universitas Sebelas Maret",
  year: "Surakarta\n2026",
  logo: image("uns.png"),
  lang: "id",
  paper: "a4",
  margin: (top: 4cm, bottom: 3cm, left: 4cm, right: 3cm),
  cover: (
    kind-pos: "top",
    student-id-pos: "below",
    logo-width: 4.5cm,
    title: (size: 14pt, weight: "bold", upper: true),
    kind: (size: 12pt, weight: "bold", upper: false),
    student-name: (size: 14pt, weight: "bold", upper: true),
    id: (size: 12pt, weight: "bold"),
    institution: (size: 12pt, weight: "bold", upper: true),
    institution-order: ("program", "faculty", "university", "year"),
  ),
  typography: (
    font-family: "Times New Roman",
    font-size: 12pt,
    caption-size: 12pt,
    table-size: 10pt,
    caption: it => [#it.supplement #it.number #it.body],
  ),
  paragraph: (
    justify: true,
    indent: 1.5cm,
    leading: 0.85em,
    spacing: 1.3em,
  ),
  numbering: (
    front: "i",
    position: "top",
    chapter: "I",
    heading: "1.1",
  ),
  labels: (
    lecturer: "Dosen Pembimbing :",
    students: "Disusun Oleh :",
  ),
  bibliography: bibliography("refs.bib", style: "harvard-uns.csl"),
)

#set figure(placement: auto)
#show heading.where(level: 2): it => block(sticky: true, it)

#frontmatter(title: [Persetujuan])[
  #align(center)[
    #set par(first-line-indent: 0pt)
    Proposal Skripsi Mahasiswa:\
    *DUNHILL WILLIAM PUTRA*\
    NIM L0123045

    #v(1em)
    Dengan judul

    #v(0.5em)
    *PENGENALAN GESTUR DINAMIS BISINDO VARIETAS SOLO MENGGUNAKAN CONV1D–BIGRU DENGAN TEMPORAL ATTENTION PADA PERANGKAT ANDROID*


    #v(1.5em)
    Persetujuan Pembimbing

    #v(3.5em)
    *Dr. Umi Salamah, S.Si., M.Kom.*\
    NIP 197002171997022001
  ]
]

= Pendahuluan
== Latar Belakang
Akses komunikasi yang setara merupakan hak dasar sekaligus syarat penting bagi partisipasi penuh komunitas Tuli dalam kehidupan sosial, pendidikan, dan pekerjaan @betri2026. Di Indonesia, komunitas Tuli menggunakan Bahasa Isyarat Indonesia (BISINDO) sebagai bahasa alami yang memadukan gerakan tangan, arah telapak, posisi tubuh, dan ekspresi wajah @mahaputra2026. Meskipun Sistem Isyarat Bahasa Indonesia (SIBI) diajarkan di sekolah formal, tata bahasanya yang mengikuti struktur bahasa lisan dinilai kurang alami sehingga mayoritas penyandang Tuli lebih memilih BISINDO dalam interaksi sehari-hari @ahwani2024. Namun, rendahnya pemahaman masyarakat umum terhadap BISINDO dan terbatasnya alat bantu komunikasi mandiri menimbulkan kesenjangan interaksi di ruang publik @sutjiadi2023.

Kemajuan _Computer Vision_ (CV) dan _Deep Learning_ (DL) membuka peluang pengembangan sistem pengenalan bahasa isyarat (_Sign Language Recognition_ / SLR) sebagai jembatan komunikasi digital @rimbawa2025. Namun, penelitian SLR di Indonesia masih menghadapi kendala keseimbangan antara akurasi dan kepraktisan penerapan. Model berbasis citra video langsung seperti CNN 2D/3D @sulistianingsih2025 maupun detektor objek YOLO @swasono2025 membutuhkan daya komputasi dan memori yang besar serta sensitif terhadap perubahan pencahayaan dan latar belakang yang ramai @pramasaa2025. Di sisi lain, sistem berbasis server @putra2025 menuntut perangkat komputer berspesifikasi tinggi yang sulit diterapkan untuk penggunaan pribadi sehari-hari.

Agar dapat dimanfaatkan secara luas, sistem pengenalan bahasa isyarat idealnya dijalankan langsung pada perangkat seluler seperti ponsel pintar Android @sutjiadi2023. Pemrosesan mandiri di perangkat tanpa bergantung pada server eksternal menjaga privasi pengguna karena video tidak dikirim ke luar perangkat, menghilangkan keterlambatan jaringan internet yang sering berfluktuasi @mahaputra2026, serta tetap berfungsi di area dengan koneksi terbatas. Meski demikian, keterbatasan daya komputasi dan memori prosesor seluler (ARM) menuntut rancangan model yang efisien agar waktu prediksi tetap berada di bawah 100 ms dan respons sistem secara waktu nyata (_real-time_) @darmayunata2026.

Pendekatan ekstraksi titik koordinat tubuh dan tangan melalui MediaPipe Holistic @ahwani2024 menyederhanakan data masukan dengan mengabaikan informasi warna piksel serta latar belakang yang tidak diperlukan, sehingga menghasilkan data deret waktu yang ringan dan tahan terhadap variasi cahaya @lemmuela2025. Kendati demikian, pemodelan rangkaian koordinat gerakan tetap memerlukan arsitektur yang tepat. Model rekuren tunggal searah seperti LSTM atau GRU @maheswara2024 cenderung mengalami peningkatan waktu komputasi pada urutan frame yang panjang dan hanya membaca konteks dari masa lalu ke masa depan, sedangkan model berbasis graf (GCN) dan Transformer memiliki jumlah parameter yang terlalu besar untuk dijalankan pada perangkat seluler @sebastian2025. Untuk mengatasi keterbatasan tersebut, penelitian terkini menunjukkan bahwa penggunaan lapisan konvolusi satu dimensi (Conv1D) pada data *landmark* MediaPipe mampu mengekstrak pola gerakan lokal secara ringan dan efisien untuk perangkat bergerak @abdallah2023, serta terbukti melalui studi ablasi mampu mengefisienkan representasi temporal sebelum masuk ke lapisan rekuren @he2025. Selanjutnya, perbandingan langsung pada skema pengujian lintas subjek menunjukkan bahwa Bidirectional GRU (BiGRU) secara konsisten mengungguli GRU searah (98,02% berbanding 97,66% pada skema _Leave-One-Subject-Out_) karena menangkap konteks gerakan dari dua arah sekaligus @mekruksavanich2025, sementara tetap lebih hemat parameter dan waktu inferensi dibandingkan BiLSTM pada aplikasi bahasa isyarat waktu nyata @nguyen2024. Selain itu, berbagai studi ablasi membuktikan bahwa penambahan mekanisme _Temporal Attention_ berkontribusi signifikan terhadap peningkatan akurasi—hingga 2,28% pada kombinasi konvolusi temporal dan BiGRU @he2025 serta lonjakan skor terjemahan dari 37,52 menjadi 45,63 pada BiGRU @nguyen2024—karena mampu memusatkan bobot pada _frame_ kunci yang paling menentukan makna gestur @miah2024.

Selain kendala efisiensi komputasi, penelitian SLR di Indonesia juga menghadapi ketimpangan cakupan bahasa. BISINDO memiliki keragaman kosakata dan gaya isyarat antarwilayah, salah satunya varietas Solo (Surakarta) yang aktif digunakan di Jawa Tengah. Selama ini, kajian SLR lebih banyak berfokus pada abjad statis nasional atau data publik varietas Jakarta @sutjiadi2023, sedangkan himpunan data terstandar untuk BISINDO varietas Solo belum tersedia. Penggunaan model dari varietas lain atau abjad statis berisiko menurunkan akurasi akibat perbedaan pola isyarat antarwilayah sekaligus mengabaikan kekhasan komunikasi komunitas Tuli setempat.

Menjawab tantangan tersebut, penelitian ini mengembangkan dan mengevaluasi implementasi model pengenalan gestur dinamis BISINDO varietas Solo pada perangkat Android. Penelitian ini mengusulkan arsitektur gabungan dua lapisan Conv1D, Bidirectional GRU (BiGRU), dan mekanisme _Temporal Attention_. Lapisan Conv1D bertingkat mengekstrak pola gerakan lokal sekaligus memperpendek panjang urutan frame untuk memangkas beban perhitungan BiGRU @abdallah2023 @he2025, sementara _Temporal Attention_ memusatkan bobot pada frame inti yang paling menentukan makna gestur @he2025 @miah2024. Model selanjutnya dioptimasi dan dikonversi ke format TensorFlow Lite (TFLite) untuk menguji keseimbangan antara akurasi, ukuran model, dan kecepatan prediksi melalui pengujian silang antarperaga.

== Rumusan Masalah
Penelitian ini merumuskan tiga permasalahan utama dalam pengembangan sistem pengenalan bahasa isyarat berbasis perangkat seluler. Pertama, bagaimana merancang dan membangun himpunan data BISINDO varietas Solo yang terstandar untuk 20 kelas gestur dinamis dasar berdasarkan rekaman video multiperaga. Kedua, bagaimana kinerja arsitektur gabungan Conv1D–BiGRU dengan _Temporal Attention_ berbasis fitur koordinat MediaPipe Holistic dalam mengenali gestur tersebut pada skenario pengujian antarperaga yang belum pernah dilihat saat pelatihan. Ketiga, sejauh mana teknik optimasi dan kuantisasi TensorFlow Lite mampu mempertahankan akurasi model sekaligus menekan ukuran berkas dan waktu prediksi hingga di bawah 100 ms pada perangkat Android.

== Batasan Masalah
Ruang lingkup penelitian ini dibatasi pada pengenalan 20 kelas gestur kata dinamis terisolasi dalam BISINDO varietas Solo yang mengacu pada materi dasar level 1 PUSBISINDO, sehingga belum mencakup pengenalan kalimat isyarat kontinu. Data mentah yang digunakan dibatasi pada 500 klip video yang direkam dari lima peraga dengan masing-masing lima pengulangan per kelas. Implementasi dan pengujian sistem pada perangkat bergerak difokuskan pada platform Android dalam kondisi pencahayaan yang memadai.

== Tujuan Penelitian
Penelitian ini bertujuan membangun himpunan data BISINDO varietas Solo terstandar untuk 20 kelas gestur dinamis sebagai sumber terbuka bagi riset pengenalan bahasa isyarat regional. Selain itu, penelitian ini merancang, melatih, dan menganalisis kinerja arsitektur gabungan Conv1D–BiGRU dengan _Temporal Attention_ dalam mengklasifikasikan gerakan isyarat secara lintas peraga. Pada tahap penerapan, penelitian ini mengevaluasi pengaruh konversi dan kuantisasi model TensorFlow Lite terhadap keseimbangan akurasi, ukuran berkas, dan waktu prediksi pada perangkat Android guna membuktikan kelayakan pemrosesan langsung pada perangkat bergerak.

== Manfaat Penelitian
Secara teoretis dan akademis, penelitian ini memperluas kajian komputasi pengenalan bahasa isyarat ke varietas regional BISINDO Solo yang belum banyak terpetakan sekaligus memberikan bukti empiris mengenai efektivitas arsitektur Conv1D–BiGRU dengan _Temporal Attention_ pada fitur koordinat tubuh yang ringkas. Secara praktis, penelitian ini menghasilkan model teroptimasi yang siap dijalankan langsung pada perangkat Android dengan waktu prediksi di bawah 100 ms tanpa ketergantungan pada server eksternal. Dengan demikian, hasil penelitian ini meletakkan dasar teknologi bantu bahasa isyarat yang privat, mudah dibawa, dan terjangkau untuk mendukung komunikasi inklusif bagi komunitas Tuli maupun masyarakat umum.

// == Sistematika Penulisan
// Laporan penelitian ini disusun dalam tiga bab utama untuk tahap usulan penelitian. Bab I Pendahuluan menguraikan latar belakang masalah, rumusan masalah, batasan masalah, tujuan penelitian, manfaat penelitian, serta sistematika penulisan. Bab II Tinjauan Pustaka membahas landasan teori yang meliputi konsep bahasa isyarat, ekstraksi _landmark_ MediaPipe Holistic, arsitektur RNN/LSTM/GRU, Conv1D, mekanisme _Temporal Attention_, optimasi TensorFlow Lite, metrik evaluasi, penelitian terkait, serta kerangka pemikiran. Bab III Metode Penelitian menjelaskan rancangan dataset, prapemrosesan data, arsitektur model, penyetelan _hyperparameter_, skema pelatihan dan pengujian lintas peraga, evaluasi model, implementasi pada perangkat Android, serta jadwal pelaksanaan penelitian.
//
= Tinjauan Pustaka
// == Landasan Teori
== Komunikasi, Disabilitas Dengar, dan Bahasa Isyarat
Bagi komunitas Tuli dan individu dengan disabilitas dengar, komunikasi lisan berbasis suara menjadi hambatan utama saat berinteraksi dengan masyarakat umum, yang berisiko memicu keterasingan sosial serta terbatasnya akses pendidikan dan lapangan kerja @betri2026 @rimbawa2025 @sutjiadi2023. Sebagai bahasa alami, bahasa isyarat memanfaatkan komunikasi visual-spasial melalui gerakan tangan, posisi jari, ekspresi wajah, dan postur tubuh @rimbawa2025. Di Indonesia, terdapat dua sistem isyarat utama yang dikenal luas, yaitu Sistem Isyarat Bahasa Indonesia (SIBI) dan Bahasa Isyarat Indonesia (BISINDO) @ahwani2024, dengan perbandingan karakteristik yang dirangkum pada @tbl-sibi-bisindo.

#figure(
  placement: none,
  table(
    columns: (auto, auto, auto),
    inset: 1em,
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    fill: (x, y) => if y > 0 and calc.rem(y, 2) == 0 { rgb("#efefef") },
    align: left,
    table.header([Aspek], [SIBI], [BISINDO]),
    [Asal], [Buatan pemerintah], [Alami dari komunitas Tuli],
    [Struktur], [Mengikuti tata \ bahasa Indonesia], [Struktur sendiri, tidak \ terikat Bahasa Indonesia],

    [Formalitas], [Formal (pendidikan, resmi)], [Informal (sehari-hari)],

    [Variasi], [Terstandarisasi nasional], [Bervariasi antar daerah],
    [Penggunaan], [Sekolah/Institusi], [Komunikasi sehari-hari],
  ),
  caption: "Perbandingan SIBI dan BISINDO",
) <tbl-sibi-bisindo>

== _Pose Estimation_ dan MediaPipe Holistic
Salah satu pendekatan untuk menyederhanakan pengenalan bahasa isyarat dinamis adalah estimasi pose (_pose estimation_), yaitu mengekstrak titik koordinat kunci dari tubuh, tangan, dan wajah sebagai representasi fitur yang lebih ringkas @samaan2022. MediaPipe Holistic merupakan kerangka kerja yang mendeteksi dan melacak titik koordinat tersebut secara langsung dari video sehingga sering dimanfaatkan sebagai tahap awal ekstraksi fitur @wisudawati2026. Sebaran titik koordinat dan alur ekstraksi fiturnya ditunjukkan pada @fig-mediapipe dan @pipeline-mediapipe.

#figure(
  image("mediapipe.pdf", width: 60%),
  caption: "Titik Koordinat MediaPipe Holistic (Sumber: Samaan et al. 2022)",
) <fig-mediapipe>

#figure(
  image("pipeline.pdf", width: 100%),
  caption: [Alur Ekstraksi _Landmark_ MediaPipe Holistic],
) <pipeline-mediapipe>

Dengan menggunakan koordinat titik tubuh sebagai masukan, model berfokus pada struktur gerakan tanpa memproses informasi warna piksel dan latar belakang, sehingga beban komputasi berkurang dan penerapan pada perangkat seluler menjadi lebih praktis @lemmuela2025 @wisudawati2026.

== Recurrent Neural Network (RNN), Gated Recurrent Unit (GRU), dan Long Short-Term Memory (LSTM)
Pengenalan bahasa isyarat dinamis memerlukan model yang mampu mengolah data deret waktu, sehingga _Recurrent Neural Network_ (RNN) beserta variannya, yaitu _Long Short-Term Memory_ (LSTM) dan _Gated Recurrent Unit_ (GRU), banyak diterapkan @myagila2025. RNN menyimpan informasi urutan melalui _hidden state_ pada setiap langkah waktu, sedangkan LSTM dan GRU menambahkan mekanisme gerbang (_gate_) untuk menjaga kestabilan pembelajaran pada urutan gerakan yang panjang.

#figure(
  image("rnn_.svg", width: 100%),
  caption: "Arsitektur RNN",
) <fig-rnn>

Arsitektur dasar RNN diilustrasikan pada @fig-rnn dengan formulasi matematis:

$ h_t = tanh(W_h h_(t-1) + W_x x_t + b) $

#figure(
  image("lstm_.svg", width: 100%),
  caption: "Arsitektur LSTM",
) <fig-lstm>

Sementara itu, struktur LSTM pada @fig-lstm menambahkan tiga mekanisme _gate_ dan _cell state_:

$ i_t = sigma(W_i [h_(t-1), x_t] + b_i) $
$ f_t = sigma(W_f [h_(t-1), x_t] + b_f) $
$ o_t = sigma(W_o [h_(t-1), x_t] + b_o) $
$ tilde(C)_t = tanh(W_C [h_(t-1), x_t] + b_C) $
$ C_t = f_t * C_(t-1) + i_t * tilde(C)_t $
$ h_t = o_t * tanh(C_t) $

dengan $i_t$, $f_t$, $o_t$ masing-masing adalah _input gate_, _forget gate_, dan _output gate_, serta $C_t$ adalah _cell state_ yang menyimpan memori jangka panjang.

#figure(
  image("gru_.svg", width: 100%),
  caption: "Arsitektur GRU",
) <fig-gru>

Struktur GRU pada @fig-gru menyederhanakan arsitektur LSTM menjadi dua _gate_:

$ r_t = sigma(W_r [h_(t-1), x_t]) $
$ z_t = sigma(W_z [h_(t-1), x_t]) $
$ tilde(h)_t = tanh(W [r_t * h_(t-1), x_t]) $
$ h_t = (1 - z_t) * h_(t-1) + z_t * tilde(h)_t $

dengan $r_t$ adalah _reset gate_ yang mengatur seberapa banyak informasi lama dilupakan, $z_t$ adalah _update gate_ yang menentukan porsi informasi baru, dan $h_t$ adalah _hidden state_ pada waktu $t$. Dalam pengenalan aktivitas manusia dan bahasa isyarat, kombinasi fitur MediaPipe Holistic dengan GRU maupun LSTM terbukti mampu mengenali kata secara akurat sekaligus menjaga konsistensi hasil pada penggunaan langsung @maheswara2024 @wisudawati2026.

== Convolutional Neural Network 1D (Conv1D)
Convolutional Neural Network (CNN) awalnya dikembangkan untuk pengolahan citra dua dimensi, tetapi varian satu dimensinya (Conv1D) banyak dimanfaatkan untuk data deret waktu seperti sinyal, teks, dan rangkaian gerakan. Operasi Conv1D menggeser filter (kernel) sepanjang sumbu waktu untuk mengekstrak pola gerakan lokal pada setiap posisi urutan. Secara matematis, operasi Conv1D pada masukan $x$ dengan kernel $w$ berukuran $k$ dan bias $b$ didefinisikan sebagai:

$ y_i = sum_(j=0)^(k-1) w_j * x_(i+j) + b $

Setelah konvolusi, fungsi aktivasi non-linear seperti ReLU ($"ReLU"(x) = max(0, x)$) diterapkan bersama lapisan _MaxPooling 1D_ untuk memperkecil dimensi waktu dan mempertahankan fitur yang paling menonjol.

Dalam pengenalan bahasa isyarat berbasis titik koordinat, penggunaan dua lapisan Conv1D bertingkat yang masing-masing diikuti _MaxPooling 1D_ memberikan tiga manfaat utama. Pertama, struktur bertingkat membentuk representasi gerakan secara berjenjang: lapisan pertama menangkap perubahan posisi singkat antarframe seperti sudut jari, sedangkan lapisan kedua yang bekerja pada urutan terkompresi memiliki jangkauan waktu lebih luas untuk mengenali lintasan tangan dan transisi gestur. Kedua, pengurangan panjang urutan oleh dua lapisan _pooling_ secara bertahap memangkas jumlah langkah waktu yang diproses lapisan rekuren berikutnya, sehingga beban komputasi dan waktu prediksi pada prosesor seluler menurun signifikan. Ketiga, konvolusi yang dipadukan dengan normalisasi meredam fluktuasi kecil (_jitter_) pada koordinat MediaPipe akibat buram gerakan maupun perubahan cahaya sebelum data diteruskan ke lapisan rekuren @darmayunata2026.

== _Attention Mechanism_
Mekanisme atensi (_attention mechanism_) memungkinkan model memberikan bobot berbeda pada setiap bagian urutan masukan sesuai tingkat relevansinya terhadap klasifikasi. Dalam gestur dinamis bahasa isyarat, informasi tidak tersebar merata karena gerakan umumnya terdiri atas fase persiapan, fase puncak pelaksanaan isyarat (_apex_), dan fase kembali ke posisi rileks. Pendekatan konvensional yang hanya mengambil kondisi akhir ($h_T$) cenderung terpengaruh gerakan penutup saat tangan turun atau nilai pengisi (_padding_), bukan bentuk inti isyarat di tengah rekaman. Sebaliknya, perataan bobot secara merata (_global average pooling_) memberikan bobot yang sama ($1/T$) pada seluruh frame sehingga melemahkan ciri pembeda fase puncak oleh frame persiapan yang kurang informatif.

Untuk mengatasi keterbatasan tersebut, lapisan _Temporal Attention_ ditempatkan setelah _Bidirectional GRU_ (BiGRU) yang menghasilkan seluruh urutan vektor keluaran $H = [h_1, h_2, dots, h_(T')]$, di mana setiap $h_t = [arrow.r(h)_t, arrow.l(h)_t]$ merangkum konteks gerakan dari dua arah waktu. Lapisan _Temporal Attention_ kemudian menghitung skor relevansi ($e_t$), bobot atensi ternormalisasi ($alpha_t$), dan vektor konteks akhir ($c$) sebagai berikut:

$ e_t = W h_t + b $
$ alpha_t = exp(e_t) / (sum_(j=1)^(T') exp(e_j)) $
$ c = sum_(t=1)^(T') alpha_t h_t $

dengan $W$ adalah matriks bobot proyeksi linear dan $b$ adalah bias skalar. Melalui formulasi ini, model secara otomatis memberikan bobot dominan pada frame puncak gestur dan menekan pengaruh frame persiapan maupun _padding_ hingga mendekati nol sebelum vektor $c$ diteruskan ke lapisan klasifikasi @sebastian2025.

== Optimasi Model dengan TensorFlow Lite untuk Perangkat _Mobile_
TensorFlow Lite (TFLite) merupakan perangkat pengembangan untuk menjalankan model pembelajaran mesin pada perangkat seluler seperti ponsel pintar Android @pramasaa2025. TFLite mengubah model TensorFlow ke format _FlatBuffer_ yang ringkas dan menyediakan mesin eksekusi (_interpreter_) yang dioptimalkan untuk arsitektur prosesor ARM @lucian2025. Alur konversi dan teknik optimasi TFLite ditunjukkan pada @fig-tflite.

#figure(
  image("convert.pdf", width: 70%),
  caption: "Alur Konversi dan Teknik Optimasi TensorFlow Lite",
) <fig-tflite>

== Evaluasi Sistem Rekognisi Bahasa Isyarat
Evaluasi klasifikasi multikelas pada 20 kelas gestur BISINDO menggunakan pendekatan _One-vs-Rest_ (OvR) berbasis matriks konfusi (_confusion matrix_). Untuk setiap kelas gestur $c in {1, 2, dots, K}$, hasil prediksi dikelompokkan ke dalam empat kategori: _True Positive_ ($"TP"_c$) untuk sampel kelas $c$ yang diprediksi benar sebagai kelas $c$, _False Positive_ ($"FP"_c$) untuk sampel kelas lain yang keliru ditebak sebagai kelas $c$, _False Negative_ ($"FN"_c$) untuk sampel kelas $c$ yang gagal dikenali dan diprediksi sebagai kelas lain, serta _True Negative_ ($"TN"_c$) untuk sampel bukan kelas $c$ yang diprediksi benar bukan sebagai kelas $c$.

Berdasarkan keempat nilai tersebut, kinerja model diukur menggunakan akurasi keseluruhan, presisi, _recall_, dan skor F1 per kelas:

$ "Accuracy" = (sum_(c=1)^K "TP"_c) / N $

$ "Precision"_c = "TP"_c / ("TP"_c + "FP"_c) $

$ "Recall"_c = "TP"_c / ("TP"_c + "FN"_c) $

$ "F1"_c = (2 * "Precision"_c * "Recall"_c) / ("Precision"_c + "Recall"_c) $

dengan $N$ adalah total seluruh sampel pengujian dan $K$ adalah jumlah kelas gestur ($K = 20$). Untuk merepresentasikan performa agregat secara adil pada himpunan data yang seimbang, digunakan metrik rerata makro (_macro-average_):

$ "Macro-F1" = 1 / K sum_(c=1)^K "F1"_c $

Selain metrik klasifikasi, penerapan langsung pada perangkat seluler menuntut evaluasi aspek teknis berupa waktu prediksi (_latency_), ukuran berkas model, serta penggunaan memori dan komputasi @darmayunata2026. Pada studi penerjemahan bahasa isyarat tingkat kalimat, penelitian lain menggunakan metrik tambahan seperti _Word Error Rate_ (WER), _Sentence Accuracy_ (SAcc), dan BLEU @putra2025; namun karena penelitian ini berfokus pada klasifikasi kata terisolasi, akurasi makro, skor F1, dan pengukuran latensi langsung di perangkat menjadi acuan utama evaluasi.

== Penelitian Terkait
Berbagai penelitian pengenalan bahasa isyarat di Indonesia telah dikembangkan menggunakan pendekatan citra langsung maupun ekstraksi _landmark_. Pendekatan berbasis citra seperti CNN pada perangkat Android @sutjiadi2023, CNN 2D/3D @sulistianingsih2025, maupun YOLO11 @swasono2025 umumnya berfokus pada abjad statis atau membutuhkan beban komputasi tinggi. Pendekatan berbasis koordinat MediaPipe dengan model rekuren seperti LSTM dan GRU mulai banyak diterapkan pada SIBI @wisudawati2026 maupun BISINDO @ahwani2024 @maheswara2024, tetapi belum mengombinasikan kompresi urutan Conv1D dan _Temporal Attention_ untuk menekan latensi pada perangkat bergerak serta belum mencakup varietas regional Solo. Perbandingan posisi penelitian ini terhadap penelitian terkait dirangkum pada @tbl-penelitian-terkait.

#page(flipped: true)[
  #show figure.where(kind: table): set block(breakable: true)
  #figure(
    placement: none,
    {
      set text(size: 8pt)
      set par(leading: 0em, first-line-indent: 0pt, justify: false)
      table(
        columns: (auto, 1.5fr, 1.4fr, 1.4fr, 1.5fr, 1.3fr, 1.5fr),
        inset: 0.5em,
        stroke: (x, y) => if y <= 1 { (top: 0.5pt) } else { (bottom: 0.3pt + luma(200)) },
        fill: (x, y) => if y > 0 and calc.rem(y, 2) == 0 { rgb("#efefef") },
        align: left,
        table.header([No.], [Judul], [Masalah], [Tujuan], [Metode], [Hasil], [Limitasi]),
        [1],
        [_Android-Based Application for Real-Time Indonesian Sign Language Recognition Using Convolutional Neural Network_ @sutjiadi2023],
        [Kurangnya pemahaman publik dan lembaga pelatihan juru bahasa isyarat di Indonesia.],
        [Mengembangkan aplikasi Android dengan CNN MobileNetV3 dan TFLite untuk mengenali 26 abjad BISINDO.],
        [CNN MobileNetV3, TensorFlow Lite (Android), 6.240 citra dari 5 peraga (26 abjad).],
        [Akurasi 75,38%; huruf A, G, M, N, X, Z mencapai 100%, sedangkan gestur kompleks 40–60%.],
        [Terbatas abjad statis; akurasi rendah pada gestur dua tangan dan huruf yang mirip.],

        [2],
        [_Real-Time BISINDO Sign Language Recognition: A Dynamic Approach with GRU and LSTM Models Leveraging MediaPipe_ @maheswara2024],
        [Metode statis memiliki akurasi rendah (70–85%) untuk gestur dinamis.],
        [Menentukan model RNN (GRU/LSTM) terbaik serta menguji pengaruh _landmark_ wajah pada BISINDO.],
        [MediaPipe Holistic + GRU dan LSTM; 2.400 rekaman untuk 20 gestur BISINDO.],
        [GRU tanpa _landmark_ wajah mencapai akurasi latih 99% dan uji _real-time_ 83%.],
        [Penurunan akurasi signifikan saat uji _real-time_ (99% ke 83%); belum diuji pada perangkat seluler.],

        [3],
        [Penerapan MediaPipe dalam Pengenalan BISINDO Berbasis _Deep Learning_ dan _Computer Vision_ @ahwani2024],
        [Hambatan komunikasi komunitas Tuli akibat rendahnya pemahaman masyarakat terhadap BISINDO.],
        [Memanfaatkan CNN pada fitur _landmark_ MediaPipe untuk mengenali abjad BISINDO.],
        [CNN (Conv2D, MaxPooling, Dense) + MediaPipe (21 _landmark_); 5.200 sampel (26 abjad).],
        [Akurasi pelatihan 94% dan pengujian _real-time_ 78,46%.],
        [Degradasi akurasi _real-time_; sensitif terhadap kualitas kamera, cahaya, dan latar belakang.],

        [4],
        [_Dynamic Sign Language Recognition in Bahasa using MediaPipe, LSTM, and CNN_ @lemmuela2025],
        [Sebagian besar riset SLR hanya berfokus pada isyarat statis dan membutuhkan perangkat keras khusus.],
        [Mengembangkan model pengenalan kata dinamis berbasis MediaPipe (LSTM, CNN, CNN-LSTM).],
        [MediaPipe + BiLSTM, CNN, dan CNN-LSTM; 315 video (15 kata dinamis dari 3 peraga).],
        [BiLSTM mencapai akurasi uji 100%, CNN-LSTM 95,24%, dan CNN 86,67%.],
        [Kosakata terbatas pada 15 kata konteks ibadah; pengujian hanya pada _desktop_.],

        [5],
        [Analisis Temporal Gerakan Kata BISINDO Menggunakan _Landmark_ Tangan dan LSTM Berbasis ESP32 @mahaputra2026],
        [Riset sebelumnya banyak berfokus pada abjad dari citra mentah yang boros komputasi.],
        [Membangun penerjemah kata BISINDO _real-time_ dengan _landmark_ tangan, LSTM, dan keluaran suara ESP32.],
        [MediaPipe Hands (21 _landmark_) + LSTM + ESP32; 250 sampel untuk 5 kata BISINDO.],
        [Akurasi rata-rata 86%, latensi 3,8 detik, keberhasilan suara 85%.],
        [Dataset hanya 1 peraga dan 5 kata; latensi tinggi (3,8 detik) akibat transmisi nirkabel.],

        [6],
        [_Extensive Deep Learning Models Evaluation for Indonesian Sign Language Recognition_ @pramasaa2025],
        [Minimnya implementasi seluler yang efisien serta kerentanan terhadap perubahan pencahayaan.],
        [Mengevaluasi InceptionV3, MobileNetV2, dan ResNet50 serta menerapkan MobileNetV2 SSD di Android.],
        [MobileNetV2 SSD + TFLite di Android; dataset kustom 5.902 citra (26 kelas).],
        [InceptionV3+SGD 100%, MobileNetV2+Adam 99,7%, dan MobileNetV2 SSD mAP 90,34%.],
        [Terbatas citra statis; performa turun menjadi 68% mAP pada pencahayaan rendah (~400 lux).],

        [7],
        [_End-to-End System for Translating Bahasa Isyarat Indonesia Sign Language Gestures into Indonesian Text_ @putra2025],
        [Sistem sebelumnya terbatas pada kata terisolasi dan rentan terhadap gerakan transisi serta latar ramai.],
        [Mengembangkan sistem penerjemah BISINDO tingkat kalimat secara _end-to-end_.],
        [YOLOv8 + TCRF (penghapus transisi) + MobileNetV2-LSTM; 190 kalimat (435 label kata).],
        [WER 8,31%, _Sentence Accuracy_ 84,13%, dan SacreBLEU 87,08%.],
        [Membutuhkan komputasi tingkat server/workstation sehingga belum cocok untuk perangkat seluler.],

        [8],
        [_Indonesian Sign Language (BISINDO) Recognition using Spatially Aware Body Gesture Recognition_ @sebastian2025],
        [Model sebelumnya kurang memperhatikan hubungan spasial antarbagian tubuh pada gerakan isyarat.],
        [Menguji kelayakan sistem ringan CNN-GCN-BiLSTM untuk menangkap fitur spasial dan temporal BISINDO.],
        [MediaPipe Holistic (61 titik) + CNN + GCN + BiLSTM; 51 kelas (26 abjad + 25 kata).],
        [Akurasi kata 90% (tersaring) / 84% (tanpa saring) dan abjad 73% / 65%.],
        [Masih berupa klasifikasi citra tingkat kata; rentan jika deteksi _landmark_ graf tidak lengkap.],

        [9],
        [_Comparative Evaluation of Hybrid Deep Learning Models for BISINDO Alphabetic Video_ @sulistianingsih2025],
        [Pengenalan video BISINDO terkendala variasi pose, cahaya, dan latar belakang; kajian hibrida masih terbatas.],
        [Mengevaluasi model hibrida ResNet50-CNN-LSTM untuk pengenalan video abjad BISINDO.],
        [ResNet50 (spasial) + LSTM (temporal) pada dataset video abjad A–Z BISINDO.],
        [Akurasi 85%, presisi 90,2%, _recall_ 87%, dan skor F1 86,6%.],
        [Beban komputasi tinggi pada citra video mentah sehingga sulit dijalankan di perangkat _edge_.],

        [10],
        [_Benchmarking CNN, LSTM, and Vision Transformer Models for Multilingual Sign Language Recognition_ @darmayunata2026],
        [Ketimpangan riset pada bahasa isyarat sumber daya rendah (BISINDO) dan kurangnya evaluasi latensi.],
        [Membandingkan CNN, CNN+LSTM, dan Vision Transformer dari sisi akurasi, latensi, dan kompleksitas.],
        [MobileNetV2 (3,5M), CNN+LSTM (5,8M), dan ViT-B/16 (85M) pada OpenASL, ISL, dan BISINDO.],
        [ViT akurasi 98,7% (480 ms/frame), LSTM 96,7% (120 ms), dan CNN 92,4% (63 ms).],
        [ViT terlalu berat (480 ms, 85M parameter); CNN lemah pada pola temporal.],
      )
    },
    caption: "Perbandingan Penelitian Terkait Pengenalan Bahasa Isyarat",
  ) <tbl-penelitian-terkait>
]

== Kerangka Pemikiran
Penelitian ini berangkat dari kesenjangan antara kebutuhan alat bantu komunikasi BISINDO yang privat dan waktu nyata (_real-time_) di perangkat seluler dengan keterbatasan daya komputasi prosesor ARM serta ketiadaan dataset terstandar untuk BISINDO varietas Solo. Ekstraksi koordinat 3D menggunakan MediaPipe Holistic mereduksi dimensi masukan dari citra video menjadi 153 fitur koordinat yang tahan terhadap variasi pencahayaan dan latar belakang. Untuk memodelkan dinamika gestur secara efisien, dua blok Conv1D + _MaxPooling1D_ digunakan untuk mengekstrak pola gerakan lokal sekaligus memadatkan panjang urutan sebesar $4times$ sebelum diproses oleh BiGRU dua arah dan _Temporal Attention_ yang memfokuskan bobot pada frame inti gestur. Model selanjutnya dikonversi ke format TensorFlow Lite agar dapat dievaluasi keseimbangan akurasi, ukuran berkas, dan latensi di bawah 100 ms secara langsung pada perangkat Android.

= Metode Penelitian

Penelitian ini menggunakan pendekatan kuasi-eksperimental untuk mengukur kinerja arsitektur Conv1D–BiGRU dengan _Temporal Attention_ yang dioptimasi ke format TensorFlow Lite pada perangkat Android. Pelaksanaannya mengikuti tahapan sistematis pada @alur-penelitian, mencakup evaluasi luring guna memilih konfigurasi model terbaik serta pengujian langsung pada perangkat Android untuk memastikan ukuran berkas dan waktu prediksi memenuhi kebutuhan penggunaan praktis.

#figure(
  placement: none,
  image("step.pdf", width: 80%),
  caption: "Alur Penelitian",
) <alur-penelitian>

== Dataset
Data yang digunakan berupa rekaman video gestur BISINDO varietas Solo yang mencakup 20 kosakata dasar (aku, apel, ayah, besok, buku, dia, dua, hari-ini, ibu, kamu, kuning, maaf, merah, nama, pisang, salam, satu, teman, terima-kasih, tiga) sesuai materi dasar PUSBISINDO. Perekaman melibatkan lima peraga berbeda yang masing-masing melakukan lima pengulangan untuk seluruh kelas gestur, sehingga terkumpul 500 klip video mentah dengan variasi alami antarperaga, lalu diperkaya melalui augmentasi video untuk meningkatkan ketangguhan terhadap variasi kecepatan dan posisi kamera. Komposisi dataset dirangkum pada @tbl-dataset.

#figure(
  table(
    columns: (auto, auto, auto),
    inset: 1em,
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    fill: (x, y) => if y > 0 and calc.rem(y, 2) == 0 { rgb("#efefef") },
    align: left,
    table.header([Komponen], [Target Parameter], [Keterangan]),
    [Jumlah kelas gestur], [20], [Kosakata dasar BISINDO Solo],
    [Jumlah peraga (_signer_)], [5], [Masing-masing 5 repetisi per kelas],
    [Total klip video mentah], [500], [$5 times 5 times 20$ klip setelah pemotongan],
    [Panjang sekuens maks.], [120 frame], [Pad/truncate ke panjang tetap],
    [Dimensi fitur mentah], [153], [51 titik _landmark_ 3D ($x, y, z$)],
  ),
  caption: "Rencana Komposisi Dataset BISINDO Solo",
) <tbl-dataset>

== Prapemrosesan Data dan Fitur
Pada tahap pengumpulan data, setiap peraga merekam 20 kelas gestur secara berurutan dalam satu video utuh per pengulangan (lima video utuh per peraga) dengan jeda menurunkan tangan ke posisi rileks sebagai pemisah. Video utuh tersebut selanjutnya dipotong berdasarkan jeda posisi tangan sehingga diperoleh 500 klip gestur terisolasi.

Tahap prapemrosesan diawali dengan augmentasi tingkat video menggunakan ffmpeg untuk menghasilkan variasi kecepatan (slow $1,2times$ PTS dan fast $0,8times$ PTS), pergeseran horizontal (shift_left dan shift_right), pencerminan horizontal (hflip), serta kombinasi pencerminan dengan variasi kecepatan dan pergeseran tersebut. Setiap frame video kemudian diproses menggunakan MediaPipe Tasks API (PoseLandmarker dan HandLandmarker pada mode VIDEO, dengan FaceLandmarker turut tersedia pada modul ekstraksi) untuk memperoleh koordinat 3D dari 9 titik pose tubuh bagian atas serta 21 titik pada masing-masing tangan kiri dan kanan, menghasilkan 51 titik atau 153 fitur ($x, y, z$) per frame.

Untuk menangani koordinat yang tidak terdeteksi (NaN), dibentuk kanal penanda (_mask_) validitas biner bernilai 1 untuk koordinat valid dan 0 untuk NaN atau _padding_. Koordinat valid selanjutnya dinormalisasi menggunakan standardisasi _z-score_ global berdasarkan nilai rata-rata (global_mean) dan simpangan baku (global_std) dari frame valid pada data latih setiap lipatan (_fold_), lalu nilai NaN diganti dengan 0. Vektor fitur ternormalisasi dan kanal penanda kemudian digabungkan menjadi matriks masukan berdimensi tetap $120 times 306$. Selama pelatihan, diterapkan pula augmentasi sekuens secara langsung berupa derau Gaussian (stddev = 0,03), penghapusan kanal acak (_channel dropout_) sebesar 10%, dan penutupan rentang waktu acak (_time masking_) sepanjang 5–20 frame.

== Model
Arsitektur model yang diusulkan pada @model-arch dirancang untuk menyeimbangkan akurasi pengenalan gestur dinamis dengan efisiensi komputasi pada perangkat bergerak melalui empat tahapan utama.

#figure(
  image("proposed.pdf", width: 100%),
  caption: "Arsitektur Model Hibrida Conv1D–BiGRU dengan Temporal Attention",
) <model-arch>

Pada tahap prapemrosesan masukan dan regularisasi spasial, model menerima matriks sekuens berukuran $120 times 306$ yang terdiri atas 153 fitur koordinat ternormalisasi dan 153 kanal penanda validitas hasil penyeragaman panjang frame melalui _zero-padding_ atau pemotongan. Di awal jaringan, fitur dikalikan dengan kanal penanda agar posisi NaN dan _padding_ tetap bernilai nol, lalu lapisan SpatialDropout1D diterapkan untuk menonaktifkan kanal fitur secara acak guna mencegah ketergantungan berlebih pada koordinat sendi tertentu.

Tahap kedua menerapkan dua blok konvolusi satu dimensi bertingkat, yang masing-masing terdiri atas Conv1D(filters=128, kernel_size=5, padding="same") dengan regularisasi L2 (3e-3), BatchNormalization, aktivasi ReLU, dan MaxPooling1D. Lapisan pertama menangkap perubahan gerakan singkat pada rentang 5 frame, sedangkan lapisan kedua menangkap lintasan gestur yang lebih panjang pada jendela efektif 10–14 frame sekaligus meredam fluktuasi koordinat MediaPipe. Penerapan dua lapisan _pooling_ berturut-turut juga memadatkan panjang urutan sebesar $4times$, dari 120 menjadi 30 frame, sehingga memangkas jumlah iterasi pada lapisan rekuren berikutnya sekitar 75% dan menekan latensi prediksi pada prosesor seluler ARM.

Tahap ketiga meneruskan fitur waktu yang telah terkompresi ke dua lapisan bertumpuk _Bidirectional Gated Recurrent Unit_ (BiGRU) dengan 128 unit tersembunyi (dropout=0,5, recurrent_dropout=0,3, reset_after=True). Pemilihan GRU dibandingkan LSTM didasari oleh struktur gerbangnya yang lebih sederhana karena hanya memiliki _reset gate_ dan _update gate_ tanpa memori sel terpisah, sehingga menghemat jumlah parameter dan mempercepat komputasi di perangkat. Sifat dua arah memastikan setiap langkah waktu merangkum konteks gerakan dari arah maju ($arrow.r(h)_t$) dan mundur ($arrow.l(h)_t$), sedangkan pengaturan return_sequences=True menjaga seluruh urutan keluaran untuk dievaluasi oleh lapisan atensi.

Tahap terakhir menerapkan lapisan _Temporal Attention_ setelah BiGRU untuk menggabungkan urutan vektor tersembunyi $[h_1, h_2, dots, h_(T')]$ menjadi satu vektor konteks $c$ dengan memprioritaskan bobot pada frame puncak gestur dibandingkan gerakan akhir maupun _padding_. Vektor konteks $c$ kemudian diproses melalui lapisan Dropout(0,5), Dense(128, ReLU, L2=3e-3), BatchNormalization, Dropout(0,5), dan lapisan keluaran Dense(20) berupa nilai _logits_ yang dilatih menggunakan CategoricalCrossentropy(from_logits=True) dengan label_smoothing=0,2.

== _Hyperparameter Tuning_
Penyetelan _hyperparameter_ difokuskan pada parameter inti yang paling memengaruhi kapasitas pemodelan sekuensial dan generalisasi lintas peraga sebagaimana dirangkum pada @tbl-hyperparameter.

#figure(
  table(
    columns: (auto, auto, auto),
    inset: 1em,
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    fill: (x, y) => if y > 0 and calc.rem(y, 2) == 0 { rgb("#efefef") },
    align: left,
    table.header([_Hyperparameter_], [Kandidat yang Akan Diuji], [Konfigurasi Awal (_Baseline_)]),
    [Unit BiGRU (hidden_dim)], [128, 192], [128],
    [Kernel Conv1D], [3, 5], [5],
    [Rate Dropout], [0,3; 0,5], [0,5 (_recurrent_ 0,3)],
    [_Learning rate_ (Adam)], [$10^(-3)$, $3 times 10^(-4)$, $10^(-4)$], [$3 times 10^(-4)$ + ReduceLROnPlateau],
    [_Batch size_], [32, 64], [64],
  ),
  caption: [Rencana Eksplorasi _Hyperparameter_ Inti],
) <tbl-hyperparameter>

== Pelatihan dan Pengujian
Pengujian menggunakan skema validasi silang lima lipatan (_k-fold cross-validation_, $k = 5$) berbasis peraga, di mana pada setiap lipatan satu peraga disisihkan sebagai data uji, sedangkan empat peraga lainnya dibagi menggunakan _signer-grouped K-Fold_ menjadi data latih dan validasi. Skema pada @kfold ini mencegah kebocoran identitas peraga antara data latih, validasi, dan uji sehingga mencerminkan kondisi penggunaan nyata.

#figure(
  table(
    columns: (auto, auto, auto, auto, auto, auto),
    inset: 1em,
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    fill: (x, y) => if y > 0 and calc.rem(y, 2) == 0 { rgb("#efefef") },
    align: left,
    table.header([_Fold_], [_Signer_ 1], [_Signer_ 2], [_Signer_ 3], [_Signer_ 4], [_Signer_ 5]),
    [1],
    table.cell(fill: rgb("#cbe1bd"))[Uji],
    [Latih],
    [Latih],
    [Latih],
    [Latih],
    [2],
    [Latih],
    table.cell(fill: rgb("#cbe1bd"))[Uji],
    [Latih],
    [Latih],
    [Latih],
    [3],
    [Latih],
    [Latih],
    table.cell(fill: rgb("#cbe1bd"))[Uji],
    [Latih],
    [Latih],
    [4],
    [Latih],
    [Latih],
    [Latih],
    table.cell(fill: rgb("#cbe1bd"))[Uji],
    [Latih],
    [5],
    [Latih],
    [Latih],
    [Latih],
    [Latih],
    table.cell(fill: rgb("#cbe1bd"))[Uji],
  ),
  caption: [Skema _K-Fold Cross-Validation_ untuk 5 _Signer_],
) <kfold>

Pelatihan dijalankan maksimal 100 epoch dengan ukuran batch 64 menggunakan pengoptimal Adam (learning_rate=3e-4, gradient_clip_norm=1,0). Untuk mencegah _overfitting_, diterapkan EarlyStopping (patience=15 epoch pada val_loss) dan ReduceLROnPlateau (factor=0,5, patience=10, min_lr=1e-6). Pada tahap pengujian, model terbaik dari setiap lipatan dievaluasi pada data peraga uji untuk memperoleh akurasi, presisi, _recall_, dan skor F1 per kelas maupun secara makro, lalu dirata-ratakan di seluruh lipatan dan dilengkapi analisis matriks konfusi guna mengidentifikasi pasangan gestur yang sering tertukar.

== Evaluasi Model
Evaluasi kinerja model mencakup metrik klasifikasi dan metrik penerapan pada perangkat. Kinerja klasifikasi diukur menggunakan akurasi, presisi, _recall_, dan skor F1 secara makro maupun per kelas pada 20 gestur BISINDO Solo, sedangkan kelayakan penerapan diukur dari ukuran berkas model TensorFlow Lite hasil optimasi serta waktu prediksi rata-rata pada perangkat Android. Model dinyatakan memenuhi target apabila mencapai akurasi klasifikasi minimal 80% pada skenario validasi silang, memiliki ukuran berkas paling banyak 10 MB, dan mencatat latensi prediksi rata-rata di bawah 100 ms agar dapat merespons secara langsung dan praktis pada perangkat bergerak.

== Implementasi Android
Tahap implementasi diawali dengan pengemasan model terbaik menjadi berkas TensorFlow Lite yang menerima masukan mentah berukuran (1, 120, 153). Seluruh prapemrosesan—mulai dari deteksi nilai NaN, standardisasi _z-score_ (global_mean, global_std), pembentukan penanda validitas, hingga penggabungan fitur dan penanda—disematkan langsung ke dalam graf TFLite. Karena lapisan BiGRU menggunakan operasi TensorList, konversi mengaktifkan TFLITE_BUILTINS dan SELECT_TF_OPS (_Flex delegate_) pada Android serta dievaluasi dalam varian presisi FP32, FP16, dan kuantisasi rentang dinamis INT8 untuk membandingkan ukuran berkas, akurasi, dan waktu prediksi.

#figure(
  placement: none,
  image("android.pdf", width: 90%),
  caption: "Alur Kerja Android",
) <workflow>

Pada aplikasi Android, sistem bekerja sebagai alur pemrosesan langsung yang menghubungkan pengambilan video kamera, ekstraksi titik koordinat melalui MediaPipe, pembentukan fitur, dan klasifikasi gestur melalui TensorFlow Lite seperti ditunjukkan pada @workflow. Pengujian dilakukan dalam kondisi lingkungan nyata dengan pencahayaan memadai untuk mengevaluasi ketangguhan sistem terhadap variasi penggunaan harian. Hasil pengujian dibandingkan berdasarkan akurasi, konsistensi prediksi per kelas, dan waktu prediksi rata-rata di perangkat untuk memastikan selisih kinerja terhadap pengujian luring tetap berada dalam batas yang dapat diterima.

== Jadwal Penelitian
Penelitian ini dilaksanakan dalam delapan tahap selama sembilan bulan, terhitung mulai September 2026 hingga Mei 2027. @tbl-jadwal merinci alokasi waktu setiap tahap dengan blok hijau menandakan bulan pelaksanaan.

#figure(
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    fill: (x, y) => if y > 0 and calc.rem(y, 2) == 0 { rgb("#efefef") },
    align: left,

    table.header(
      table.cell(rowspan: 2, align: center)[Kegiatan],
      table.cell(colspan: 9, align: center)[_Timeline_],
      table.cell(align: center)[Sep],
      table.cell(align: center)[Okt],
      table.cell(align: center)[Nov],
      table.cell(align: center)[Des],
      table.cell(align: center)[Jan],
      table.cell(align: center)[Feb],
      table.cell(align: center)[Mar],
      table.cell(align: center)[Apr],
      table.cell(align: center)[Mei],
    ),

    table.cell(inset: 1em)[Studi literatur dan identifikasi masalah],
    table.cell(fill: rgb("#cbe1bd"))[], [], [], [], [], [], [], [], [],

    table.cell(inset: 1em)[Penyusunan dan seminar proposal],
    [], table.cell(fill: rgb("#cbe1bd"))[], [], [], [], [], [], [], [],

    table.cell(inset: 1em)[Pembangunan dataset (perekaman 500 video)],
    [],
    table.cell(fill: rgb("#cbe1bd"))[],
    table.cell(fill: rgb("#cbe1bd"))[],
    table.cell(fill: rgb("#cbe1bd"))[],
    [],
    [],
    [],
    [],
    [],

    table.cell(inset: 1em)[Prapemrosesan dan ekstraksi landmark MediaPipe],
    [],
    [],
    [],
    table.cell(fill: rgb("#cbe1bd"))[],
    table.cell(fill: rgb("#cbe1bd"))[],
    [],
    [],
    [],
    [],

    table.cell(inset: 1em)[Pelatihan dan evaluasi model GRU],
    [],
    [],
    [],
    [],
    table.cell(fill: rgb("#cbe1bd"))[],
    table.cell(fill: rgb("#cbe1bd"))[],
    table.cell(fill: rgb("#cbe1bd"))[],
    [],
    [],

    table.cell(inset: 1em)[Konversi TFLite dan implementasi Android],
    [],
    [],
    [],
    [],
    [],
    table.cell(fill: rgb("#cbe1bd"))[],
    table.cell(fill: rgb("#cbe1bd"))[],
    [],
    [],

    table.cell(inset: 1em)[Pengujian _real-time_ Android dan analisis hasil],
    [],
    [],
    [],
    [],
    [],
    [],
    table.cell(fill: rgb("#cbe1bd"))[],
    table.cell(fill: rgb("#cbe1bd"))[],
    [],

    table.cell(inset: 1em)[Penyusunan laporan akhir dan sidang],
    [],
    [],
    [],
    [],
    [],
    [],
    [],
    table.cell(fill: rgb("#cbe1bd"))[],
    table.cell(fill: rgb("#cbe1bd"))[],
  ),
  caption: "Jadwal Pelaksanaan Penelitian September 2026 – Mei 2027",
) <tbl-jadwal>



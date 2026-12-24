# DOUBLE OR NOTHING — Game Design (v0.1)

> Salinan Markdown dari `DOUBLE_OR_NOTHING_Konsep_Gameplay_v0.1.docx`, dibuat 24 Desember 2026 tanpa mengubah aturan. Selama kedua developer belum sepakat menjadikan file ini acuan utama, `.docx` tetap acuan. Pertanyaan terbuka dicatat di `TASKS.md`.

---

**GAME CONCEPT DOCUMENT**

**DOUBLE OR  
NOTHING**

**Multiplayer Class-Based Card Battler**


**GAMBARAN BESAR**

Pemain memilih kelas dengan identitas dan kumpulan Main Card masing-masing, lalu bertarung dalam pertandingan multiplayer menggunakan HP, Mana, serangan, pertahanan, Gamble, serta kondisi ronde. Selama pertandingan, pemain mengembangkan pilihan kartu melalui Build Card, gambling, dan crafting.

> **TUJUAN DOKUMEN**
>
> Dokumen kasar ini menjadi satu acuan untuk memahami identitas game, komponen, alur pertandingan, dan aturan yang sudah muncul dari diskusi. Ini bukan GDD final dan belum berisi seluruh daftar kartu, class, angka balance, maupun resep crafting.

**VERSI KERJA 0.1**

23 Desember 2026

Status: konsep awal untuk dikembangkan dan diuji

**01 / RINGKASAN KONSEP**

# Apa itu DOUBLE OR NOTHING?

DOUBLE OR NOTHING adalah game kartu multiplayer berbasis kelas. Setiap pemain memilih kelas seperti Dragon, Heaven, atau Joker. Tiap kelas mempunyai identitas permainan dan Main Card sendiri. Pemain menggunakan kartu untuk menyerang, bertahan, memulihkan HP, menjalankan Ritual, atau mengambil risiko melalui efek Gamble.

Di luar Main Card, ada Build Card: kartu tambahan yang diperoleh selama pertandingan. Build Card dapat dipakai langsung dalam bentuk Raw atau digabungkan melalui Crafting untuk menghasilkan kartu baru. Sistem ini memberi ruang bagi pemain untuk mengembangkan gaya bermain selama match.

## Pilar utama permainan

| **Pilar**           | **Peran dalam game**                                                                                            |
|---------------------|-----------------------------------------------------------------------------------------------------------------|
| **Class Combat**    | Identitas Dragon, Heaven, dan Joker membedakan cara pemain menyerang, bertahan, dan mengambil risiko.           |
| **Card Management** | Pemain mengelola kartu di tangan, draw batch, batas hand, dan pertukaran kartu.                                 |
| **Build & Craft**   | Build Card memberi opsi tambahan dan dapat digabung menjadi kartu hasil dengan efek baru.                       |
| **Risk & Luck**     | Gamble dan Card Exchange membuat pemain mempertaruhkan sesuatu yang sudah dimiliki demi hasil yang belum pasti. |
| **Round Variation** | Round Modifier mengubah kondisi pertandingan dan memengaruhi semua pemain.                                      |

## Pengalaman yang ingin dibangun

- Pertarungan terasa aktif: pemain membuat keputusan melalui kartu, Mana, HP, dan situasi lawan.

- Setiap kelas terasa berbeda, bukan hanya berbeda nama atau tampilan.

- Pemain berkembang selama pertandingan melalui kartu dan crafting, bukan mendapat seluruh Build Card sejak awal.

- Keberuntungan memberi kejutan, tetapi pemain tetap memiliki kendali melalui pilihan kartu yang dikorbankan dan cara menggunakan efek.

> **ARAH YANG BERUBAH**
>
> STOP / CONTINUE dan konsep Shared Challenge / Three Contracts dari prototype sebelumnya tidak lagi menjadi bagian core gameplay. Fokus sekarang adalah class-based card battle.

**02 / SETUP PERTANDINGAN**

# Komponen dan kondisi awal pemain

| **Komponen**        | **Nilai awal / fungsi**                                        | **Status**                  |
|---------------------|----------------------------------------------------------------|-----------------------------|
| **HP**              | 20 HP; maksimal HP 20.                                         | Disepakati                  |
| **Mana / Power**    | Mulai dari 2. Digunakan untuk membayar biaya kartu.            | Disepakati untuk nilai awal |
| **Kartu di tangan** | 4 kartu random pada awal pertandingan.                         | Disepakati                  |
| **Maksimal hand**   | 7 kartu di tangan.                                             | Disepakati                  |
| **Main Card**       | Kartu dari pool kelas yang dipilih.                            | Disepakati                  |
| **Build Card**      | Tidak dibagikan gratis di awal; diperoleh selama pertandingan. | Disepakati                  |
| **Deck slots**      | Usulan batas 7 slot untuk susunan deck aktif.                  | Sementara                   |

## Persiapan pertandingan (alur kerja)

1. Pemain masuk ke pertandingan dan memilih kelas: Dragon, Heaven, atau Joker.
2. Setiap pemain memulai dengan 20 HP, 2 Mana, dan 4 kartu random dari pool Main Card kelasnya.
3. Pemain belum memiliki Build Card gratis pada awal pertandingan.
4. Satu Round Modifier dapat ditetapkan untuk mengubah kondisi ronde. Contoh: Angin Panas.
5. Urutan giliran berjalan bergantian antar pemain. Contoh yang digunakan dalam diskusi adalah tiga pemain: Raka, Dina, dan Tari.

## Batas pemain dan struktur ronde

Contoh utama menggunakan tiga pemain. Jumlah pemain minimum/maksimum, jumlah ronde dalam satu match, dan apakah setiap ronde selalu memiliki satu Round Modifier belum ditetapkan. Dokumen ini menggunakan istilah “ronde” untuk bagian pertandingan yang memakai satu kondisi/modifier dan “match” untuk keseluruhan pertarungan.

> **PENTING: DUA ANGKA 7**
>
> Maksimal 7 kartu di tangan dan usulan 7 Deck Slots adalah dua batas berbeda. Hand mengatur berapa kartu yang sedang dipegang. Deck Slots mengatur berapa kartu yang masuk ke susunan deck aktif. Hubungan teknis antara keduanya masih perlu dirapikan sebelum implementasi.

**03 / SISTEM KARTU DAN PENGELOLAAN TANGAN**

# Main Card dan Build Card

## Main Card

Main Card adalah kartu utama yang berasal dari kelas pemain. Kartu-kartu ini menjadi sumber aksi kelas, seperti serangan Dragon, healing dan pertahanan Heaven, atau efek Gamble Joker. Daftar lengkap Main Card untuk setiap kelas belum dibuat.

## Build Card

Build Card adalah kumpulan kartu tambahan yang dapat diperoleh selama pertandingan. Build Card bisa langsung digunakan dalam kondisi Raw, atau dikombinasikan dengan Build Card lain untuk menghasilkan Crafted Build Card. Hasil crafting tetap termasuk kategori Build Card.

| **Istilah**            | **Arti**                                                                                     |
|------------------------|----------------------------------------------------------------------------------------------|
| **Raw Build Card**     | Build Card yang belum digabung dan sudah bisa digunakan langsung.                            |
| **Crafting**           | Proses mengonsumsi dua atau lebih Build Card sebagai bahan untuk membuat kartu baru.         |
| **Crafted Build Card** | Kartu hasil gabungan, dengan efek baru yang ditentukan oleh resep crafting.                  |
| **Card Collection**    | Kumpulan kartu yang dimiliki pemain; tidak otomatis sama dengan kartu yang sedang di tangan. |

## Card Draw

| **Situasi**                              | **Jumlah kartu**                 |
|------------------------------------------|----------------------------------|
| **Awal pertandingan**                    | 4 kartu random.                  |
| **Tangan habis / batch habis digunakan** | Ambil 4 kartu random berikutnya. |
| **Batas maksimal kartu di tangan**       | 7 kartu.                         |

*Arah kerja sementara: draw biasa berasal dari pool Main Card sesuai kelas. Build Card diperoleh melalui jalur khusus, bukan ikut dibagikan gratis pada awal pertandingan. Detail pile, discard, pengacakan ulang, dan kondisi persis kapan refill dilakukan masih perlu ditentukan.*

## Card Exchange / gambling 1:1

Pemain dapat memilih satu kartu yang dimilikinya untuk dikorbankan dan menukarnya dengan satu kartu random. Ini membuat gambling menjadi keputusan: pemain memilih kartu yang dianggap kurang berguna, tetapi tidak dapat memastikan kartu penggantinya.

- Rasio pertukaran: 1 kartu pilihan ditukar dengan 1 kartu random.

- Tidak ada biaya HP pada bentuk Card Exchange yang dibahas.

- Belum ditetapkan apakah Exchange memakai aksi giliran, batas berapa kali per ronde, dan apakah hasil random dapat berupa Main Card, Build Card, atau pool khusus.

**04 / ALUR PERTARUNGAN**

# Apa yang dilakukan pemain saat mendapat giliran?

Pada giliran aktif, pemain menggunakan kartu sesuai biaya Mana dan efeknya. Kartu dapat menghasilkan damage, serangan area, healing, pertahanan, progres Ritual, atau efek Gamble. Urutan fase lengkap belum dikunci, tetapi alur kerja pertandingan dapat dibaca seperti berikut:

| **Tahap**             | **Aktivitas**                                                                                                 |
|-----------------------|---------------------------------------------------------------------------------------------------------------|
| **1. Mulai giliran**  | Pemain menerima jatah Mana sesuai sistem progres Mana yang nantinya ditetapkan.                               |
| **2. Pilih aksi**     | Pemain memilih kartu/efek yang ingin dimainkan dan target yang sesuai.                                        |
| **3. Bayar biaya**    | Mana dikurangi sesuai biaya yang tertulis pada kartu.                                                         |
| **4. Resolusi efek**  | Damage, healing, shield, area effect, Gamble, atau progres Ritual diterapkan.                                 |
| **5. Perbarui state** | HP, Mana, kartu di tangan, status Ritual, modifier, dan catatan Biggest Strike diperbarui.                    |
| **6. Lanjut giliran** | Giliran berpindah ke pemain berikutnya. Jika tangan habis, pemain mengambil batch 4 kartu sesuai aturan draw. |

## Mana / Power

Mana adalah biaya untuk memainkan kartu. Skenario awal memperlihatkan Mana 2 pada awal, lalu meningkat menjadi 3 dan 4 pada giliran/putaran berikutnya. Pola ini menunjukkan adanya progres Mana selama pertandingan, tetapi aturan pastinya belum ditetapkan: apakah bertambah setiap ronde, setiap giliran pemain, atau memakai pola lain.

> **CONTOH PENGGUNAAN BIAYA**
>
> Notasi Cakar Naga [2], Hembusan Api [3], dan Naga Langit Murka [4] dipahami sebagai biaya Mana pada contoh. Angka damage/efeknya dijelaskan terpisah dari biaya tersebut.

## Round Modifier

Round Modifier adalah kondisi bersama yang mengubah aturan atau efek untuk seluruh pemain selama periode tertentu. Contoh yang sudah diberikan adalah Angin Panas: semua efek serangan area mendapatkan +1 damage kepada setiap lawan yang terkena.

- Modifier dapat menguntungkan satu kelas lebih besar daripada kelas lain.

- Pemain perlu menyesuaikan penggunaan kartu dengan kondisi ronde.

- Daftar modifier, durasi, frekuensi, dan kemungkinan modifier saling menumpuk belum dibuat.

**05 / IDENTITAS KELAS DAN CONTOH KARTU**

# Tiga kelas awal

Nama Raka, Dina, dan Tari digunakan dalam skenario sebagai contoh pemain. Identitas kelas yang dibahas adalah Dragon, Heaven, dan Joker. Rincian karakter, visual, daftar kartu, dan balance masih akan dikembangkan.

| **Kelas**  | **Identitas gameplay**             | **Arah kemampuan**                                                                      |
|------------|------------------------------------|-----------------------------------------------------------------------------------------|
| **Dragon** | Tekanan ofensif dan serangan area. | Serangan area kuat, progres Ritual, kartu finisher.                                     |
| **Heaven** | Bertahan dan mempertahankan HP.    | Healing, perlindungan, dan kemungkinan menukar HP untuk memperoleh kartu.               |
| **Joker**  | Ketidakpastian yang disengaja.     | Gamble terukur, probabilitas yang ditampilkan, dan efek dengan hasil tidak selalu sama. |

## Contoh kartu dari skenario awal

| **Kelas / kartu**                      | **Biaya contoh** | **Efek dalam skenario**                                                                                                |
|----------------------------------------|------------------|------------------------------------------------------------------------------------------------------------------------|
| **Dragon - Cakar Naga**                | 2                | Serangan area dasar; juga mengisi Ritual menjadi 1/2.                                                                  |
| **Dragon - Hembusan Api**              | 3                | Serangan area; menyelesaikan Ritual menjadi 2/2.                                                                       |
| **Dragon - Naga Langit Murka**         | 4                | Kartu Ritual/finisher; contoh efek area 5 damage.                                                                      |
| **Heaven - Ambil Paksa 3 Kartu Class** | Aksi/HP          | Mengambil 3 kartu dengan biaya 2 HP pada contoh. Detail aturan belum final.                                            |
| **Heaven - Embun Suci**                | 2                | Memulihkan 2 HP.                                                                                                       |
| **Heaven - Cahaya Langit**             | 3                | Memulihkan 3 HP.                                                                                                       |
| **Joker - Lempar Koin Gila**           | 2                | Gamble x2; peluang ditampilkan. Efek dasar 2 area + modifier menjadi 3, lalu digandakan menjadi 6 pada hasil berhasil. |

## Ritual Dragon

Ritual adalah progres bertahap yang membuka kartu kuat. Dalam contoh: Cakar Naga mengisi Ritual 1/2; Hembusan Api menyelesaikan progres menjadi 2/2; Naga Langit Murka kemudian siap digunakan. Pemicu, batas penyimpanan progres, apakah ritual bisa diganggu, dan kapan kartu finisher boleh dimainkan masih perlu ditentukan.

> **CONTOH BUKAN DAFTAR FINAL**
>
> Nama kartu dan angka pada tabel dipertahankan dari skenario yang diberikan untuk menjelaskan identitas kelas. Efek, biaya, damage, dan balance dapat berubah saat playtest.

**06 / BUILD CARD, GAMBLING, DAN CRAFTING**

# Peran Build Card

Build Card adalah lapisan pengembangan di atas Main Card. Build Card tidak diberikan otomatis saat pemain mulai. Pemain mendapatkannya selama pertandingan melalui gambling dan bonus Biggest Strike. Build Card dapat langsung dimainkan sebagai Raw atau disimpan untuk crafting.

## Jalur mendapatkan Build Card

| **Jalur**          | **Konsep**                                                                                                    | **Hal yang belum ditetapkan**                                                                |
|--------------------|---------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------|
| **Gambling**       | Build Card dapat diperoleh melalui mekanik gambling. Pemain mengambil risiko untuk memperoleh kartu tambahan. | Bentuk taruhan, peluang, biaya, pool hadiah, dan apakah jalur ini memakai Card Exchange 1:1. |
| **Biggest Strike** | Pemain yang menghasilkan strike terbesar memperoleh bonus 1 Build Card.                                       | Definisi strike terbesar, cara hitung damage, efek pertahanan, serangan area, dan tie-break. |

## Biggest Strike

Biggest Strike merupakan penghargaan performa serangan dalam ronde. Idenya adalah pemain yang berhasil menghasilkan serangan paling besar memperoleh satu Build Card sebagai bonus. Ini memberi alasan untuk mengejar momen serangan kuat, bukan hanya bertahan sampai akhir.

*Catatan kapasitas: pemain mengeluarkan kartu dari tangan saat melakukan serangan, sehingga biasanya tercipta ruang di hand untuk menerima kartu bonus. Namun, ruang di tangan dan ruang Deck Slot adalah dua hal berbeda. Jika deck aktif sudah penuh, penempatan Build Card ke deck perlu diatur pada fase pengelolaan deck atau melalui ruang koleksi/reward.*

## Crafting Build Card

1. Pemain memiliki satu atau lebih Raw Build Cards.
2. Pemain memilih dua atau lebih Build Cards yang ingin dijadikan bahan crafting.
3. Kartu bahan dikonsumsi dan diganti dengan satu kartu hasil sesuai resep.
4. Kartu hasil tetap merupakan Build Card, tetapi memiliki efek baru atau gabungan.
5. Crafting dapat mengurangi jumlah slot yang digunakan dan membuka ruang untuk kartu lain.

> **CONTOH KONSEP CRAFTING**
>
> EMBER + GUARD → FLAME GUARD. Ini hanya contoh untuk menggambarkan raw-to-crafted. Resep dan efek nyata belum ditetapkan.

## Waktu crafting

Belum diputuskan apakah crafting boleh dilakukan kapan saja, hanya saat giliran sendiri, atau di antara ronde. Untuk menjaga tempo pertarungan, crafting pada fase persiapan/antar-ronde dapat diuji terlebih dahulu, tetapi belum menjadi aturan final.

**07 / BERTAHAN HIDUP, KEMENANGAN, DAN HADIAH**

# HP, eliminasi, dan Last Stand

Pemain memulai dengan 20 HP dan tidak dapat melebihi batas maksimum 20 HP. Damage mengurangi HP; healing memulihkan HP sampai batas maksimum. Serangan area mengenai semua lawan yang menjadi target, sedangkan efek pertahanan dan Round Modifier dapat mengubah hasil akhir.

> **LAST STAND**
>
> Ketika HP pemain mencapai 0, pemain masuk Last Stand dan memperoleh satu aksi terakhir sebelum status akhirnya ditentukan. Jika aksi tersebut membuat pemain bertahan kembali (misalnya memulihkan HP), ia dapat tetap berada dalam pertarungan. Jika tidak, pemain tereliminasi. Urutan penyelesaian Last Stand terhadap giliran dan penutupan ronde masih perlu ditentukan.

## Kondisi kemenangan

Arah kemenangan yang digunakan dalam konsep adalah pemain terakhir yang masih bertahan menjadi pemenang. Pertarungan berlanjut selama masih ada pemain yang hidup. Apakah permainan memakai satu match panjang, beberapa ronde dengan pemenang ronde, atau sistem skor antarronde belum diputuskan.

## Hadiah dan ekonomi kosmetik

- Koin diperoleh dari bermain/menyelesaikan pertandingan.

- Koin hanya digunakan untuk kosmetik: desain kartu, efek kartu/serangan, tema meja, dan gaya karakter.

- Tidak ada pembelian yang memberi keunggulan statistik atau kekuatan kompetitif (No Pay-to-Win).

- Main Lagi ×2 pernah diusulkan sebagai opsi setelah pemenang muncul untuk menggandakan poin/hadiah ronde berikutnya. Statusnya masih opsional dan belum final.

## Hal yang tidak dipakai lagi

| **Sistem lama**                             | **Status**                                                                                                                       |
|---------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------|
| **STOP / CONTINUE**                         | Dihapus; risiko muncul langsung melalui Gamble, keputusan kartu, HP, dan pertarungan.                                            |
| **Shared Challenge / Three Contracts**      | Tidak lagi menjadi tujuan utama permainan.                                                                                       |
| **Mengacak kartu lawan sebagai aksi dasar** | Tidak dipakai sebagai aksi dasar. Jika ada manipulasi kartu lawan, lebih cocok ditempatkan sebagai efek kartu/Build Card khusus. |

**08 / CONTOH ALUR PERTANDINGAN TIGA PEMAIN**

# Skenario ilustratif: Raka, Dina, dan Tari

Contoh ini mempertahankan angka dan nama kartu yang muncul dari skenario awal. Ia membantu memperlihatkan bagaimana kelas, modifier, serangan area, healing, Gamble, dan Ritual berinteraksi. Ini bukan simulasi aturan final karena beberapa aturan draw dan Mana masih belum ditetapkan.

| **Pemain** | **Kelas** | **HP awal** | **Mana contoh** |
|------------|-----------|-------------|-----------------|
| **Raka**   | Dragon    | 20          | 2               |
| **Dina**   | Heaven    | 20          | 2               |
| **Tari**   | Joker     | 20          | 2               |

> **ROUND MODIFIER: ANGIN PANAS**
>
> Semua efek serangan area mendapatkan +1 damage kepada setiap lawan yang terkena.

## Urutan aksi

| **Aksi**             | **Peristiwa**                                                                                                                               | **HP setelah aksi (Raka / Dina / Tari)** |
|----------------------|---------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------|
| **1. Raka**          | Cakar Naga [2]. Ritual menjadi 1/2. Damage 2 + 1 Angin Panas = 3 ke setiap lawan.                                                         | 20 / 17 / 17                             |
| **2. Dina**          | Ambil Paksa 3 Kartu Class: -2 HP (17→15), lalu Embun Suci [2] memulihkan +2 HP (15→17).                                                   | 20 / 17 / 17                             |
| **3. Tari**          | Lempar Koin Gila [2], Gamble berhasil. Damage area 2 + 1 = 3, lalu x2 = 6 kepada setiap lawan.                                            | 14 / 11 / 17                             |
| **4. Raka**          | Hembusan Api [3]. Ritual menjadi 2/2. Damage area 3 + 1 = 4 ke lawan. Naga Langit Murka siap digunakan.                                   | 14 / 7 / 13                              |
| **5. Dina dan Tari** | Dina memakai Cahaya Langit [3], heal +3 (Dina 7→10). Tari memakai serangan area [2], damage 2 + 1 = 3 ke lawan (Raka 14→11; Dina 10→7). | 11 / 7 / 13                              |
| **6. Raka**          | Naga Langit Murka [4], damage area 5 kepada setiap lawan.                                                                                 | 11 / 2 / 8                               |

*PENTING: Angka HP di tabel ini mengikuti urutan hitung dari skenario awal: Dina mulai gilirannya pada 17 HP, membayar 2 HP, lalu pulih 2 HP; serangan Tari berikutnya mengenai Raka dan Dina; kemudian Dina heal sebelum Tari menyerang lagi. Pada akhir contoh, belum ada pemain yang mencapai 0 HP, sehingga Last Stand belum benar-benar terpicu.*

## Apa yang terlihat dari contoh ini?

- Dragon membangun ancaman melalui beberapa serangan dan progres Ritual sebelum mengaktifkan finisher.

- Heaven dapat memulihkan HP dan menggunakan pengorbanan HP untuk mencari kartu yang lebih cocok.

- Joker dapat menggandakan hasil Gamble, tetapi peluang serta konsekuensi gagalnya harus didefinisikan.

- Round Modifier mengubah nilai serangan dan membuat keputusan pemain berbeda dari ronde biasa.

**09 / HAL YANG PERLU DIRINCI BERIKUTNYA**

# Daftar aturan yang belum final

Bagian ini bukan daftar pertanyaan untuk dijawab satu per satu sekarang. Ini adalah catatan kerja agar pengembangan selanjutnya fokus pada aturan yang benar-benar dibutuhkan untuk membuat prototype playable.

| **Area**                 | **Yang perlu diputuskan sebelum build/test**                                                                                                 |
|--------------------------|----------------------------------------------------------------------------------------------------------------------------------------------|
| **Turn structure**       | Berapa aksi per giliran; apakah Card Exchange memakai aksi; kapan pemain boleh menggunakan Build Card.                                       |
| **Mana**                 | Kapan Mana bertambah; apakah Mana diisi ulang setiap giliran; batas maksimal Mana; apakah Mana yang tidak terpakai disimpan.                 |
| **Draw & discard**       | Kapan refill 4 kartu terjadi; dari pile mana draw diambil; kapan discard diacak kembali; apakah Main Card yang dipakai selalu masuk discard. |
| **Hand vs Deck Slots**   | Hubungan 7 kartu maksimum di tangan dengan usulan 7 Deck Slots; apakah Deck Slot adalah loadout, deck list, atau kapasitas kartu aktif.      |
| **Card Exchange**        | Apakah pertukaran 1:1 mengeluarkan kartu random dari pool Main Card, Build Card, atau pool gabungan; batas dan timing penggunaan.            |
| **Build Card rewards**   | Apa bentuk gambling untuk memperoleh Build Card; peluang; pilihan hadiah; kapan reward diberikan.                                            |
| **Biggest Strike**       | Cara menghitung strike terbesar: damage total, damage ke satu target, damage setelah pertahanan, serangan area, dan kondisi seri.            |
| **Crafting**             | Resep, jumlah bahan, hasil, batas rarity/kelangkaan, biaya, serta waktu crafting.                                                            |
| **Class & card balance** | Daftar Main Card per kelas, biaya Mana, damage, healing, shield, efek, dan counter.                                                          |
| **Ritual**               | Progres, syarat, kapan siap, apakah bisa hilang/ditahan, dan waktu penggunaan finisher.                                                      |
| **Last Stand**           | Kapan aksi terakhir dilakukan, apa yang bisa dimainkan, dan kapan pemain resmi tereliminasi.                                                 |
| **Match structure**      | Jumlah pemain, jumlah ronde, kondisi akhir, sistem skor jika memakai pemenang ronde, dan rematch x2.                                         |

## Urutan kerja yang disarankan

1. Kunci aturan giliran, Mana, penggunaan kartu, dan draw agar permainan bisa berjalan tanpa celah dasar.
2. Buat satu set Main Card kecil untuk Dragon, Heaven, dan Joker sebagai prototype awal.
3. Buat beberapa Build Card Raw dan dua-tiga resep crafting sederhana.
4. Implementasikan Round Modifier, Biggest Strike, dan Last Stand.
5. Simulasikan beberapa match 3 pemain; ukur apakah ada kelas, kartu, atau strategi yang terlalu dominan.

> **PRINSIP PENGEMBANGAN**
>
> Utamakan prototype yang bisa dimainkan. Tambahkan kartu dan variasi setelah alur dasar berjalan. Angka, kartu, dan efek dalam dokumen ini adalah baseline kerja yang dapat diuji dan disesuaikan.

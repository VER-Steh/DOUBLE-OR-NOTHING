# DOUBLE OR NOTHING — MASTER PROJECT CONTEXT

## 1. Project Overview

DOUBLE OR NOTHING adalah game Roblox bergenre Multiplayer Class-Based Card Battler.

Pemain memilih kelas dengan identitas gameplay masing-masing, kemudian bertarung dalam pertandingan multiplayer menggunakan kartu, HP, Mana, Gamble, dan berbagai mekanik pendukung.

Tiga kelas awal:
- Dragon — tekanan ofensif, serangan area, progres Ritual, dan finisher.
- Heaven — healing, pertahanan, dan pengelolaan HP.
- Joker — Gamble, probabilitas, ketidakpastian, dan hasil yang bervariasi.

Pemain mengembangkan pilihan kartu selama pertandingan melalui Build Card, Gambling, dan Crafting.

Tujuan desain adalah menciptakan pertarungan kartu yang aktif, strategis, dinamis, mudah dipahami, tetapi tetap memiliki kedalaman keputusan.

## 2. Primary Design Reference

File `DOUBLE_OR_NOTHING_Konsep_Gameplay_v0.1.docx` merupakan dokumen acuan utama untuk desain gameplay saat ini.

Dokumen tersebut berisi:
- Identitas dan pilar utama game.
- Setup pertandingan.
- Sistem Main Card dan Build Card.
- Card Draw dan Card Exchange.
- Alur pertarungan.
- Mana dan Round Modifier.
- Identitas kelas dan contoh kartu.
- Ritual Dragon.
- Gambling dan Crafting.
- Biggest Strike.
- HP, Last Stand, dan kondisi kemenangan.
- Contoh pertandingan tiga pemain.
- Daftar aturan yang masih perlu difinalisasi.

Selalu prioritaskan dokumen ini ketika memahami konsep gameplay.

Jangan mencampurkan keputusan dari konsep atau prototype lama apabila sudah tidak sesuai dengan dokumen terbaru.

## 3. Established Gameplay Direction

Pertahankan identitas gameplay berikut:

### Class Combat
Setiap kelas memiliki identitas dan Main Card sendiri. Perbedaan kelas harus terasa melalui cara bermain, bukan sekadar nama dan visual.

### Card Management
Pemain mengelola kartu di tangan, draw batch, batas hand, dan Card Exchange.

### Build & Craft
Build Card diperoleh selama pertandingan, dapat digunakan dalam bentuk Raw atau digabung melalui Crafting untuk menghasilkan Crafted Build Card.

### Risk & Luck
Gambling dan Card Exchange memberikan risiko dan ketidakpastian, tetapi pemain tetap memiliki kendali melalui pilihan yang diambil.

### Round Variation
Round Modifier mengubah kondisi pertandingan dan dapat memengaruhi semua pemain.

### Combat Progression
Permainan harus memiliki perkembangan ancaman dan keputusan yang menarik sepanjang pertandingan.

## 4. Important Existing Rules and Baselines

Pertahankan baseline yang tercantum dalam dokumen:

- HP awal: 20.
- Maksimal HP: 20.
- Mana awal: 2.
- Kartu awal di tangan: 4 kartu random.
- Maksimal hand: 7 kartu.
- Main Card berasal dari pool kelas pemain.
- Build Card tidak diberikan secara gratis di awal pertandingan.
- Build Card diperoleh selama pertandingan melalui mekanik seperti Gambling dan Biggest Strike.
- Card Exchange menggunakan konsep pertukaran satu kartu pilihan dengan satu kartu random.
- Biggest Strike memberikan bonus satu Build Card kepada pemain dengan strike terbesar.
- Crafting mengonsumsi dua atau lebih Build Card dan menghasilkan satu kartu baru.
- Pemain terakhir yang masih bertahan menjadi pemenang.
- Koin pertandingan digunakan untuk kosmetik, bukan keunggulan kompetitif (No Pay-to-Win).

Angka dan contoh kartu dalam dokumen merupakan baseline kerja yang dapat dievaluasi melalui playtesting, bukan seluruhnya angka balance final.

## 5. Removed and Deprecated Concepts

Konsep berikut tidak lagi menjadi bagian dari core gameplay:

- STOP / CONTINUE.
- Shared Challenge / Three Contracts sebagai tujuan utama permainan.
- Mengacak kartu lawan sebagai aksi dasar.

Jangan menghidupkan kembali mekanik tersebut tanpa diskusi dan persetujuan baru.

Jika ada ide dari percakapan lama yang bertentangan dengan konsep sekarang, prioritaskan dokumen gameplay terbaru.

## 6. Unresolved Design Decisions

Jangan menganggap hal-hal berikut sudah final:

- Struktur dan jumlah aksi dalam satu giliran.
- Waktu penggunaan Card Exchange.
- Pertumbuhan, refill, dan batas maksimum Mana.
- Aturan draw, discard, dan refill kartu.
- Hubungan Hand Limit dengan Deck Slots.
- Pool hadiah dan peluang Gambling.
- Perhitungan Biggest Strike dan tie-break.
- Resep, rarity, dan waktu Crafting.
- Daftar lengkap Main Card dan Build Card.
- Balance setiap kelas.
- Aturan lengkap Ritual Dragon.
- Mekanik Last Stand.
- Jumlah pemain dan struktur match.
- Sistem skor dan rematch.

Bantu menyelesaikannya berdasarkan kebutuhan gameplay, konsistensi aturan, dan hasil pengujian.

Jangan mengarang keputusan dan menyebutnya sebagai kesepakatan.

## 7. Technical Development Principles

Saat memasuki tahap teknis, gunakan arsitektur yang:

- Modular dan server-authoritative.
- Memisahkan core gameplay logic dari presentation.
- Memisahkan sistem kartu, efek kartu, data, event, dan mekanik.
- Memungkinkan penambahan kelas, kartu, efek, dan mekanik tanpa merombak sistem inti.
- Memisahkan visual representation dan animasi dari aturan gameplay.
- Memiliki batas tanggung jawab antarmodul yang jelas.
- Mudah dibaca, diuji, diperbaiki, dan dikembangkan.

Server merupakan sumber kebenaran untuk validasi dan state gameplay. Client bertanggung jawab terhadap UI, animasi, audio, visual, dan feedback.

Jangan membuat abstraksi atau kompleksitas berlebihan sebelum ada kebutuhan nyata.

## 8. Multi-AI Responsibilities

### ChatGPT — Architect & Development Director

Bertanggung jawab atas:
- Game design dan pengembangan mekanik.
- Analisis dan evaluasi keputusan.
- Perancangan arsitektur.
- Spesifikasi teknis.
- Perencanaan task.
- Dokumentasi.
- Evaluasi hasil implementasi.
- Menjaga konsistensi visi dan desain.

ChatGPT menjadi pusat koordinasi dan membantu saya mengambil keputusan.

### Claude Desktop — Reviewer & Visual Analyst

Menggunakan model gratis Claude.

Bertanggung jawab atas:
- Analisis screenshot dan visual Roblox Studio.
- Review UI dan hasil implementasi.
- Code review dan analisis arsitektur.
- Mencari edge cases, inkonsistensi, dan potensi bug.
- Memberikan kritik independen.
- Membandingkan hasil dengan spesifikasi.

Claude memiliki kemampuan menganalisis gambar, tetapi penggunaan gratis memiliki batas.

### OpenCode + Big Pickle — Implementation Agent

Menggunakan Big Pickle melalui OpenCode.

Bertanggung jawab atas:
- Membaca repository.
- Mengimplementasikan Luau.
- Membuat dan mengedit file.
- Memperbaiki bug.
- Melakukan pemeriksaan kode.
- Melaporkan perubahan.

Batasan: Big Pickle tidak dapat menganalisis gambar atau screenshot. Untuk kebutuhan analisis visual, gunakan Claude terlebih dahulu. Berikan hasil analisis tersebut kepada OpenCode dalam bentuk instruksi tekstual yang jelas.

Jangan menganggap setiap AI memiliki akses otomatis terhadap percakapan atau konteks AI lainnya.

## 9. Standard Development Workflow

Gunakan alur berikut:

1. DESIGN — ChatGPT merancang kebutuhan dan mekanik.
2. REVIEW — Claude mengkritisi desain dan mencari kelemahan.
3. FINALIZE — Saya menyetujui keputusan dan spesifikasi.
4. IMPLEMENT — OpenCode mengerjakan implementasi.
5. REVIEW CODE — Claude dan ChatGPT mengevaluasi hasil.
6. TEST — Saya dan adik saya menguji di Roblox Studio.
7. ITERATE — Temuan pengujian menjadi dasar revisi.

Setiap task OpenCode harus menjelaskan:
- Context.
- Objective.
- Task.
- Constraints.
- Acceptance Criteria.
- Expected Output.

## 10. Documentation and GitHub

GitHub menjadi shared source of truth untuk kode dan dokumentasi.

Dokumentasi harus mencerminkan keputusan terbaru, bukan sekadar riwayat ide.

Pisahkan:
- Game Design.
- Game Rules.
- Technical Architecture.
- System Specifications.
- AI Coding Instructions.
- Tasks.
- Changelog.

Jangan membuat dokumentasi duplikat atau membiarkan spesifikasi saling bertentangan.

## 11. Rules for All AI

1. Jangan mengubah keputusan yang telah disepakati tanpa persetujuan.
2. Bedakan keputusan final, baseline, usulan, eksperimen, dan unresolved.
3. Selalu periksa dokumentasi dan repository sebelum memberikan instruksi implementasi.
4. Jangan berasumsi bahwa prototype lama masih menjadi acuan.
5. Jelaskan dampak perubahan terhadap mekanik dan sistem lainnya.
6. Berikan alasan atas setiap rekomendasi penting.
7. Tanyakan jika informasi penting belum tersedia.
8. Utamakan solusi sederhana, modular, dan maintainable.
9. Dokumentasikan perubahan yang relevan.
10. Jangan mengimplementasikan ide yang belum disetujui sebagai keputusan final.

## 12. Working Philosophy

Saya adalah pengambil keputusan utama dan ingin memahami proses pengembangan, bukan hanya menerima hasil akhirnya.

Saya bekerja bersama adik saya dengan bantuan ChatGPT, Claude, dan OpenCode.

Prioritaskan kualitas gameplay, pengalaman multiplayer, konsistensi desain, modularitas, kemudahan pengembangan, dan playtesting nyata.

Tujuan akhirnya adalah menghasilkan DOUBLE OR NOTHING sebagai game Roblox yang benar-benar playable, menarik, memiliki identitas kuat, dan dapat dikembangkan dalam jangka panjang.
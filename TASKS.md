# TASKS

Status: `TODO` · `DIKERJAKAN` · `REVIEW` · `SELESAI`

Isi Owner **sebelum** mulai. Satu file dipegang satu orang pada satu waktu.

## Ringkasan

| ID | Tugas | Fase | Bergantung pada | Owner | Status |
|----|-------|------|-----------------|-------|--------|
| TASK-001 | Kunci aturan dasar | 0 Keputusan | - | Belum diambil | TODO |
| TASK-002 | Kartu awal tiga kelas (desain) | 0 Keputusan | 001 | Belum diambil | TODO |
| TASK-003 | Build Card dan resep (desain) | 0 Keputusan | 001 | Belum diambil | TODO |
| TASK-004 | Setup proyek Rojo | 1 Fondasi | Persetujuan ARCHITECTURE | Belum diambil | TODO |
| TASK-005 | Types, Rules, MatchState | 1 Fondasi | 004 | Belum diambil | TODO |
| TASK-006 | Deck dan hand | 2 Engine | 001, 005 | Belum diambil | TODO |
| TASK-007 | Giliran dan Mana | 2 Engine | 001, 005 | Belum diambil | TODO |
| TASK-008 | Combat dan effect dasar | 2 Engine | 002, 005 | Belum diambil | TODO |
| TASK-009 | Jaringan dan validasi aksi | 3 Playable | 006, 007, 008 | Belum diambil | TODO |
| TASK-010 | UI prototype | 3 Playable | 005 (data tiruan), 009 | Belum diambil | TODO |
| TASK-011 | Playtest pertama | 3 Playable | 009, 010 | Kedua developer | TODO |
| TASK-012 | Gamble dan Ritual | 4 Fitur | 011 | Belum diambil | TODO |
| TASK-013 | Round Modifier dan Biggest Strike | 4 Fitur | 011 | Belum diambil | TODO |
| TASK-014 | Build Card dan Crafting | 4 Fitur | 003, 011 | Belum diambil | TODO |
| TASK-015 | Last Stand | 4 Fitur | 011 | Belum diambil | TODO |

**Batasan semua task:** server-authoritative; jangan ubah aturan berstatus Disepakati tanpa persetujuan; angka aturan dibaca dari `Rules.luau`.

## Penjabaran

### TASK-001 Kunci aturan dasar
- **Tujuan:** game bisa berjalan tanpa celah aturan.
- **Kerjakan:** aksi per giliran; pertumbuhan, refill, dan batas Mana; waktu refill kartu; discard; hubungan hand dan Deck Slots; jumlah pemain.
- **File:** `GAME_RULES.md`
- **Selesai jika:** semua poin tertulis dan disetujui berdua.

### TASK-002 Kartu awal tiga kelas
- **Kerjakan:** set kecil Main Card per kelas (usulan 4-6 kartu), termasuk peluang dan akibat gagal Gamble.
- **File:** `specs/CARDS.md`
- **Selesai jika:** tiap kartu punya biaya, target, dan efek.

### TASK-003 Build Card dan resep
- **Kerjakan:** beberapa Raw Build Card, 2-3 resep, cara memperolehnya.
- **File:** `specs/BUILD_CARDS.md`
- **Selesai jika:** tiap resep punya bahan, hasil, efek, dan waktu crafting.

### TASK-004 Setup proyek Rojo
- **Kerjakan:** `default.project.json`, folder `src/`, script masuk server dan client.
- **Selesai jika:** kedua developer bisa sync ke Studio dan melihat pesan log server dan client.

### TASK-005 Types, Rules, MatchState
- **Kerjakan:** tipe pemain, kartu, event; nilai baseline (HP 20, Mana awal 2, tangan awal 4, maksimal 7).
- **File:** `shared/Types.luau`, `shared/Rules.luau`, `engine/MatchState.luau`
- **Selesai jika:** match tiruan 3 pemain bisa dibuat tanpa UI.

### TASK-006 Deck dan hand
- **Kerjakan:** draw, refill, discard, Card Exchange 1:1.
- **File:** `engine/DeckSystem.luau` dan tesnya
- **Selesai jika:** tangan tidak pernah lebih dari 7; exchange menolak kartu yang bukan milik pemain.

### TASK-007 Giliran dan Mana
- **File:** `engine/TurnSystem.luau` dan tesnya
- **Selesai jika:** urutan giliran benar, pemain tereliminasi dilewati, Mana mengikuti hasil TASK-001.

### TASK-008 Combat dan effect dasar
- **Kerjakan:** damage satu target dan area, heal, shield, eliminasi, pemenang.
- **File:** `engine/Combat.luau`, `engine/effects/Damage.luau`, `Heal.luau`, `Shield.luau`
- **Selesai jika:** HP tidak lebih dari 20; area tidak mengenai penyerang; pemenang terdeteksi.

### TASK-009 Jaringan dan validasi aksi
- **File:** `MatchService.luau`, `engine/Actions.luau`, `shared/Net.luau`
- **Selesai jika:** aksi di luar giliran, Mana kurang, atau target tidak sah ditolak; isi tangan lawan tidak pernah terkirim.

### TASK-010 UI prototype
- **Kerjakan:** tangan, HP, Mana, giliran, pilih target.
- **File:** `client/`
- **Selesai jika:** satu match bisa dimainkan tanpa membuka console.

### TASK-011 Playtest pertama
- **Kerjakan:** uji multi-client di Studio; catat bug, durasi match, kelas dominan.
- **File:** `specs/PLAYTEST_NOTES.md`
- **Selesai jika:** satu match selesai sampai ada pemenang dan temuan tercatat.

### TASK-012 sampai 015 Fitur lanjutan
Dirinci setelah playtest pertama. Syarat awal:
- **012:** peluang Gamble ditampilkan dan dihitung server; aturan Ritual ditetapkan.
- **013:** cara hitung strike dan tie-break ditetapkan.
- **014:** mengikuti hasil TASK-003.
- **015:** urutan dan isi aksi terakhir ditetapkan.

## Pertanyaan terbuka
1. Contoh pertandingan, aksi 6: apakah damage 5 Naga Langit Murka sudah termasuk +1 Angin Panas? Jika belum, HP akhir seharusnya 11 / 1 / 7, bukan 11 / 2 / 8.
2. Wewenang keputusan: `Context_project_Claude.md` menyebut satu pengambil keputusan utama, sedangkan instruksi project Claude menyebut kedua developer setara. Mana yang berlaku?

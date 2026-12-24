# GAME RULES

Aturan yang sudah diputuskan di luar konsep v0.1. Konsep dasar ada di `GAME_DESIGN.md`.

## Disetujui 24 Desember 2026 (baseline, diuji lewat playtest)
Disetujui lewat chat oleh salah satu developer; developer lain perlu diberi tahu.

- **Aksi per giliran:** bebas selama Mana cukup.
- **Mana:** giliran pertama 2, naik 1 tiap giliran sendiri, maksimal 6, diisi penuh tiap awal giliran (sisa tidak disimpan).
- **Refill:** di awal giliran, jika tangan kosong, ambil 4 kartu.

## Belum diputuskan
Discard dan tumpukan kartu, hubungan hand dengan Deck Slots, jumlah pemain, timing dan batas Card Exchange.

## Asumsi sementara di kode (bukan kesepakatan)
- Kartu diambil acak dari pool kelas dengan pengembalian, tanpa discard.
- Card Exchange mengambil dari pool Main Card kelas sendiri.
- Urutan giliran mengikuti urutan pemain saat match dibuat.

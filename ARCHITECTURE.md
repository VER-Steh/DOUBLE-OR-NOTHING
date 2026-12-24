# ARCHITECTURE (Usulan v0.1)

> Status: **usulan**, belum disetujui kedua developer. Fondasi kode (TASK-004, 005) sudah ada dan menunggu review.

## Prinsip
1. Server memegang seluruh state dan validasi.
2. Client hanya mengirim **niat** (mis. "mainkan kartu X ke target Y"), bukan hasil.
3. Logika game tidak bergantung pada UI, animasi, atau objek di Workspace.
4. Kartu berupa **data**; perilaku berada di modul **effect**.
5. Aturan yang belum final ditaruh di `Rules.luau`, tidak ditulis mati di logika.

## Tooling (usulan)
Rojo untuk sinkronisasi repo ke Roblox Studio, agar kode bisa di-review lewat Git. Selama memakai Rojo, script diedit di file repo, bukan di Studio.

## Struktur folder

    default.project.json
    src/
      shared/                  -> ReplicatedStorage
        Types.luau             tipe data bersama
        Rules.luau             HP, Mana, hand, draw, dll.
        Net.luau               nama dan bentuk pesan Remote
        cards/
          init.luau            registry kartu
          Dragon.luau
          Heaven.luau
          Joker.luau
          Build.luau
          Recipes.luau
      server/                  -> ServerScriptService
        Main.server.luau       titik masuk
        MatchService.luau      lobby, pemain, Remote
        engine/                logika murni
          MatchState.luau
          TurnSystem.luau
          Actions.luau         validasi aksi
          DeckSystem.luau      draw, discard, exchange
          Combat.luau          damage, heal, shield, Last Stand
          Modifiers.luau
          BiggestStrike.luau
          Crafting.luau
          effects/             Damage, Heal, Shield, Gamble, Ritual
      client/                  -> StarterPlayerScripts
        Main.client.luau
        controllers/           input dan penerima state
        ui/                    HandView, PlayerPanel, TurnBanner
        fx/                    animasi dan suara
    tests/                     uji logika engine

## Alur satu aksi

    Client: kirim niat
      -> MatchService: cek pengirim dan bentuk data
      -> Actions: cek giliran, kepemilikan kartu, Mana, target
      -> effects: ubah MatchState, hasilkan daftar event
      -> Modifiers / BiggestStrike / Combat memproses event
      -> MatchService: kirim state dan event ke client
      -> Client: tampilkan UI dan animasi

## Aturan teknis
- **Informasi tersembunyi:** isi tangan hanya dikirim ke pemiliknya. Lawan hanya menerima jumlah kartu.
- **Acak:** memakai `Random` di server yang bisa diberi seed, agar Gamble dan draw bisa diuji ulang.
- **ID unik:** tiap kartu di tangan punya `instanceId`, sehingga kartu kembar tidak tertukar.
- **Remote:** validasi tipe, batasi frekuensi, tolak aksi di luar giliran.
- **Pemain keluar:** harus ditangani tanpa membuat giliran macet.

## File bersama (rawan konflik)
`Types.luau`, `Rules.luau`, `Net.luau`, `MatchState.luau`, `cards/init.luau`. Ubah hanya oleh satu orang pada satu waktu, dan beri tahu yang lain.

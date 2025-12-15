# iota_day_1

Proyek ini berisi contoh kontrak Move dan artefak build untuk workshop IOTA (day 1).

## Ringkasan

Folder ini menunjukkan alur dasar pengembangan dan build smart contract Move:

- `Move.toml` — konfigurasi paket Move.
- `build/` — hasil kompilasi, termasuk bytecode (`.mv`) dan debug/sources.
- `sources/` — kode sumber Move utama untuk latihan (mis. `iota_day_1.move`, `pizza_box.move`).
- `tests/` — test-suite dalam bahasa Move untuk kontrak ini.

## Prasyarat

- IOTA Smart Contracts / Move toolchain terinstal sesuai pedoman workshop.
- Node.js (hanya jika Anda menggunakan skrip deploy di level workspace/frontend).

## Cara build

1. Pastikan toolchain Move/IOTA tersedia di PATH.
2. Jalankan perintah build yang biasa Anda gunakan untuk proyek Move (contoh terserah toolchain Anda):

```bash
# contoh: gunakan perintah build milik toolchain local
move build
```

Setelah build selesai, artefak akan muncul di `build/iota_day_1/`.

## Menjalankan test

Jalankan test Move yang ada di folder `tests/` menggunakan runner test dari toolchain Anda. Contoh umum:

```bash
move test
```

## Deploy (opsional)

Jika ada skrip deploy di workspace (mis. `scripts/iota-deploy-wrapper.js` di project root atau pada paket frontend), ikuti instruksi skrip tersebut atau README pada folder frontend untuk langkah-langkah deploy ke testnet/devnet IOTA.

## Struktur penting

- `sources/` — tempat Anda mengedit kontrak.
- `build/iota_day_1/bytecode_modules/` — file `.mv` yang dapat dideploy.
- `build/iota_day_1/debug_info/` — informasi debugging untuk sourcemap/stack traces.

## Catatan

- README ini bersifat ringkas dan ditujukan sebagai pengantar untuk workshop day 1.
- Untuk integrasi frontend atau skrip helper lihat folder `pack-a-pizza` atau `scripts/` pada workspace root.

## Kontak / Referensi

- Lihat dokumentasi Move dan panduan workshop IOTA untuk detail lebih lanjut.

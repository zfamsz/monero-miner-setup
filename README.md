# Setup Miner Monero (XMRig) — PERSIAPAN

Disiapkan 28 Nov 2026. **Belum dijalankan, belum ada wallet.** Ini paket siap pakai untuk nanti, saat ada mesin yang layak.

## Hitungan jujur dulu (28 Nov 2026)

- Harga XMR: **~$430** (CoinMarketCap $430,71; kisaran sumber lain $404–$447).
- Network hashrate: **~6,1–6,27 GH/s**.
- Rumus: **~0,00007 XMR per kH/s per hari** (720 blok/hari × 0,6 XMR ÷ network hashrate).

| Mesin | Hashrate | Hasil/hari | Rupiah/hari* |
|---|---|---|---|
| Ryzen 9 7950X (desktop kelas atas) | ~27 kH/s | ~0,0019 XMR ≈ $0,82 | ~Rp13.000 |
| Ryzen 5 5600X (desktop menengah) | ~9,1 kH/s | ~0,0006 XMR ≈ $0,26 | ~Rp4.000 |
| VM ini (1,5 vCPU shared, optimis) | ~1–2 kH/s | ~0,0001 XMR ≈ $0,04 | ~Rp700 |

\*Kurs kira-kira Rp16.000/$, sebelum listrik & fee pool.

Artinya: **mining CPU itu receh, bukan penghasilan.** Desktop kelas atas pun cuma ~Rp13.000/hari kotor, belum listrik. Di VM ini cuma ~Rp700/hari — dan itu pun kotor.

## Kenapa Monero, bukan BTC/ETH

- **Bitcoin:** hanya bisa ditambang ASIC. CPU/GPU tidak ada peluang.
- **Ethereum:** sudah Proof-of-Stake sejak 2022, tidak bisa ditambang lagi.
- **Monero (RandomX):** satu-satunya koin besar yang memang dirancang untuk CPU. Itu sebabnya setup ini Monero.

## Isi paket ini

| File | Fungsi |
|---|---|
| `install-xmrig.sh` | Download XMRig v6.27.0 resmi (GitHub xmrig/xmrig) + ekstrak + cek `--version` |
| `config.json` | Konfigurasi XMRig: pool SupportXMR (TLS), alamat wallet MASIH PLACEHOLDER |
| `start-mining.sh` | Cek keamanan dulu (wallet sudah diisi? CPU cukup?) lalu jalankan miner |
| `xmrig.service` | Template systemd (opsional, untuk mesin yang nyala 24 jam) |
| `README.md` | File ini |

## Cara pakai (nanti, saat ada mesin)

1. **Bikin wallet Monero dulu.** Alamat Monero diawali huruf `4` (panjang 95 karakter). Bukan alamat `0xD31B` — itu alamat EVM, tidak bisa dipakai di sini. Pilihan: Cake Wallet (di HP) atau Feather Wallet (di desktop). Simpan seed phrase baik-baik, jangan dibagikan ke siapa pun.
2. **Isi alamat wallet ke `config.json`:** ganti `YOUR_MONERO_WALLET_ADDRESS` dengan alamat Monero kamu. Jangan ubah yang lain kalau tidak paham.
3. **Jalankan di mesin Linux:**
   ```bash
   ./install-xmrig.sh
   ./start-mining.sh
   ```
4. Cek statistik di dashboard pool (SupportXMR) dengan alamat wallet kamu. Payout masuk ke wallet setelah mencapai ambang payout pool — di hashrate kecil bisa berminggu-minggu, jadi sabar.

## Peringatan — baca sebelum jalan

1. **JANGAN jalankan di VM ini.** CPU di sini cuma 1,5 vCPU shared. Mining akan memakan semua CPU, semua kerjaan lain (Herman, cron, klaim harian) jadi lemot, dan ada risiko akun VM kena masalah. Setup ini disiapkan untuk mesin beneran nanti.
2. **JANGAN mining di HP.** Aplikasi "mining" di HP hampir semuanya palsu/scam — bukan mining beneran, cuma nonton iklan atau nyedot data. Satu-satunya hasil nyata famsz dulu dari referral situs mining Bitcoin, bukan dari mining-nya.
3. **Kebanyakan VPS sewa melarang mining di ToS.** Kalau suatu hari sewa VPS, baca dulu aturannya — akun bisa di-suspend.
4. **Listrik:** kalau listrik bayar sendiri, hitung dulu — di atas tarif ~Rp2.000–3.000/kWh, desktop biasa malah rugi. Mining CPU cuma masuk akal kalau listrik gratis/murah atau mesin memang sudah nyala terus.
5. **Pool:** default di sini SupportXMR (`pool.supportxmr.com:443`, TLS). Alternatif 0% fee: MoneroOcean. Jangan pakai pool yang minta deposit / connect wallet / KYC — itu bukan pool beneran.

## Status

- [x] XMRig v6.27.0 — URL download terverifikasi ada (28 Nov 2026)
- [x] `config.json` — valid JSON, sudah dicek
- [x] Script — sudah dicek sintaks (`bash -n`)
- [ ] Alamat wallet Monero — BELUM ADA, harus dibuat dulu
- [ ] Belum pernah dijalankan / dites mining — dites nanti di mesin yang layak

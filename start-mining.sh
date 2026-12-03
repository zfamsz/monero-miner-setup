#!/usr/bin/env bash
# Jalankan miner Monero (XMRig) — dengan cek keamanan dulu.
# Berhenti kalau: wallet belum diisi, binary belum ada, atau CPU terlalu kecil.
set -euo pipefail
cd "$(dirname "$0")"

# 1. Wallet harus sudah diisi (bukan placeholder)
if grep -q "YOUR_MONERO_WALLET_ADDRESS" config.json; then
  echo "BERHENTI: alamat wallet Monero di config.json masih placeholder."
  echo "Bikin wallet Monero dulu (Cake Wallet di HP / Feather Wallet di desktop),"
  echo "lalu ganti YOUR_MONERO_WALLET_ADDRESS dengan alamat Monero kamu (diawali huruf 4)."
  exit 1
fi

# 2. Binary harus ada
if [ ! -x ./xmrig ]; then
  echo "BERHENTI: ./xmrig belum ada. Jalankan ./install-xmrig.sh dulu."
  exit 1
fi

# 3. Peringatan CPU kecil (mis. VM ini: 1,5 vCPU) — jangan jalan di mesin berbagi
CORES="$(nproc)"
if [ "${CORES}" -le 2 ]; then
  echo "PERINGATAN: mesin ini cuma ${CORES} core. Mining di sini hampir tidak menghasilkan"
  echo "apa-apa dan akan memakan semua CPU (kerjaan lain jadi lemot)."
  echo "Tekan Ctrl+C dalam 10 detik untuk batal. Lanjut otomatis setelah itu..."
  sleep 10
fi

echo "==> Mulai mining Monero (Ctrl+C untuk berhenti)..."
exec ./xmrig --config=config.json

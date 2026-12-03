#!/usr/bin/env bash
# Install XMRig (Monero CPU miner) — PERSIAPAN, bukan menjalankan miner.
# Download resmi dari GitHub xmrig/xmrig, ekstrak, lalu cek --version.
# Dijalankan sekali di mesin Linux yang akan dipakai mining.
set -euo pipefail

VERSION="v6.27.0"
URL="https://github.com/xmrig/xmrig/releases/download/${VERSION}/xmrig-6.27.0-linux-static-x64.tar.gz"
INSTALL_DIR="${1:-$HOME/xmrig}"

echo "==> XMRig ${VERSION}"
echo "==> Install ke: ${INSTALL_DIR}"
mkdir -p "${INSTALL_DIR}"
cd "${INSTALL_DIR}"

if [ -x ./xmrig ]; then
  echo "==> xmrig sudah ada, cek versi:"
  ./xmrig --version | head -3
  exit 0
fi

echo "==> Download: ${URL}"
curl -fsSL -o xmrig.tar.gz "${URL}"

echo "==> Ekstrak..."
tar xzf xmrig.tar.gz --strip-components=1
rm -f xmrig.tar.gz

echo "==> Verifikasi (tidak mining, cuma cek versi):"
./xmrig --version | head -3
echo "==> Selesai. Lanjut: isi alamat wallet di config.json, lalu ./start-mining.sh"

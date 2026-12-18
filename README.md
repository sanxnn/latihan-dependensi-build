# Pertemuan 13 — Standar pengelolaan dependensi dan build

Gunakan Git Bash atau Linux. Versi praktikum tercantum di .nvmrc. Untuk nvm-windows gunakan nvm install 20.20.2 lalu nvm use 20.20.2. Gunakan Node 20 hanya untuk latihan sesuai modul.

## Pemeriksaan lokal

```bash
node -v
npm -v
npm ci
npm run lint
npm test
npm run build
(cd dist && sha256sum -c SHA256SUMS)
npm audit
npm run repro
bash scripts/compare.sh
npm start
```

Buka http://localhost:3000 lalu hentikan dengan Ctrl+C. Build menyalin sumber aplikasi ke dist dan membuat SHA-256. Dependensi tetap diperlukan saat menjalankan dist/index.js. Skrip repro memasang ulang node_modules dua kali dan membandingkan daftar hash file biasa berdasarkan jalur. npm install pembanding dijalankan di folder sementara dengan lockfile yang sama. Skrip compare menguji tiga spesifikasi Express di direktori terpisah tanpa menjalankan skrip instalasi paket lama.

## Docker

```bash
docker build -t latihan-app:1.0.0 .
docker build -t latihan-app:1.0.1 .
docker images latihan-app
docker run -d --name latihan13 -p 127.0.0.1:3000:3000 latihan-app:1.0.0
curl http://127.0.0.1:3000/
docker stop latihan13
docker rm latihan13
```

## CI dan bukti

Push main/develop dan pull request memicu empat job. Build mengunggah dist dengan identitas commit. Audit gagal untuk temuan high atau critical. Job Docker memeriksa dua tag dan respons HTTP. Verifikasi instalasi membandingkan dua checksum. Lihat docs/dependencies.md untuk kebijakan pembaruan dan docs/bukti untuk pengujian contoh di Linux. Bukti lokal ini belum mencakup GitHub Actions atau Docker.

Untuk simulasi kegagalan, buat branch baru dari main yang bersih. Tambahkan satu baris sintaks salah di akhir index.js lalu buat PR. Tunggu build gagal sebelum mengembalikan index.js dari main. Tambahkan catatan hasil ke README agar PR menyisakan perubahan. Push ulang dan simpan tautan serta tangkapan layar Actions.
Pipeline recovery test completed.

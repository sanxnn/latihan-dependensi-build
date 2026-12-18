# Keputusan dependensi

Express 4.22.3 menyediakan routing dan respons JSON. Proyek mengunci rilis ini setelah audit perbandingan dengan 4.18.2. ESLint hanya untuk pengembangan. Pengujian HTTP memakai node:test bawaan agar tidak memerlukan pustaka pengujian tambahan. Node 20 mengikuti kebutuhan praktikum, bukan rekomendasi produksi. Jadwalkan migrasi runtime yang masih didukung bersama ESLint sebelum pemakaian nyata.

## Kasus 1 — Dua versi libX

Service A dan B berbagi mesin, tetapi berjalan di dua container. Setiap service punya package.json, lockfile, direktori node_modules, dan image sendiri. Gunakan Dockerfile multi-stage di root sebagai pola untuk setiap konteks build. Periksa npm ls libX dalam masing-masing konteks sebelum build. Contoh pemetaan port dan konteks ada di compose.contoh.yml. Nama libX bersifat hipotetis. Template ini memerlukan kedua proyek asli.

Keputusan ini menghindari pemaksaan API v2 ke A dan memungkinkan rollback independen. Biayanya adalah pemeliharaan dua image dan pemantauan terpisah. Untuk dua paket JS murni tanpa konflik runtime, workspaces dapat lebih ringan. Hindari override lintas major sebelum uji kontrak.

## Pemeliharaan

Tinjau PR Dependabot mingguan. Gunakan cabang terpisah, periksa npm outdated, npm audit dan npm explain NAMA_PAKET. Coba npm audit fix --dry-run lalu perbaikan kompatibel. Periksa perubahan kedua manifest dengan git diff, jalankan npm ci, lint, tes, build, audit ulang dan uji container. Catat perubahan API dan rencana rollback. Commit package.json bersama package-lock.json. Versi mayor memerlukan tinjauan changelog dan pengujian migrasi.

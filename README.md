# Absensi TAAT · Enclosure Rev 7

Model OpenSCAD dan viewer 3D untuk memeriksa posisi komponen sebelum mencetak box. Body dan cover STL untuk cetak tidak menyertakan elektronik. Viewer menampilkan LCD, ESP32 + Expansion Board, MFRC522, Logic Level Converter, dan Buzzer sebagai bagian terpisah.

## Publikasikan ke GitHub Pages

1. Buka **Settings → Pages → Build and deployment → Source → GitHub Actions**.
2. Push perubahan ke `main`, atau jalankan **Actions → Build STL and publish viewer → Run workflow** pada `main`.
3. Buka URL dari job **deploy**. STL body dan cover juga tersedia sebagai artifact **enclosure-stl** pada halaman run. Pull request ke `main` hanya menjalankan build, tanpa deploy.

## Pratinjau lokal

Pasang Node.js 22 dan OpenSCAD CLI, lalu jalankan `node scripts/build-models.mjs` dari root repo. Build menghasilkan `web/models/` dari model asli, termasuk warna komponen untuk viewer. Folder hasil render tidak perlu di-commit. Jalankan server statis dengan root `web/` (misalnya buka `web/index.html` memakai **Live Server** di VS Code); jangan membuka HTML dengan `file://`. Viewer memerlukan browser dengan WebGL dan akses internet untuk memuat Three.js.

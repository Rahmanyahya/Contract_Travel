Product Requirements Document (PRD): Web Travel Berbasis Odoo
1. Latar Belakang
Aplikasi web travel berbasis Odoo dirancang untuk mempermudah proses pemesanan layanan travel antar kota, mengelola jadwal dan armada, serta memberikan notifikasi kepada driver. Sistem ini melibatkan tiga jenis pengguna: Customer, Admin, dan Driver, dengan fungsi spesifik untuk masing-masing peran.
2. Tujuan

Menyediakan platform pemesanan travel yang user-friendly untuk pelanggan.
Memungkinkan admin untuk mengelola jadwal, armada, harga, diskon, dan konfirmasi pembayaran.
Memberikan driver alat untuk menerima notifikasi, mengkonfirmasi penjemputan, dan melihat detail lokasi pelanggan.
Meningkatkan efisiensi operasional dan pengalaman pengguna melalui integrasi Odoo.

3. Pemangku Kepentingan

Customer: Pengguna akhir yang memesan layanan travel.
Admin: Pengelola sistem yang mengatur jadwal, armada, dan harga.
Driver: Supir yang menjalankan tugas penjemputan dan pengantaran.

4. Fitur Utama
4.1 Fitur untuk Customer

Registrasi dan Login:
Pengguna dapat mendaftar dengan email, nama, dan nomor telepon.
Login menggunakan email dan kata sandi.
Lupa kata sandi dengan opsi reset melalui email.


Pemesanan Travel:
Memilih kota asal dan tujuan dari daftar dropdown.
Memilih jadwal keberangkatan berdasarkan tanggal dan jam yang tersedia.
Input lokasi penjemputan spesifik (alamat lengkap) berdasarkan kota asal.
Menampilkan detail armada (nama armada, plat nomor, nomor telepon driver) setelah pemesanan.


Filter Pemesanan:
Filter berdasarkan kota asal, kota tujuan, tanggal, dan jam keberangkatan.
Opsi untuk memfilter berdasarkan harga (terendah-tertinggi) atau diskon.


Pembayaran:
Integrasi dengan gateway pembayaran (misalnya, transfer bank atau dompet digital).
Menampilkan rincian harga, termasuk diskon jika ada.
Konfirmasi pembayaran otomatis (dummy) setelah pelanggan mengunggah bukti pembayaran.


Riwayat Pemesanan:
Menampilkan daftar riwayat pemesanan dengan status (menunggu konfirmasi, dikonfirmasi, selesai, dibatalkan).
Detail pemesanan termasuk kota asal, tujuan, jadwal, armada, dan status penjemputan.



4.2 Fitur untuk Admin

Manajemen Jadwal:
Menambahkan, mengedit, atau menghapus jadwal travel (kota asal, kota tujuan, tanggal, dan jam keberangkatan).
Menetapkan armada dan driver untuk setiap jadwal.


Manajemen Harga dan Diskon:
Mengatur harga per rute (kota asal ke kota tujuan).
Menambahkan diskon (persentase atau nominal) untuk jadwal tertentu.


Manajemen Armada dan Driver:
Input data armada (nama armada, plat nomor, jenis kendaraan).
Input data driver (nama, nomor telepon, nomor SIM).
Merelasikan armada dengan driver untuk setiap jadwal.


Konfirmasi Pembayaran (Dummy):
Melihat bukti pembayaran yang diunggah pelanggan.
Tombol konfirmasi atau tolak pembayaran (simulasi proses manual).
Notifikasi ke pelanggan setelah konfirmasi pembayaran.



4.3 Fitur untuk Driver

Notifikasi Kerja:
Menerima notifikasi jadwal penjemputan (kota asal, tujuan, waktu, dan detail pelanggan).
Notifikasi dikirim melalui aplikasi atau email.


Konfirmasi Penjemputan:
Driver dapat mengkonfirmasi apakah pelanggan telah dijemput atau tidak.
Jika tidak dijemput, driver wajib mengisi alasan (misalnya, pelanggan tidak ada di lokasi).


Detail Lokasi:
Menampilkan lokasi penjemputan pelanggan (alamat lengkap) dan kota tujuan.
Opsi untuk melihat detail pemesanan (nama pelanggan, nomor telepon).



5. Spesifikasi Teknis

Platform: Odoo (versi terbaru, misalnya Odoo 17).
Modul Odoo:
Modul kustom untuk manajemen travel (pemesanan, jadwal, armada, driver).
Modul CRM untuk manajemen pelanggan.
Modul Website untuk antarmuka pelanggan.
Modul Notifikasi untuk driver.


Database:
PostgreSQL (default Odoo).
Tabel untuk pelanggan, jadwal, armada, driver, pemesanan, dan pembayaran.


Antarmuka Pengguna:
Frontend: Website Odoo untuk pelanggan, dashboard Odoo untuk admin, aplikasi mobile atau web sederhana untuk driver.
Desain responsif untuk mendukung desktop dan mobile.


Integrasi:
Gateway pembayaran (contoh: Midtrans atau Xendit untuk pasar Indonesia).
Notifikasi via email/SMS menggunakan modul Odoo terkait.


Keamanan:
Autentikasi pengguna dengan enkripsi kata sandi.
Hak akses berbasis peran (customer, admin, driver).
Perlindungan data pelanggan sesuai regulasi (misalnya, UU PDP Indonesia).



6. Alur Pengguna
6.1 Customer

Registrasi/login ke sistem.
Memilih kota asal dan tujuan, tanggal, dan jam keberangkatan.
Mengisi alamat penjemputan.
Melihat rincian harga dan diskon, lalu melakukan pembayaran.
Menerima konfirmasi pembayaran dan detail armada/driver.
Melihat riwayat pemesanan dan status penjemputan.

6.2 Admin

Login ke dashboard Odoo.
Menambahkan jadwal baru (kota, waktu, armada, driver).
Mengatur harga dan diskon untuk rute tertentu.
Mengelola data armada dan driver.
Memeriksa dan mengkonfirmasi pembayaran pelanggan.
Memantau status pemesanan dan penjemputan.

6.3 Driver

Menerima notifikasi jadwal melalui aplikasi/web.
Melihat detail pelanggan (lokasi penjemputan, tujuan, nama, nomor telepon).
Mengkonfirmasi penjemputan atau memasukkan alasan jika gagal menjemput.
Menyelesaikan tugas setelah pengantaran.

7. Kebutuhan Non-Fungsional

Performa: Sistem mampu menangani minimal 1.000 pemesanan per hari.
Skalabilitas: Dapat diperluas untuk menambah rute dan armada.
Keandalan: Uptime 99,9% untuk website pelanggan.
Usability: Antarmuka intuitif, waktu belajar <5 menit untuk pelanggan.
Bahasa: Bahasa Indonesia sebagai default, dengan opsi multibahasa di masa depan.

8. Asumsi dan Kendala

Asumsi:
Pengguna memiliki akses internet stabil.
Gateway pembayaran tersedia dan dapat diintegrasikan dengan Odoo.


Kendala:
Keterbatasan kustomisasi pada Odoo Community Edition (jika digunakan).
Ketergantungan pada penyedia gateway pembayaran untuk fitur dummy konfirmasi.



9. Rencana Pengembangan

Fase 1: Pengembangan modul pemesanan, manajemen jadwal, dan antarmuka pelanggan.
Fase 2: Integrasi pembayaran dan manajemen armada/driver.
Fase 3: Pengembangan fitur notifikasi driver dan konfirmasi penjemputan.
Fase 4: Pengujian, peluncuran, dan optimalisasi.

10. Metrik Keberhasilan

80% pelanggan dapat menyelesaikan pemesanan dalam waktu <3 menit.
95% pembayaran dikonfirmasi dalam waktu <1 jam.
90% driver mengkonfirmasi penjemputan dalam waktu <10 menit setelah jadwal.
Tingkat kepuasan pelanggan >85% berdasarkan survei.

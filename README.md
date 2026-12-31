
# 🏨 DATABASE PENGINAPAN HAJAR ASWAD

<p align="center">
  <img src="https://img.shields.io/badge/PROJECT-UAS%20SBD-blue?style=for-the-badge">
  <img src="https://img.shields.io/badge/Database-MySQL-orange?style=for-the-badge&logo=mysql">
  <img src="https://img.shields.io/badge/Language-SQL-success?style=for-the-badge">
</p>

<h3 align="center">Sistem Basis Data Penginapan Hajar Aswad</h3>

<p align="center">
  Database untuk pengelolaan kamar, registrasi tamu,
  dan rincian biaya penginapan.
</p>

---

## 👨‍💻 Identitas Mahasiswa

| Informasi | Keterangan |
|---|---|
| Nama | Rahmat Aditya |
| NIM | 202512010 |
| Program Studi | Teknik Informatika |
| Mata Kuliah | Sistem Basis Data |
| Jenis Proyek | Ujian Akhir Semester |

---

## 📌 Tentang Proyek

Database Penginapan Hajar Aswad merupakan proyek Ujian Akhir Semester mata kuliah Sistem Basis Data yang dirancang untuk mengelola informasi kamar, registrasi penginapan, serta rincian biaya selama tamu menginap.

Database ini dibuat menggunakan MySQL dengan struktur tabel yang saling berhubungan melalui Primary Key dan Foreign Key.

Tujuan proyek ini adalah menerapkan konsep perancangan database serta penggunaan SQL dalam pengelolaan data penginapan secara terstruktur.

---

## 🎯 Tujuan Proyek

- Merancang database penginapan yang terstruktur.
- Mengelola data kamar dan tarif penginapan.
- Menyimpan data registrasi check-in dan check-out.
- Mencatat rincian biaya selama tamu menginap.
- Menerapkan relasi antar tabel menggunakan Primary Key dan Foreign Key.
- Mengimplementasikan query SQL untuk pengolahan data.

---

## 🛠️ Teknologi yang Digunakan

| Teknologi | Fungsi |
|---|---|
| MySQL | Sistem manajemen database |
| SQL | Bahasa pengolahan database |
| phpMyAdmin | Antarmuka pengelolaan database |
| Laragon | Server lokal |
| GitHub | Dokumentasi dan penyimpanan proyek |

---

## 🗃️ Struktur Database

Nama database:

`db_penginapan_hajar_aswad`

Database ini memiliki 3 tabel utama.

### 1. Tabel `kamar`

Digunakan untuk menyimpan informasi kamar yang tersedia di penginapan.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| No_Kamar | INT | Primary Key |
| Kategori | VARCHAR(30) | Kategori kamar |
| Tempat_Tidur | VARCHAR(20) | Jenis tempat tidur |
| Fasilitas | VARCHAR(30) | Fasilitas kamar |
| Tarif | DECIMAL(12,2) | Harga kamar |

### 2. Tabel `registrasi`

Digunakan untuk menyimpan data registrasi penginapan dan waktu check-in serta check-out.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| ID_Registrasi | VARCHAR(20) | Primary Key |
| No_Kamar | INT | Foreign Key |
| Tgl_CheckIn | DATE | Tanggal check-in |
| Tgl_CheckOut | DATE | Tanggal check-out |
| Waktu_CheckIn | TIME | Waktu check-in |
| Waktu_CheckOut | TIME | Waktu check-out |

### 3. Tabel `detail_registrasi`

Digunakan untuk mencatat rincian biaya penginapan berdasarkan registrasi.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| ID_Registrasi | VARCHAR(20) | Foreign Key |
| No_Detail | INT | Nomor detail |
| Tanggal | DATE | Tanggal transaksi |
| Uraian | VARCHAR(50) | Rincian biaya |
| Qty | INT | Jumlah |
| Tarif | DECIMAL(12,2) | Harga satuan |
| Jumlah | DECIMAL(12,2) | Total biaya |

---

## 🔗 Relasi Database

```text
       KAMAR
         |
      No_Kamar (PK)
         |
         | 1 : N
         |
    REGISTRASI
         |
    ID_Registrasi (PK)
         |
         | 1 : N
         |
 DETAIL_REGISTRASI
```

### Keterangan Relasi

- Tabel `kamar` berhubungan dengan tabel `registrasi` melalui `No_Kamar`.
- Satu kamar dapat tercatat pada beberapa registrasi.
- Tabel `registrasi` berhubungan dengan tabel `detail_registrasi` melalui `ID_Registrasi`.
- Satu registrasi dapat memiliki beberapa rincian biaya.
- Primary Key digunakan sebagai identitas unik data.
- Foreign Key digunakan untuk menjaga hubungan antar tabel.

---

## 💻 Implementasi SQL

### 1. Menampilkan Data Kamar

```sql
SELECT * FROM kamar;
```

### 2. Menampilkan Data Registrasi

```sql
SELECT * FROM registrasi;
```

### 3. Menampilkan Detail Biaya

```sql
SELECT * FROM detail_registrasi;
```

### 4. Menampilkan Registrasi Beserta Kamar

```sql
SELECT
    registrasi.ID_Registrasi,
    kamar.No_Kamar,
    kamar.Kategori,
    kamar.Tarif,
    registrasi.Tgl_CheckIn,
    registrasi.Tgl_CheckOut
FROM registrasi
JOIN kamar
ON registrasi.No_Kamar = kamar.No_Kamar;
```

### 5. Menampilkan Rincian Biaya Penginapan

```sql
SELECT
    registrasi.ID_Registrasi,
    detail_registrasi.Tanggal,
    detail_registrasi.Uraian,
    detail_registrasi.Qty,
    detail_registrasi.Tarif,
    detail_registrasi.Jumlah
FROM registrasi
JOIN detail_registrasi
ON registrasi.ID_Registrasi =
   detail_registrasi.ID_Registrasi;
```

### 6. Menghitung Total Biaya Registrasi

```sql
SELECT
    ID_Registrasi,
    SUM(Jumlah) AS Total_Biaya
FROM detail_registrasi
GROUP BY ID_Registrasi;
```

---

## 📊 Data Database

Database ini memiliki data kamar dengan kategori Standar dan Superior, serta data registrasi dan rincian biaya penginapan.

Contoh data registrasi:

| ID Registrasi | No Kamar | Check-In | Check-Out |
|---|---|---|---|
| OBS-REG-01 | 114 | 02-06-2026 | 06-06-2026 |

Contoh rincian biaya:

| Uraian | Tarif |
|---|---:|
| Kamar Superior | Rp250.000 |
| Extra bed | Rp50.000 |

---

## 🚀 Cara Import Database

1. Jalankan Laragon.
2. Aktifkan MySQL.
3. Buka phpMyAdmin.
4. Buat atau pilih database `db_penginapan_hajar_aswad`.
5. Pilih menu Import.
6. Masukkan file `db_penginapan_hajar_aswad.sql`.
7. Klik Import atau Go.
8. Periksa tabel `kamar`, `registrasi`, dan `detail_registrasi`.

---

## 📖 Materi yang Dipelajari

- Database dan DBMS
- Struktur tabel
- Primary Key dan Foreign Key
- Relasi One to Many
- SQL Query
- JOIN
- Agregasi SUM
- GROUP BY
- Pengelolaan data penginapan

---

## 🎓 Kesimpulan

Proyek Database Penginapan Hajar Aswad merupakan implementasi sistem basis data menggunakan MySQL untuk mengelola informasi kamar, registrasi penginapan, dan rincian biaya.

Dengan adanya database ini, data dapat disimpan secara terstruktur dan hubungan antar tabel dapat dikelola dengan baik melalui penggunaan Primary Key, Foreign Key, serta query SQL.

---

## 👨‍🎓 Author

**Rahmat Aditya**

🎓 Teknik Informatika  
🆔 NIM: 202512010

🔗 GitHub:
https://github.com/rahmataditya3010-glitch

📁 Repository:
https://github.com/rahmataditya3010-glitch/Tugas-uas-sbd

---

<p align="center">
  💻 <b>LEARN • BUILD • IMPROVE</b>
  <br>
  <i>Belajar hari ini, membangun teknologi untuk masa depan.</i>
</p>

# HRIS App - Human Resource Information System

Aplikasi HRIS (Human Resource Information System) lengkap yang dibangun dengan Flutter. Aplikasi ini menyediakan fitur-fitur untuk manajemen sumber daya manusia perusahaan.

## Fitur

### 1. Authentication
- Login dengan email dan password
- Register akun baru
- Splash screen dengan animasi

### 2. Dashboard
- Overview statistik karyawan
- Grafik kehadiran (pie chart)
- Quick action Clock In/Out
- Daftar pengajuan cuti terbaru

### 3. Manajemen Karyawan
- Daftar karyawan dengan pencarian dan filter departemen
- Detail profil karyawan lengkap
- Tambah karyawan baru
- Edit data karyawan
- Informasi pribadi, pekerjaan, dan kontak darurat

### 4. Kehadiran (Attendance)
- Clock In / Clock Out real-time
- Tampilan jam digital
- Ringkasan kehadiran hari ini
- Riwayat kehadiran dengan filter tanggal
- Status: Hadir, Terlambat, Cuti, Tidak Hadir

### 5. Manajemen Cuti (Leave Management)
- Sisa cuti (Tahunan, Sakit, Pribadi) dengan progress indicator
- Pengajuan cuti baru
- Approval/Reject cuti (untuk HR/Manager)
- Filter berdasarkan status (Menunggu, Disetujui, Ditolak)
- Detail pengajuan cuti

### 6. Penggajian (Payroll)
- Slip gaji detail (pendapatan & potongan)
- Riwayat gaji
- Ringkasan gaji terakhir
- Detail: Gaji Pokok, Tunjangan, Lembur, Bonus, PPh 21, BPJS

### 7. Departemen & Jabatan
- Daftar departemen dengan jumlah karyawan
- Detail departemen (kepala, lokasi, jabatan)
- Tambah departemen baru

### 8. Pengumuman
- Daftar pengumuman dengan prioritas
- Detail pengumuman lengkap
- Buat pengumuman baru
- Tandai sudah dibaca
- Kategori: Libur, Meeting, Kebijakan, Training, Umum

### 9. Profil & Pengaturan
- Informasi akun pengguna
- Pengaturan (ubah password, notifikasi, bahasa)
- Tentang aplikasi
- Logout

## Tech Stack

- **Framework:** Flutter 3.x
- **State Management:** Provider
- **Charts:** fl_chart
- **UI Components:** Material Design 3
- **Progress Indicators:** percent_indicator
- **Fonts:** Google Fonts
- **Animations:** flutter_staggered_animations

## Struktur Proyek

```
lib/
├── main.dart
├── models/
│   ├── employee.dart
│   ├── attendance.dart
│   ├── leave_request.dart
│   ├── payroll.dart
│   ├── department.dart
│   ├── announcement.dart
│   └── user.dart
├── providers/
│   ├── auth_provider.dart
│   ├── employee_provider.dart
│   ├── attendance_provider.dart
│   ├── leave_provider.dart
│   ├── payroll_provider.dart
│   ├── department_provider.dart
│   └── announcement_provider.dart
├── screens/
│   ├── auth/ (splash, login, register)
│   ├── dashboard/ (home, dashboard)
│   ├── employee/ (list, detail, form)
│   ├── attendance/ (attendance)
│   ├── leave/ (leave, form, detail)
│   ├── payroll/ (payroll, payslip detail)
│   ├── department/ (department)
│   ├── announcement/ (announcement)
│   └── profile/ (profile)
├── widgets/
│   ├── custom_card.dart
│   ├── custom_text_field.dart
│   ├── empty_state.dart
│   └── status_badge.dart
├── utils/
│   ├── constants.dart
│   └── helpers.dart
└── services/
    └── dummy_data.dart
```

## Cara Menjalankan

### Prerequisites
- Flutter SDK 3.x
- Dart SDK 3.x
- Android Studio / VS Code
- Android Emulator / iOS Simulator / Chrome

### Langkah-langkah

1. Clone repository
```bash
git clone <repository-url>
cd hris_app
```

2. Install dependencies
```bash
flutter pub get
```

3. Jalankan aplikasi
```bash
flutter run
```

### Menjalankan di Web
```bash
flutter run -d chrome
```

### Login Demo
- Email: `admin@company.com`
- Password: `password`

## Screenshots

Aplikasi ini memiliki UI yang modern dengan Material Design 3, termasuk:
- Gradient headers
- Card-based layouts
- Animated transitions
- Chart visualizations
- Responsive bottom navigation
- Side drawer navigation

## Catatan

Aplikasi ini menggunakan data dummy (dummy data) untuk demonstrasi. Untuk penggunaan production, perlu diintegrasikan dengan backend API dan database.

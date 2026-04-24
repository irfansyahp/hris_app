import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1A73E8);
  static const Color primaryDark = Color(0xFF0D47A1);
  static const Color primaryLight = Color(0xFFBBDEFB);
  static const Color accent = Color(0xFF00BCD4);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color cardShadow = Color(0x1A000000);
}

class AppStrings {
  static const String appName = 'HRIS App';
  static const String login = 'Login';
  static const String register = 'Register';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String fullName = 'Nama Lengkap';
  static const String dashboard = 'Dashboard';
  static const String employees = 'Karyawan';
  static const String attendance = 'Kehadiran';
  static const String leave = 'Cuti';
  static const String payroll = 'Penggajian';
  static const String department = 'Departemen';
  static const String announcement = 'Pengumuman';
  static const String profile = 'Profil';
  static const String settings = 'Pengaturan';
  static const String logout = 'Keluar';
  static const String clockIn = 'Clock In';
  static const String clockOut = 'Clock Out';
  static const String requestLeave = 'Ajukan Cuti';
  static const String approve = 'Setujui';
  static const String reject = 'Tolak';
  static const String pending = 'Menunggu';
  static const String approved = 'Disetujui';
  static const String rejected = 'Ditolak';
}

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle body1 = TextStyle(
    fontSize: 16,
    color: AppColors.textPrimary,
  );

  static const TextStyle body2 = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
  );
}

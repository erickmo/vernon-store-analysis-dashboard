/// String yang tampil ke user.
class AppStrings {
  AppStrings._();

  // Common
  static const String loading = 'Memuat...';
  static const String retry = 'Coba Lagi';
  static const String cancel = 'Batal';
  static const String save = 'Simpan';
  static const String delete = 'Hapus';
  static const String confirm = 'Konfirmasi';
  static const String back = 'Kembali';
  static const String next = 'Lanjut';
  static const String submit = 'Kirim';
  static const String logout = 'Logout';
  static const String settings = 'Pengaturan';

  // Auth
  static const String login = 'Masuk';
  static const String username = 'Username';
  static const String password = 'Password';
  static const String usernameHint = 'Masukkan username';
  static const String passwordHint = 'Masukkan password';
  static const String invalidCredentials = 'Username atau password salah';
  static const String loginSuccess = 'Login berhasil';
  static const String demoCredentials = 'Demo: admin@vernon.local / vernon123';

  // CCTV
  static const String cctv = 'CCTV';
  static const String cctvManagement = 'Manajemen CCTV';
  static const String cctvStreaming = 'Streaming CCTV';
  static const String cctvOnline = 'Online';
  static const String cctvOffline = 'Offline';
  static const String cctvAlert = 'Alert';
  static const String cctvNoSignal = 'No Signal';
  static const String addCCTV = 'Tambah CCTV';
  static const String editCCTV = 'Edit CCTV';
  static const String deleteCCTV = 'Hapus CCTV';
  static const String cctvDetails = 'Detail CCTV';
  static const String cctvStatus = 'Status CCTV';
  static const String resolution = 'Resolusi';
  static const String fps = 'FPS';
  static const String bitrate = 'Bitrate';
  static const String startStream = 'Mulai Stream';
  static const String stopStream = 'Henti Stream';

  // Behavior Detection
  static const String behaviourDetection = 'Behavior Detection';
  static const String behaviourAlert = 'Behavior Alert';
  static const String noPersonDetected = 'Tidak ada orang terdeteksi';
  static const String personDetected = 'Orang Terdeteksi';
  static const String suspiciousActivity = 'Aktivitas Mencurigakan';
  static const String abnormalBehaviour = 'Perilaku Abnormal';
  static const String confidence = 'Kepercayaan';

  // Dashboard
  static const String dashboard = 'Dashboard';
  static const String totalDevices = 'Total Devices';
  static const String onlineDevices = 'Online';
  static const String offlineDevices = 'Offline';
  static const String alerts = 'Alert';
  static const String recentAlerts = 'Alert Terbaru';
  static const String noAlerts = 'Tidak ada alert';

  // Error Messages
  static const String errorGeneral = 'Terjadi kesalahan. Silakan coba lagi.';
  static const String errorNetwork = 'Tidak ada koneksi internet.';
  static const String errorServer = 'Server sedang bermasalah. Coba lagi nanti.';
  static const String errorUnauthorized = 'Sesi Anda telah berakhir. Silakan login kembali.';
  static const String errorNotFound = 'Data tidak ditemukan.';
  static const String errorTimeout = 'Koneksi timeout. Coba lagi.';
  static const String errorStreamFailed = 'Gagal membuka stream CCTV';

  // Empty States
  static const String emptyData = 'Belum ada data.';
  static const String emptySearch = 'Hasil pencarian tidak ditemukan.';
  static const String emptyDevices = 'Belum ada CCTV yang ditambahkan.';
}

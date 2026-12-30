/// All Indonesian user-facing strings and static catalog constants.
class AppStrings {
  const AppStrings._();

  static const String appName = 'Kulineria';

  // Navigation tabs
  static const String navHome = 'Beranda';
  static const String navSearch = 'Cari';
  static const String navFavorites = 'Favorit';
  static const String navNotes = 'Catatan';

  // Categories & Regions
  static const String all = 'Semua';
  static const List<String> categories = [
    all,
    'Makanan Berat',
    'Camilan',
    'Minuman',
    'Dessert',
  ];

  static const List<String> islands = [
    all,
    'Sumatera',
    'Jawa',
    'Kalimantan',
    'Sulawesi',
    'Bali & Nusa Tenggara',
    'Maluku & Papua',
  ];

  static const List<String> popularSearches = [
    'Rendang',
    'Pempek',
    'Makassar',
    'Jawa',
    'Rawon',
    'Es Cendol',
  ];

  // Auth: Sign In
  static const String signInTitle = 'Selamat datang kembali!';
  static const String signInSubtitle =
      'Masuk untuk melanjutkan jelajah kuliner Nusantara.';
  static const String emailLabel = 'Email';
  static const String emailHint = 'nama@email.com';
  static const String passwordLabel = 'Kata sandi';
  static const String passwordHint = 'Masukkan kata sandi';
  static const String rememberMe = 'Ingat saya';
  static const String forgotPassword = 'Lupa kata sandi?';
  static const String forgotPasswordSoon =
      'Fitur atur ulang kata sandi segera hadir.';
  static const String signInButton = 'Masuk';
  static const String orSignInWith = 'atau masuk dengan';
  static const String continueWithGoogle = 'Lanjutkan dengan Google';
  static const String comingSoon = 'Segera hadir';
  static const String noAccountPrompt = 'Belum punya akun? ';
  static const String registerNow = 'Daftar sekarang';

  // Auth: Sign Up
  static const String signUpTitle = 'Kenalan dulu, yuk!';
  static const String signUpSubtitle =
      'Buat akun lokal untuk menyimpan favorit dan catatan kulinermu.';
  static const String fullNameLabel = 'Nama lengkap';
  static const String fullNameHint = 'Contoh: Sari Dewi';
  static const String passwordMinHint = 'Minimal 8 karakter';
  static const String termsLabel =
      'Saya menyetujui Syarat & Ketentuan serta Kebijakan Privasi.';
  static const String signUpButton = 'Daftar';
  static const String hasAccountPrompt = 'Sudah punya akun? ';
  static const String signInHere = 'Masuk di sini';

  // Auth: Forgot Password & OTP
  static const String forgotPasswordTitle = 'Lupa kata sandi?';
  static const String forgotPasswordSubtitle =
      'Masukkan email akun lokalmu untuk menerima kode OTP verifikasi.';
  static const String sendOtpButton = 'Kirim kode OTP';
  static const String otpTitle = 'Verifikasi kode OTP';
  static String otpSubtitle(String email) =>
      'Masukkan 6 digit kode OTP yang dikirim ke $email.';
  static String otpDemoHint(String code) => 'Kode OTP simulasi: $code';
  static const String verifyOtpButton = 'Verifikasi kode';
  static const String resendOtpPrompt = 'Belum menerima kode? ';
  static const String resendOtpButton = 'Kirim ulang';
  static String resendOtpCountdown(int seconds) => 'Kirim ulang (${seconds}d)';
  static const String errorOtpIncomplete = 'Masukkan 6 digit kode OTP.';
  static const String errorOtpInvalid = 'Kode OTP tidak sesuai.';
  static const String otpResentToast = 'Kode OTP baru telah dikirim.';
  static const String resetPasswordTitle = 'Buat kata sandi baru';
  static const String resetPasswordSubtitle =
      'Masukkan kata sandi baru untuk akunmu.';
  static const String newPasswordLabel = 'Kata sandi baru';
  static const String newPasswordHint = 'Minimal 8 karakter';
  static const String confirmPasswordLabel = 'Konfirmasi kata sandi baru';
  static const String confirmPasswordHint = 'Ulangi kata sandi baru';
  static const String resetPasswordButton = 'Simpan kata sandi baru';
  static const String passwordResetSuccessToast =
      'Kata sandi berhasil diperbarui. Silakan masuk.';
  static const String errorConfirmPasswordRequired =
      'Konfirmasi kata sandi wajib diisi.';
  static const String errorPasswordMismatch =
      'Konfirmasi kata sandi tidak cocok.';
  static const String errorEmailNotRegistered =
      'Email tidak cocok dengan akun terdaftar di perangkat ini.';

  // Auth validations & errors
  static const String errorNameRequired = 'Nama lengkap wajib diisi.';
  static const String errorEmailRequired = 'Email wajib diisi.';
  static const String errorEmailInvalid = 'Format email tidak valid.';
  static const String errorPasswordRequired = 'Kata sandi wajib diisi.';
  static const String errorPasswordLength = 'Kata sandi minimal 8 karakter.';
  static const String errorTermsRequired =
      'Setujui syarat & ketentuan untuk melanjutkan.';
  static const String errorAccountNotFound =
      'Akun belum terdaftar di perangkat ini. Silakan daftar terlebih dahulu.';
  static const String errorWrongCredentials =
      'Email atau kata sandi tidak sesuai.';

  // Home
  static const String homeSubtitle = 'Mau makan apa hari ini?';
  static const String searchBarHint = 'Cari kuliner atau daerah asal...';
  static const String featuredTitle = 'Kuliner Pilihan';
  static const String seeAll = 'Lihat Semua';
  static const String exploreTitle = 'Jelajahi Nusantara';
  static String dishCount(int count) => '$count kuliner';
  static const String homeEmptyTitle = 'Belum ada kuliner';
  static const String homeEmptyMessage =
      'Coba pilih kategori lain untuk melihat hidangan Nusantara.';
  static const String catalogLoadError =
      'Gagal memuat data kuliner dari perangkat.';
  static const String retry = 'Coba lagi';

  // Search & Filter
  static const String searchTitle = 'Cari Kuliner';
  static const String searchInputHint = 'Ketik nama kuliner atau kota asal...';
  static const String categoryHeading = 'KATEGORI';
  static const String regionHeading = 'WILAYAH';
  static const String popularSearchesTitle = 'Pencarian Populer';
  static const String filterButton = 'Filter';
  static const String filterSheetTitle = 'Filter Kuliner';
  static const String resetFilter = 'Atur ulang';
  static const String applyFilter = 'Terapkan';
  static String filterMatchCount(int count) =>
      '$count kuliner cocok dengan filter ini';
  static String searchResultFor(int count, String query) =>
      '$count hasil untuk \'$query\'';
  static String searchResultAll(int count) => '$count kuliner ditemukan';
  static const String searchEmptyTitle = 'Kuliner tidak ditemukan';
  static const String searchEmptyMessage =
      'Tidak ada hidangan yang cocok dengan kata kunci atau filter saat ini.';
  static const String sortRelevance = 'Relevansi';
  static const String sortRating = 'Rating tertinggi';
  static const String sortName = 'Nama A-Z';

  // Detail
  static const String descriptionTitle = 'Deskripsi';
  static const String mainIngredientsTitle = 'Bahan Utama';
  static const String infoTitle = 'Informasi Kuliner';
  static const String categoryLabel = 'Kategori';
  static const String islandLabel = 'Wilayah';
  static const String originTitle = 'Asal Daerah';
  static const String openMap = 'Buka Peta';
  static const String mapUnavailable =
      'Tidak dapat membuka aplikasi peta di perangkat ini.';
  static const String quickNoteTitle = 'Catatan Pribadi';
  static const String quickNoteHint =
      'Tulis catatan singkat tentang hidangan ini...';
  static const String noteAddedToast = 'Catatan berhasil disimpan';
  static const String favoriteAddedToast = 'Ditambahkan ke Favorit';
  static const String favoriteRemovedToast = 'Dihapus dari Favorit';
  static String reviewCountText(int count) => '$count ulasan';
  static String shareMessage(String name, String region, String province) =>
      'Yuk kenali $name khas $region, $province di aplikasi Kulineria!';

  // Favorites
  static const String favoritesTitle = 'Favorit';
  static String favoritesCount(int count) => '$count kuliner tersimpan';
  static const String sortNewest = 'Terbaru';
  static const String favoritesOfflineBanner =
      'Favorit tersimpan lokal di perangkat, jadi tetap bisa diakses tanpa internet.';
  static const String favoritesEmptyTitle = 'Belum ada favorit';
  static const String favoritesEmptyMessage =
      'Tandai kuliner Nusantara kesukaanmu dengan ikon hati agar mudah ditemukan kembali.';
  static const String favoritesCategoryEmptyTitle =
      'Belum ada favorit di kategori ini';
  static const String favoritesCategoryEmptyMessage =
      'Coba pilih tab kategori lain atau jelajahi lebih banyak kuliner.';
  static const String exploreCulinaryButton = 'Jelajahi Kuliner';

  // Notes
  static const String notesTitle = 'Catatan';
  static String notesCount(int count) =>
      '$count catatan pribadi · tersimpan lokal';
  static const String notesEmptyTitle = 'Belum ada catatan';
  static const String notesEmptyMessage =
      'Simpan kesan rasa, bahan favorit, atau pengingat pribadi untuk setiap kuliner.';
  static const String newNoteHint = 'Tulis catatan baru…';
  static const String selectDishLabel = 'Pilih kuliner';
  static const String editNoteTitle = 'Edit Catatan';
  static const String deleteNoteTitle = 'Hapus Catatan?';
  static const String deleteNoteConfirm =
      'Catatan ini akan dihapus secara permanen dari perangkat.';
  static const String noteUpdatedToast = 'Catatan diperbarui';
  static const String noteDeletedToast = 'Catatan dihapus';
  static const String cancel = 'Batal';
  static const String save = 'Simpan';
  static const String delete = 'Hapus';

  // Profile
  static const String profileTitle = 'Profil saya';
  static const String domicileLabel = 'Domisili';
  static const String domicileHint = 'Contoh: Palembang, Sumatera Selatan';
  static const String saveChanges = 'Simpan perubahan';
  static const String profileSavedToast = 'Perubahan profil disimpan';
  static const String logoutButton = 'Keluar dari akun';
  static const String dangerZoneTitle = 'Zona Berbahaya';
  static const String deleteAccountWarning =
      'Akun, favorit, dan catatanmu akan dihapus permanen. Tindakan ini tidak dapat dibatalkan.';
  static const String deleteAccountButton = 'Hapus akun';
  static const String deleteAccountDialogTitle = 'Hapus Akun Permanen?';
  static const String deleteAccountDialogBody =
      'Semua data akun, daftar favorit, dan catatan pribadimu di perangkat ini akan dihapus dan tidak dapat dikembalikan.';
  static const String imageSourceTitle = 'Sumber Gambar';
  static const String galleryLabel = 'Galeri';
  static const String cameraLabel = 'Kamera';
  static const String profilePhotoUpdatedToast = 'Foto profil diperbarui';
  static const String imagePickFailed = 'Gagal mengambil gambar.';
  static const String imageWebUnsupported =
      'Fitur foto profil hanya tersedia di Android dan iOS.';
}

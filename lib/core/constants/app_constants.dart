class AppConstants {
  static const String appName = 'الكتاب المقدس';
  static const String appVersion = '1.0.0';
  
  // API URLs
  static const String baseUrl = 'https://raw.githubusercontent.com/thiagobodruk/bible/master/json';
  static const String arabicBibleUrl = '$baseUrl/ar_svd.json';
  
  // Storage Keys
  static const String bibleDataKey = 'bible_data';
  static const String bookmarksKey = 'bookmarks';
  static const String lastReadPositionKey = 'last_read_position';
  static const String themeKey = 'theme_mode';
  static const String fontSizeKey = 'font_size';
  
  // UI Constants
  static const double defaultFontSize = 18.0;
  static const double minFontSize = 14.0;
  static const double maxFontSize = 28.0;
  static const double pageMargin = 24.0;
  static const double columnSpacing = 16.0;
  
  // Animation Durations
  static const Duration pageFlipDuration = Duration(milliseconds: 600);
  static const Duration fadeInDuration = Duration(milliseconds: 300);
  
  // Colors
  static const int oldPaperColor = 0xFFF5F5DC;
  static const int darkPaperColor = 0xFF2C2C2C;
  static const int inkColor = 0xFF1A1A1A;
  static const int darkInkColor = 0xFFE0E0E0;
}

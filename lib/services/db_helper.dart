// Conditional import: choose the web implementation when compiled to web,
// otherwise use the IO (sqflite) implementation.
// Re-export the platform-specific implementation so imports of
// `services/db_helper.dart` get the DBHelper symbol directly.
export 'db_helper_io.dart' if (dart.library.html) 'db_helper_web.dart';

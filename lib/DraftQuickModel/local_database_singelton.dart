import 'local_database.dart';

class LocalDatabaseSingleton {
  static final LocalDatabase _instance = LocalDatabase();

  LocalDatabaseSingleton._();

  static LocalDatabase get instance => _instance;
}

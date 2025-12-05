import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'local_database.g.dart';

class LocalImages extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get filePath => text()();
  TextColumn get tag => text()();
  TextColumn get customerId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class LocalVideos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get filePath => text()();
  TextColumn get tag => text()();
  TextColumn get customerId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class HandNotes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get content => text()();
  TextColumn get tag => text()();
  TextColumn get customerId => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class LocalVoice extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get filePath => text()();
  TextColumn get tag => text()();
  TextColumn get customerId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [LocalImages, LocalVideos, HandNotes, LocalVoice])
class LocalDatabase extends _$LocalDatabase {
  static LocalDatabase? _instance;

  LocalDatabase._internal() : super(_openConnection());

  factory LocalDatabase() {
    return _instance ??= LocalDatabase._internal();
  }

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          if (from == 1) {
            await m.addColumn(localImages, localImages.customerId);
          }
          if (from <= 2) {
            await m.addColumn(localVideos, localVideos.customerId);
          }
        },
      );

  Future<int> insertImage(String filePath, String tag, String customerId) async {
    final id = await into(localImages).insert(
      LocalImagesCompanion(
        filePath: Value(filePath),
        tag: Value(tag),
        customerId: Value(customerId),
      ),
    );

    return id;
  }

  Future<List<LocalImage>> getAllImages() {
    return select(localImages).get();
  }

  Future<List<LocalImage>> getImagesByCustomerId(String customerId) {
    return (select(localImages)..where((tbl) => tbl.customerId.equals(customerId))).get();
  }

  Future<List<LocalImage>> getImagesByTagAndCustomer(String tag, String customerId) {
    return (select(localImages)..where((tbl) => tbl.tag.equals(tag) & tbl.customerId.equals(customerId))).get();
  }

  Future<int> deleteImageById(int id) {
    return (delete(localImages)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<int> clearAllImages() {
    return delete(localImages).go();
  }

  Future<int> insertVideo(String filePath, String tag, String customerId) async {
    final id = await into(localVideos).insert(
      LocalVideosCompanion(
        filePath: Value(filePath),
        tag: Value(tag),
        customerId: Value(customerId),
      ),
    );

    return id;
  }

  Future<int> insertVoice(String filePath, String tag, String customerId) async {
    final id = await into(localVoice).insert(
      LocalVoiceCompanion(
        filePath: Value(filePath),
        tag: Value(tag),
        customerId: Value(customerId),
      ),
    );

    return id;
  }

  Future<List<LocalVideo>> getAllVideos() {
    return select(localVideos).get();
  }

  Future<List<LocalVoiceData>> getAllVoices() {
    return select(localVoice).get();
  }

  Future<List<LocalVideo>> getVideosByTag(String tag) {
    return (select(localVideos)..where((tbl) => tbl.tag.equals(tag))).get();
  }

  Future<List<LocalVideo>> getVideosByCustomerId(String customerId) {
    return (select(localVideos)..where((tbl) => tbl.customerId.equals(customerId))).get();
  }

  Future<List<LocalVoiceData>> getVoicesByCustomerId(String customerId) {
    return (select(localVoice)..where((tbl) => tbl.customerId.equals(customerId))).get();
  }

  Future<List<LocalVideo>> getVideosByTagAndCustomer(String tag, String customerId) {
    return (select(localVideos)..where((tbl) => tbl.tag.equals(tag) & tbl.customerId.equals(customerId))).get();
  }

  Future<String?> getLocalVideoPathMatchingUrl(String networkUrl) async {
    final allVideos = await getAllVideos();
    final urlEnding = networkUrl.split('/').last;

    for (final localVideo in allVideos) {
      if (localVideo.filePath.split('/').last == urlEnding) {
        return localVideo.filePath;
      }
    }
    return null;
  }

  Future<int> deleteVideoById(int id) {
    return (delete(localVideos)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<int> deleteVoiceById(int id) {
    return (delete(localVoice)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<int> clearAllVideos() {
    return delete(localVideos).go();
  }

  Future<int> clearAllVoices() {
    return delete(localVoice).go();
  }

  Future<List<String>> getAllHandNotes() async {
    final notes = await select(handNotes).get();
    return notes.map((e) => e.content).toList();
  }

  Future<int> insertHandNote(String content, String tag, String customerId) async {
    return await into(handNotes).insert(
      HandNotesCompanion(
        content: Value(content),
        tag: Value(tag),
        customerId: Value(customerId), // 👈 Add this line
      ),
    );
  }

  Future<List<HandNote>> getHandNotesByTagAndCustomer(String tag, String customerId) async {
    return await (select(handNotes)..where((tbl) => tbl.tag.equals(tag) & tbl.customerId.equals(customerId))).get();
  }

  Future<List<HandNote>> getHandNotesByTag(String tag) {
    return (select(handNotes)..where((tbl) => tbl.tag.equals(tag))).get();
  }

  Future<int> deleteHandNoteById(int id) {
    return (delete(handNotes)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> deleteHandNoteByContent(String content) async {
    try {
      await (delete(handNotes)..where((tbl) => tbl.content.equals(content))).go();
      print("Deleted hand note from DB: $content");
    } catch (e) {
      print("Error deleting note: $e");
    }
  }

  Future<int> clearAllHandNotes() {
    return delete(handNotes).go();
  }

  Future<void> clearAllData() async {
    await delete(localImages).go();
    await delete(localVideos).go();
    await delete(handNotes).go();
  }

  Future<void> deleteAllDataByCustomerId(String customerId) async {
    try {
      await (delete(localImages)..where((tbl) => tbl.customerId.equals(customerId))).go();
      await (delete(localVideos)..where((tbl) => tbl.customerId.equals(customerId))).go();
      await (delete(handNotes)..where((tbl) => tbl.customerId.equals(customerId))).go();
      await (delete(localVoice)..where((tbl) => tbl.customerId.equals(customerId))).go();

      print("Deleted all data for customer: $customerId");
    } catch (e) {
      print("Error deleting customer data: $e");
    }
  }

  Future<int> deleteVoiceByFileName(String fileName) {
    return (delete(localVoice)..where((tbl) => tbl.filePath.like('%' + fileName))).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'sketch_images.sqlite'));
    return NativeDatabase(file);
  });
}

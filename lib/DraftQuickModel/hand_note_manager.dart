import 'package:flutter/material.dart';

import 'local_database.dart';

class HandNoteManager {
  final LocalDatabase _db = LocalDatabase();

  Future<int> saveHandNote(
    String content, {
    String tag = "Instruction Hand Note",
    required String customerId,
  }) async {
    try {
      final id = await _db.insertHandNote(content, tag, customerId);
      debugPrint("Hand note saved");
      return id;
    } catch (e) {
      debugPrint("Error saving hand note: $e");
      return -1;
    }
  }

  /// Fetch all hand notes for a given tag and customerId
  Future<List<HandNote>> fetchHandNotesByTag(String tag, String customerId) async {
    try {
      return await _db.getHandNotesByTagAndCustomer(tag, customerId);
    } catch (e) {
      debugPrint("Error loading hand notes: $e");
      return [];
    }
  }

  /// Delete a specific hand note by ID
  Future<void> deleteHandNote(int id) async {
    try {
      await _db.deleteHandNoteById(id);
      debugPrint("Hand note deleted");
    } catch (e) {
      debugPrint("Error deleting hand note: $e");
    }
  }

  /// Delete all hand notes
  Future<void> clearAllHandNotes() async {
    try {
      await _db.clearAllHandNotes();
      debugPrint("All hand notes cleared");
    } catch (e) {
      debugPrint("Error clearing hand notes: $e");
    }
  }
}

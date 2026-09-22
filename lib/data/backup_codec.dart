import 'dart:convert';

import '../models/study_state.dart';

class BackupCodec {
  static String encode(LearningSnapshot snapshot) {
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(snapshot.toJson());
  }

  static BackupDecodeResult decode(String raw) {
    try {
      return BackupDecodeResult(snapshot: LearningSnapshot.decode(raw));
    } on FormatException catch (error) {
      return BackupDecodeResult(error: error.message);
    } on Object catch (_) {
      return const BackupDecodeResult(error: '备份文件不是有效的 JSON。');
    }
  }
}

class BackupDecodeResult {
  const BackupDecodeResult({this.snapshot, this.error});

  final LearningSnapshot? snapshot;
  final String? error;

  bool get isValid => snapshot != null;
}

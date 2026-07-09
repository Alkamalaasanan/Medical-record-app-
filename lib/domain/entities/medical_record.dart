import 'package:uuid/uuid.dart';

class MedicalRecord {
  const MedicalRecord({
    required this.id,
    required this.title,
    this.notes,
    this.photoPath,
    required this.recordDate,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String? notes;
  final String? photoPath;
  final DateTime recordDate;
  final DateTime createdAt;

  MedicalRecord copyWith({
    String? title,
    String? notes,
    String? photoPath,
    DateTime? recordDate,
  }) =>
      MedicalRecord(
        id: id,
        title: title ?? this.title,
        notes: notes ?? this.notes,
        photoPath: photoPath ?? this.photoPath,
        recordDate: recordDate ?? this.recordDate,
        createdAt: createdAt,
      );

  static MedicalRecord create({
    required String title,
    String? notes,
    String? photoPath,
    required DateTime recordDate,
  }) =>
      MedicalRecord(
        id: const Uuid().v4(),
        title: title,
        notes: notes,
        photoPath: photoPath,
        recordDate: recordDate,
        createdAt: DateTime.now(),
      );
}

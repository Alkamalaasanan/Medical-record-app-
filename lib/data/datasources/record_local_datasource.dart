import 'package:drift/drift.dart';
import 'package:medical_records/data/database/app_database.dart';
import 'package:medical_records/domain/entities/medical_record.dart';

abstract class RecordLocalDatasource {
  Future<List<MedicalRecord>> getAll();
  Future<void> save(MedicalRecord record);
  Future<void> delete(String id);
}

class RecordLocalDatasourceImpl implements RecordLocalDatasource {
  RecordLocalDatasourceImpl(this._db);

  final AppDatabase _db;

  @override
  Future<List<MedicalRecord>> getAll() async {
    final rows = await _db.getAllRecords();
    return rows
        .map(
          (r) => MedicalRecord(
            id: r.id,
            title: r.title,
            notes: r.notes,
            photoPath: r.photoPath,
            recordDate: r.recordDate,
            createdAt: r.createdAt,
          ),
        )
        .toList();
  }

  @override
  Future<void> save(MedicalRecord record) => _db.insertRecord(
        RecordsCompanion.insert(
          id: record.id,
          title: record.title,
          notes: Value(record.notes),
          photoPath: Value(record.photoPath),
          recordDate: record.recordDate,
          createdAt: record.createdAt,
        ),
      );

  @override
  Future<void> delete(String id) => _db.deleteRecord(id);
}

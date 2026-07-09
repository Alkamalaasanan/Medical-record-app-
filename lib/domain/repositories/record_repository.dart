import 'package:medical_records/data/datasources/record_local_datasource.dart';
import 'package:medical_records/domain/entities/medical_record.dart';

abstract class RecordRepository {
  Future<List<MedicalRecord>> getRecords();
  Future<void> addRecord(MedicalRecord record);
  Future<void> updateRecord(MedicalRecord record);
  Future<void> deleteRecord(String id);
}

class RecordRepositoryImpl implements RecordRepository {
  RecordRepositoryImpl(this._datasource);

  final RecordLocalDatasource _datasource;

  @override
  Future<List<MedicalRecord>> getRecords() => _datasource.getAll();

  @override
  Future<void> addRecord(MedicalRecord record) => _datasource.save(record);

  @override
  Future<void> updateRecord(MedicalRecord record) => _datasource.save(record);

  @override
  Future<void> deleteRecord(String id) => _datasource.delete(id);
}

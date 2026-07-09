import 'package:medical_records/domain/entities/medical_record.dart';
import 'package:medical_records/domain/repositories/record_repository.dart';

class GetRecords {
  GetRecords(this._repository);
  final RecordRepository _repository;
  Future<List<MedicalRecord>> call() => _repository.getRecords();
}

class CaptureRecord {
  CaptureRecord(this._repository);
  final RecordRepository _repository;
  Future<void> call(MedicalRecord record) => _repository.addRecord(record);
}

class UpdateRecord {
  UpdateRecord(this._repository);
  final RecordRepository _repository;
  Future<void> call(MedicalRecord record) => _repository.updateRecord(record);
}

class DeleteRecord {
  DeleteRecord(this._repository);
  final RecordRepository _repository;
  Future<void> call(String id) => _repository.deleteRecord(id);
}

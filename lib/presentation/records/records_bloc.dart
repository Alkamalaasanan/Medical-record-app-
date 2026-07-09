import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:medical_records/domain/entities/medical_record.dart';
import 'package:medical_records/domain/usecases/record_usecases.dart';

abstract class RecordsListEvent extends Equatable {
  const RecordsListEvent();
  @override
  List<Object?> get props => [];
}

class RecordsLoadRequested extends RecordsListEvent {}

class RecordsAddRequested extends RecordsListEvent {
  const RecordsAddRequested(this.record);
  final MedicalRecord record;
  @override
  List<Object?> get props => [record];
}

class RecordsDeleteRequested extends RecordsListEvent {
  const RecordsDeleteRequested(this.id);
  final String id;
  @override
  List<Object?> get props => [id];
}

class RecordsUpdateRequested extends RecordsListEvent {
  const RecordsUpdateRequested(this.record);
  final MedicalRecord record;
  @override
  List<Object?> get props => [record];
}

enum RecordsStatus { initial, loading, success, failure }

class RecordsListState extends Equatable {
  const RecordsListState({
    this.status = RecordsStatus.initial,
    this.records = const [],
    this.error,
  });

  final RecordsStatus status;
  final List<MedicalRecord> records;
  final String? error;

  RecordsListState copyWith({
    RecordsStatus? status,
    List<MedicalRecord>? records,
    String? error,
  }) =>
      RecordsListState(
        status: status ?? this.status,
        records: records ?? this.records,
        error: error ?? this.error,
      );

  @override
  List<Object?> get props => [status, records, error];
}

class RecordsListBloc extends Bloc<RecordsListEvent, RecordsListState> {
  RecordsListBloc(
    this._getRecords,
    this._captureRecord,
    this._updateRecord,
    this._deleteRecord,
  ) : super(const RecordsListState()) {
    on<RecordsLoadRequested>(_onLoad);
    on<RecordsAddRequested>(_onAdd);
    on<RecordsUpdateRequested>(_onUpdate);
    on<RecordsDeleteRequested>(_onDelete);
  }

  final GetRecords _getRecords;
  final CaptureRecord _captureRecord;
  final UpdateRecord _updateRecord;
  final DeleteRecord _deleteRecord;

  Future<void> _onLoad(
    RecordsLoadRequested event,
    Emitter<RecordsListState> emit,
  ) async {
    emit(state.copyWith(status: RecordsStatus.loading));
    try {
      final records = await _getRecords();
      emit(state.copyWith(status: RecordsStatus.success, records: records));
    } catch (e) {
      emit(state.copyWith(status: RecordsStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onAdd(
    RecordsAddRequested event,
    Emitter<RecordsListState> emit,
  ) async {
    try {
      await _captureRecord(event.record);
      final records = await _getRecords();
      emit(state.copyWith(status: RecordsStatus.success, records: records));
    } catch (e) {
      emit(state.copyWith(status: RecordsStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onUpdate(
    RecordsUpdateRequested event,
    Emitter<RecordsListState> emit,
  ) async {
    try {
      await _updateRecord(event.record);
      final records = await _getRecords();
      emit(state.copyWith(status: RecordsStatus.success, records: records));
    } catch (e) {
      emit(state.copyWith(status: RecordsStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onDelete(
    RecordsDeleteRequested event,
    Emitter<RecordsListState> emit,
  ) async {
    try {
      await _deleteRecord(event.id);
      final records = await _getRecords();
      emit(state.copyWith(status: RecordsStatus.success, records: records));
    } catch (e) {
      emit(state.copyWith(status: RecordsStatus.failure, error: e.toString()));
    }
  }
}

import 'package:get_it/get_it.dart';
import 'package:medical_records/data/database/app_database.dart';
import 'package:medical_records/data/datasources/record_local_datasource.dart';
import 'package:medical_records/data/services/photo_storage_service.dart';
import 'package:medical_records/domain/repositories/record_repository.dart';
import 'package:medical_records/domain/usecases/record_usecases.dart';
import 'package:medical_records/presentation/records/records_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Data
  getIt.registerLazySingleton<AppDatabase>(AppDatabase.new);

  // Data sources
  getIt.registerLazySingleton<RecordLocalDatasource>(
    () => RecordLocalDatasourceImpl(getIt<AppDatabase>()),
  );

  // Media
  getIt.registerLazySingleton<PhotoStorageService>(PhotoStorageService.new);

  // Repositories
  getIt.registerLazySingleton<RecordRepository>(
    () => RecordRepositoryImpl(getIt<RecordLocalDatasource>()),
  );

  // Use cases
  getIt.registerFactory<GetRecords>(() => GetRecords(getIt<RecordRepository>()));
  getIt.registerFactory<CaptureRecord>(
    () => CaptureRecord(getIt<RecordRepository>()),
  );
  getIt.registerFactory<UpdateRecord>(
    () => UpdateRecord(getIt<RecordRepository>()),
  );
  getIt.registerFactory<DeleteRecord>(
    () => DeleteRecord(getIt<RecordRepository>()),
  );

  // BLoCs
  getIt.registerFactory<RecordsListBloc>(
    () => RecordsListBloc(
      getIt<GetRecords>(),
      getIt<CaptureRecord>(),
      getIt<UpdateRecord>(),
      getIt<DeleteRecord>(),
    ),
  );
}

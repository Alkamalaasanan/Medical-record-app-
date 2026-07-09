import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Records extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get notes => text().nullable()();
  TextColumn get photoPath => text().nullable()();
  DateTimeColumn get recordDate => dateTime()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [Records])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(
          executor ??
              LazyDatabase(() async {
                final dir = await getApplicationDocumentsDirectory();
                final file = File(p.join(dir.path, 'medical_records.sqlite'));
                return NativeDatabase(file);
              }),
        );

  @override
  int get schemaVersion => 1;

  Future<List<Record>> getAllRecords() => select(records).get();

  Future<void> insertRecord(RecordsCompanion entry) =>
      into(records).insertOnConflictUpdate(entry);

  Future<void> deleteRecord(String id) =>
      (delete(records)..where((t) => t.id.equals(id))).go();
}

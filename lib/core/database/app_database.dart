import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class DailyHealthRecords extends Table {
  DateTimeColumn get day => dateTime()();
  IntColumn get steps => integer()();
  RealColumn get sleepHours => real()();
  RealColumn get averageHeartRate => real()();
  RealColumn get restingHeartRate => real()();
  IntColumn get sampleCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get syncedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {day};
}

class EnvironmentReadings extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get observedAt => dateTime()();
  IntColumn get aqi => integer()();
  RealColumn get humidity => real()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  IntColumn get safetyScore => integer()();
}

@DriftDatabase(tables: [DailyHealthRecords, EnvironmentReadings])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<void> upsertDailyHealthRecord({
    required DateTime day,
    required int steps,
    required double sleepHours,
    required double averageHeartRate,
    required double restingHeartRate,
    required int sampleCount,
  }) async {
    await into(dailyHealthRecords).insertOnConflictUpdate(
      DailyHealthRecordsCompanion(
        day: Value(day),
        steps: Value(steps),
        sleepHours: Value(sleepHours),
        averageHeartRate: Value(averageHeartRate),
        restingHeartRate: Value(restingHeartRate),
        sampleCount: Value(sampleCount),
        syncedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<List<DailyHealthRecord>> getHealthRecordsSince(DateTime fromDate) {
    return (select(dailyHealthRecords)
          ..where((tbl) => tbl.day.isBiggerOrEqualValue(fromDate))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.day)]))
        .get();
  }

  Future<void> insertEnvironmentReading({
    required DateTime observedAt,
    required int aqi,
    required double humidity,
    required double latitude,
    required double longitude,
    required int safetyScore,
  }) async {
    await into(environmentReadings).insert(
      EnvironmentReadingsCompanion.insert(
        observedAt: observedAt,
        aqi: aqi,
        humidity: humidity,
        latitude: latitude,
        longitude: longitude,
        safetyScore: safetyScore,
      ),
    );
  }

  Future<List<EnvironmentReading>> getEnvironmentReadingsSince(
    DateTime fromDate,
  ) {
    return (select(environmentReadings)
          ..where((tbl) => tbl.observedAt.isBiggerOrEqualValue(fromDate))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.observedAt)]))
        .get();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'biosync.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

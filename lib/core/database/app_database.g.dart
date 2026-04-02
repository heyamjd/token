// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DailyHealthRecordsTable extends DailyHealthRecords
    with TableInfo<$DailyHealthRecordsTable, DailyHealthRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyHealthRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<DateTime> day = GeneratedColumn<DateTime>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sleepHoursMeta = const VerificationMeta(
    'sleepHours',
  );
  @override
  late final GeneratedColumn<double> sleepHours = GeneratedColumn<double>(
    'sleep_hours',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _averageHeartRateMeta = const VerificationMeta(
    'averageHeartRate',
  );
  @override
  late final GeneratedColumn<double> averageHeartRate = GeneratedColumn<double>(
    'average_heart_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _restingHeartRateMeta = const VerificationMeta(
    'restingHeartRate',
  );
  @override
  late final GeneratedColumn<double> restingHeartRate = GeneratedColumn<double>(
    'resting_heart_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sampleCountMeta = const VerificationMeta(
    'sampleCount',
  );
  @override
  late final GeneratedColumn<int> sampleCount = GeneratedColumn<int>(
    'sample_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    day,
    steps,
    sleepHours,
    averageHeartRate,
    restingHeartRate,
    sampleCount,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_health_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyHealthRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    } else if (isInserting) {
      context.missing(_stepsMeta);
    }
    if (data.containsKey('sleep_hours')) {
      context.handle(
        _sleepHoursMeta,
        sleepHours.isAcceptableOrUnknown(data['sleep_hours']!, _sleepHoursMeta),
      );
    } else if (isInserting) {
      context.missing(_sleepHoursMeta);
    }
    if (data.containsKey('average_heart_rate')) {
      context.handle(
        _averageHeartRateMeta,
        averageHeartRate.isAcceptableOrUnknown(
          data['average_heart_rate']!,
          _averageHeartRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_averageHeartRateMeta);
    }
    if (data.containsKey('resting_heart_rate')) {
      context.handle(
        _restingHeartRateMeta,
        restingHeartRate.isAcceptableOrUnknown(
          data['resting_heart_rate']!,
          _restingHeartRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_restingHeartRateMeta);
    }
    if (data.containsKey('sample_count')) {
      context.handle(
        _sampleCountMeta,
        sampleCount.isAcceptableOrUnknown(
          data['sample_count']!,
          _sampleCountMeta,
        ),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  DailyHealthRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyHealthRecord(
      day:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}day'],
          )!,
      steps:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}steps'],
          )!,
      sleepHours:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}sleep_hours'],
          )!,
      averageHeartRate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}average_heart_rate'],
          )!,
      restingHeartRate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}resting_heart_rate'],
          )!,
      sampleCount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sample_count'],
          )!,
      syncedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}synced_at'],
          )!,
    );
  }

  @override
  $DailyHealthRecordsTable createAlias(String alias) {
    return $DailyHealthRecordsTable(attachedDatabase, alias);
  }
}

class DailyHealthRecord extends DataClass
    implements Insertable<DailyHealthRecord> {
  final DateTime day;
  final int steps;
  final double sleepHours;
  final double averageHeartRate;
  final double restingHeartRate;
  final int sampleCount;
  final DateTime syncedAt;
  const DailyHealthRecord({
    required this.day,
    required this.steps,
    required this.sleepHours,
    required this.averageHeartRate,
    required this.restingHeartRate,
    required this.sampleCount,
    required this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<DateTime>(day);
    map['steps'] = Variable<int>(steps);
    map['sleep_hours'] = Variable<double>(sleepHours);
    map['average_heart_rate'] = Variable<double>(averageHeartRate);
    map['resting_heart_rate'] = Variable<double>(restingHeartRate);
    map['sample_count'] = Variable<int>(sampleCount);
    map['synced_at'] = Variable<DateTime>(syncedAt);
    return map;
  }

  DailyHealthRecordsCompanion toCompanion(bool nullToAbsent) {
    return DailyHealthRecordsCompanion(
      day: Value(day),
      steps: Value(steps),
      sleepHours: Value(sleepHours),
      averageHeartRate: Value(averageHeartRate),
      restingHeartRate: Value(restingHeartRate),
      sampleCount: Value(sampleCount),
      syncedAt: Value(syncedAt),
    );
  }

  factory DailyHealthRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyHealthRecord(
      day: serializer.fromJson<DateTime>(json['day']),
      steps: serializer.fromJson<int>(json['steps']),
      sleepHours: serializer.fromJson<double>(json['sleepHours']),
      averageHeartRate: serializer.fromJson<double>(json['averageHeartRate']),
      restingHeartRate: serializer.fromJson<double>(json['restingHeartRate']),
      sampleCount: serializer.fromJson<int>(json['sampleCount']),
      syncedAt: serializer.fromJson<DateTime>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<DateTime>(day),
      'steps': serializer.toJson<int>(steps),
      'sleepHours': serializer.toJson<double>(sleepHours),
      'averageHeartRate': serializer.toJson<double>(averageHeartRate),
      'restingHeartRate': serializer.toJson<double>(restingHeartRate),
      'sampleCount': serializer.toJson<int>(sampleCount),
      'syncedAt': serializer.toJson<DateTime>(syncedAt),
    };
  }

  DailyHealthRecord copyWith({
    DateTime? day,
    int? steps,
    double? sleepHours,
    double? averageHeartRate,
    double? restingHeartRate,
    int? sampleCount,
    DateTime? syncedAt,
  }) => DailyHealthRecord(
    day: day ?? this.day,
    steps: steps ?? this.steps,
    sleepHours: sleepHours ?? this.sleepHours,
    averageHeartRate: averageHeartRate ?? this.averageHeartRate,
    restingHeartRate: restingHeartRate ?? this.restingHeartRate,
    sampleCount: sampleCount ?? this.sampleCount,
    syncedAt: syncedAt ?? this.syncedAt,
  );
  DailyHealthRecord copyWithCompanion(DailyHealthRecordsCompanion data) {
    return DailyHealthRecord(
      day: data.day.present ? data.day.value : this.day,
      steps: data.steps.present ? data.steps.value : this.steps,
      sleepHours:
          data.sleepHours.present ? data.sleepHours.value : this.sleepHours,
      averageHeartRate:
          data.averageHeartRate.present
              ? data.averageHeartRate.value
              : this.averageHeartRate,
      restingHeartRate:
          data.restingHeartRate.present
              ? data.restingHeartRate.value
              : this.restingHeartRate,
      sampleCount:
          data.sampleCount.present ? data.sampleCount.value : this.sampleCount,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyHealthRecord(')
          ..write('day: $day, ')
          ..write('steps: $steps, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('averageHeartRate: $averageHeartRate, ')
          ..write('restingHeartRate: $restingHeartRate, ')
          ..write('sampleCount: $sampleCount, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    day,
    steps,
    sleepHours,
    averageHeartRate,
    restingHeartRate,
    sampleCount,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyHealthRecord &&
          other.day == this.day &&
          other.steps == this.steps &&
          other.sleepHours == this.sleepHours &&
          other.averageHeartRate == this.averageHeartRate &&
          other.restingHeartRate == this.restingHeartRate &&
          other.sampleCount == this.sampleCount &&
          other.syncedAt == this.syncedAt);
}

class DailyHealthRecordsCompanion extends UpdateCompanion<DailyHealthRecord> {
  final Value<DateTime> day;
  final Value<int> steps;
  final Value<double> sleepHours;
  final Value<double> averageHeartRate;
  final Value<double> restingHeartRate;
  final Value<int> sampleCount;
  final Value<DateTime> syncedAt;
  final Value<int> rowid;
  const DailyHealthRecordsCompanion({
    this.day = const Value.absent(),
    this.steps = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.averageHeartRate = const Value.absent(),
    this.restingHeartRate = const Value.absent(),
    this.sampleCount = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyHealthRecordsCompanion.insert({
    required DateTime day,
    required int steps,
    required double sleepHours,
    required double averageHeartRate,
    required double restingHeartRate,
    this.sampleCount = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day),
       steps = Value(steps),
       sleepHours = Value(sleepHours),
       averageHeartRate = Value(averageHeartRate),
       restingHeartRate = Value(restingHeartRate);
  static Insertable<DailyHealthRecord> custom({
    Expression<DateTime>? day,
    Expression<int>? steps,
    Expression<double>? sleepHours,
    Expression<double>? averageHeartRate,
    Expression<double>? restingHeartRate,
    Expression<int>? sampleCount,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (steps != null) 'steps': steps,
      if (sleepHours != null) 'sleep_hours': sleepHours,
      if (averageHeartRate != null) 'average_heart_rate': averageHeartRate,
      if (restingHeartRate != null) 'resting_heart_rate': restingHeartRate,
      if (sampleCount != null) 'sample_count': sampleCount,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyHealthRecordsCompanion copyWith({
    Value<DateTime>? day,
    Value<int>? steps,
    Value<double>? sleepHours,
    Value<double>? averageHeartRate,
    Value<double>? restingHeartRate,
    Value<int>? sampleCount,
    Value<DateTime>? syncedAt,
    Value<int>? rowid,
  }) {
    return DailyHealthRecordsCompanion(
      day: day ?? this.day,
      steps: steps ?? this.steps,
      sleepHours: sleepHours ?? this.sleepHours,
      averageHeartRate: averageHeartRate ?? this.averageHeartRate,
      restingHeartRate: restingHeartRate ?? this.restingHeartRate,
      sampleCount: sampleCount ?? this.sampleCount,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<DateTime>(day.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (sleepHours.present) {
      map['sleep_hours'] = Variable<double>(sleepHours.value);
    }
    if (averageHeartRate.present) {
      map['average_heart_rate'] = Variable<double>(averageHeartRate.value);
    }
    if (restingHeartRate.present) {
      map['resting_heart_rate'] = Variable<double>(restingHeartRate.value);
    }
    if (sampleCount.present) {
      map['sample_count'] = Variable<int>(sampleCount.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyHealthRecordsCompanion(')
          ..write('day: $day, ')
          ..write('steps: $steps, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('averageHeartRate: $averageHeartRate, ')
          ..write('restingHeartRate: $restingHeartRate, ')
          ..write('sampleCount: $sampleCount, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EnvironmentReadingsTable extends EnvironmentReadings
    with TableInfo<$EnvironmentReadingsTable, EnvironmentReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnvironmentReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _observedAtMeta = const VerificationMeta(
    'observedAt',
  );
  @override
  late final GeneratedColumn<DateTime> observedAt = GeneratedColumn<DateTime>(
    'observed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aqiMeta = const VerificationMeta('aqi');
  @override
  late final GeneratedColumn<int> aqi = GeneratedColumn<int>(
    'aqi',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _humidityMeta = const VerificationMeta(
    'humidity',
  );
  @override
  late final GeneratedColumn<double> humidity = GeneratedColumn<double>(
    'humidity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _safetyScoreMeta = const VerificationMeta(
    'safetyScore',
  );
  @override
  late final GeneratedColumn<int> safetyScore = GeneratedColumn<int>(
    'safety_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    observedAt,
    aqi,
    humidity,
    latitude,
    longitude,
    safetyScore,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'environment_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<EnvironmentReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('observed_at')) {
      context.handle(
        _observedAtMeta,
        observedAt.isAcceptableOrUnknown(data['observed_at']!, _observedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_observedAtMeta);
    }
    if (data.containsKey('aqi')) {
      context.handle(
        _aqiMeta,
        aqi.isAcceptableOrUnknown(data['aqi']!, _aqiMeta),
      );
    } else if (isInserting) {
      context.missing(_aqiMeta);
    }
    if (data.containsKey('humidity')) {
      context.handle(
        _humidityMeta,
        humidity.isAcceptableOrUnknown(data['humidity']!, _humidityMeta),
      );
    } else if (isInserting) {
      context.missing(_humidityMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('safety_score')) {
      context.handle(
        _safetyScoreMeta,
        safetyScore.isAcceptableOrUnknown(
          data['safety_score']!,
          _safetyScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_safetyScoreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EnvironmentReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EnvironmentReading(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      observedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}observed_at'],
          )!,
      aqi:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}aqi'],
          )!,
      humidity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}humidity'],
          )!,
      latitude:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}latitude'],
          )!,
      longitude:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}longitude'],
          )!,
      safetyScore:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}safety_score'],
          )!,
    );
  }

  @override
  $EnvironmentReadingsTable createAlias(String alias) {
    return $EnvironmentReadingsTable(attachedDatabase, alias);
  }
}

class EnvironmentReading extends DataClass
    implements Insertable<EnvironmentReading> {
  final int id;
  final DateTime observedAt;
  final int aqi;
  final double humidity;
  final double latitude;
  final double longitude;
  final int safetyScore;
  const EnvironmentReading({
    required this.id,
    required this.observedAt,
    required this.aqi,
    required this.humidity,
    required this.latitude,
    required this.longitude,
    required this.safetyScore,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['observed_at'] = Variable<DateTime>(observedAt);
    map['aqi'] = Variable<int>(aqi);
    map['humidity'] = Variable<double>(humidity);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['safety_score'] = Variable<int>(safetyScore);
    return map;
  }

  EnvironmentReadingsCompanion toCompanion(bool nullToAbsent) {
    return EnvironmentReadingsCompanion(
      id: Value(id),
      observedAt: Value(observedAt),
      aqi: Value(aqi),
      humidity: Value(humidity),
      latitude: Value(latitude),
      longitude: Value(longitude),
      safetyScore: Value(safetyScore),
    );
  }

  factory EnvironmentReading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EnvironmentReading(
      id: serializer.fromJson<int>(json['id']),
      observedAt: serializer.fromJson<DateTime>(json['observedAt']),
      aqi: serializer.fromJson<int>(json['aqi']),
      humidity: serializer.fromJson<double>(json['humidity']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      safetyScore: serializer.fromJson<int>(json['safetyScore']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'observedAt': serializer.toJson<DateTime>(observedAt),
      'aqi': serializer.toJson<int>(aqi),
      'humidity': serializer.toJson<double>(humidity),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'safetyScore': serializer.toJson<int>(safetyScore),
    };
  }

  EnvironmentReading copyWith({
    int? id,
    DateTime? observedAt,
    int? aqi,
    double? humidity,
    double? latitude,
    double? longitude,
    int? safetyScore,
  }) => EnvironmentReading(
    id: id ?? this.id,
    observedAt: observedAt ?? this.observedAt,
    aqi: aqi ?? this.aqi,
    humidity: humidity ?? this.humidity,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    safetyScore: safetyScore ?? this.safetyScore,
  );
  EnvironmentReading copyWithCompanion(EnvironmentReadingsCompanion data) {
    return EnvironmentReading(
      id: data.id.present ? data.id.value : this.id,
      observedAt:
          data.observedAt.present ? data.observedAt.value : this.observedAt,
      aqi: data.aqi.present ? data.aqi.value : this.aqi,
      humidity: data.humidity.present ? data.humidity.value : this.humidity,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      safetyScore:
          data.safetyScore.present ? data.safetyScore.value : this.safetyScore,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentReading(')
          ..write('id: $id, ')
          ..write('observedAt: $observedAt, ')
          ..write('aqi: $aqi, ')
          ..write('humidity: $humidity, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('safetyScore: $safetyScore')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    observedAt,
    aqi,
    humidity,
    latitude,
    longitude,
    safetyScore,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EnvironmentReading &&
          other.id == this.id &&
          other.observedAt == this.observedAt &&
          other.aqi == this.aqi &&
          other.humidity == this.humidity &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.safetyScore == this.safetyScore);
}

class EnvironmentReadingsCompanion extends UpdateCompanion<EnvironmentReading> {
  final Value<int> id;
  final Value<DateTime> observedAt;
  final Value<int> aqi;
  final Value<double> humidity;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<int> safetyScore;
  const EnvironmentReadingsCompanion({
    this.id = const Value.absent(),
    this.observedAt = const Value.absent(),
    this.aqi = const Value.absent(),
    this.humidity = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.safetyScore = const Value.absent(),
  });
  EnvironmentReadingsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime observedAt,
    required int aqi,
    required double humidity,
    required double latitude,
    required double longitude,
    required int safetyScore,
  }) : observedAt = Value(observedAt),
       aqi = Value(aqi),
       humidity = Value(humidity),
       latitude = Value(latitude),
       longitude = Value(longitude),
       safetyScore = Value(safetyScore);
  static Insertable<EnvironmentReading> custom({
    Expression<int>? id,
    Expression<DateTime>? observedAt,
    Expression<int>? aqi,
    Expression<double>? humidity,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<int>? safetyScore,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (observedAt != null) 'observed_at': observedAt,
      if (aqi != null) 'aqi': aqi,
      if (humidity != null) 'humidity': humidity,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (safetyScore != null) 'safety_score': safetyScore,
    });
  }

  EnvironmentReadingsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? observedAt,
    Value<int>? aqi,
    Value<double>? humidity,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<int>? safetyScore,
  }) {
    return EnvironmentReadingsCompanion(
      id: id ?? this.id,
      observedAt: observedAt ?? this.observedAt,
      aqi: aqi ?? this.aqi,
      humidity: humidity ?? this.humidity,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      safetyScore: safetyScore ?? this.safetyScore,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (observedAt.present) {
      map['observed_at'] = Variable<DateTime>(observedAt.value);
    }
    if (aqi.present) {
      map['aqi'] = Variable<int>(aqi.value);
    }
    if (humidity.present) {
      map['humidity'] = Variable<double>(humidity.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (safetyScore.present) {
      map['safety_score'] = Variable<int>(safetyScore.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnvironmentReadingsCompanion(')
          ..write('id: $id, ')
          ..write('observedAt: $observedAt, ')
          ..write('aqi: $aqi, ')
          ..write('humidity: $humidity, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('safetyScore: $safetyScore')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DailyHealthRecordsTable dailyHealthRecords =
      $DailyHealthRecordsTable(this);
  late final $EnvironmentReadingsTable environmentReadings =
      $EnvironmentReadingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    dailyHealthRecords,
    environmentReadings,
  ];
}

typedef $$DailyHealthRecordsTableCreateCompanionBuilder =
    DailyHealthRecordsCompanion Function({
      required DateTime day,
      required int steps,
      required double sleepHours,
      required double averageHeartRate,
      required double restingHeartRate,
      Value<int> sampleCount,
      Value<DateTime> syncedAt,
      Value<int> rowid,
    });
typedef $$DailyHealthRecordsTableUpdateCompanionBuilder =
    DailyHealthRecordsCompanion Function({
      Value<DateTime> day,
      Value<int> steps,
      Value<double> sleepHours,
      Value<double> averageHeartRate,
      Value<double> restingHeartRate,
      Value<int> sampleCount,
      Value<DateTime> syncedAt,
      Value<int> rowid,
    });

class $$DailyHealthRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyHealthRecordsTable> {
  $$DailyHealthRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get averageHeartRate => $composableBuilder(
    column: $table.averageHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get restingHeartRate => $composableBuilder(
    column: $table.restingHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sampleCount => $composableBuilder(
    column: $table.sampleCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyHealthRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyHealthRecordsTable> {
  $$DailyHealthRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get averageHeartRate => $composableBuilder(
    column: $table.averageHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get restingHeartRate => $composableBuilder(
    column: $table.restingHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sampleCount => $composableBuilder(
    column: $table.sampleCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyHealthRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyHealthRecordsTable> {
  $$DailyHealthRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => column,
  );

  GeneratedColumn<double> get averageHeartRate => $composableBuilder(
    column: $table.averageHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get restingHeartRate => $composableBuilder(
    column: $table.restingHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sampleCount => $composableBuilder(
    column: $table.sampleCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$DailyHealthRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyHealthRecordsTable,
          DailyHealthRecord,
          $$DailyHealthRecordsTableFilterComposer,
          $$DailyHealthRecordsTableOrderingComposer,
          $$DailyHealthRecordsTableAnnotationComposer,
          $$DailyHealthRecordsTableCreateCompanionBuilder,
          $$DailyHealthRecordsTableUpdateCompanionBuilder,
          (
            DailyHealthRecord,
            BaseReferences<
              _$AppDatabase,
              $DailyHealthRecordsTable,
              DailyHealthRecord
            >,
          ),
          DailyHealthRecord,
          PrefetchHooks Function()
        > {
  $$DailyHealthRecordsTableTableManager(
    _$AppDatabase db,
    $DailyHealthRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$DailyHealthRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$DailyHealthRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$DailyHealthRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> day = const Value.absent(),
                Value<int> steps = const Value.absent(),
                Value<double> sleepHours = const Value.absent(),
                Value<double> averageHeartRate = const Value.absent(),
                Value<double> restingHeartRate = const Value.absent(),
                Value<int> sampleCount = const Value.absent(),
                Value<DateTime> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyHealthRecordsCompanion(
                day: day,
                steps: steps,
                sleepHours: sleepHours,
                averageHeartRate: averageHeartRate,
                restingHeartRate: restingHeartRate,
                sampleCount: sampleCount,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime day,
                required int steps,
                required double sleepHours,
                required double averageHeartRate,
                required double restingHeartRate,
                Value<int> sampleCount = const Value.absent(),
                Value<DateTime> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyHealthRecordsCompanion.insert(
                day: day,
                steps: steps,
                sleepHours: sleepHours,
                averageHeartRate: averageHeartRate,
                restingHeartRate: restingHeartRate,
                sampleCount: sampleCount,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyHealthRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyHealthRecordsTable,
      DailyHealthRecord,
      $$DailyHealthRecordsTableFilterComposer,
      $$DailyHealthRecordsTableOrderingComposer,
      $$DailyHealthRecordsTableAnnotationComposer,
      $$DailyHealthRecordsTableCreateCompanionBuilder,
      $$DailyHealthRecordsTableUpdateCompanionBuilder,
      (
        DailyHealthRecord,
        BaseReferences<
          _$AppDatabase,
          $DailyHealthRecordsTable,
          DailyHealthRecord
        >,
      ),
      DailyHealthRecord,
      PrefetchHooks Function()
    >;
typedef $$EnvironmentReadingsTableCreateCompanionBuilder =
    EnvironmentReadingsCompanion Function({
      Value<int> id,
      required DateTime observedAt,
      required int aqi,
      required double humidity,
      required double latitude,
      required double longitude,
      required int safetyScore,
    });
typedef $$EnvironmentReadingsTableUpdateCompanionBuilder =
    EnvironmentReadingsCompanion Function({
      Value<int> id,
      Value<DateTime> observedAt,
      Value<int> aqi,
      Value<double> humidity,
      Value<double> latitude,
      Value<double> longitude,
      Value<int> safetyScore,
    });

class $$EnvironmentReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $EnvironmentReadingsTable> {
  $$EnvironmentReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get observedAt => $composableBuilder(
    column: $table.observedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aqi => $composableBuilder(
    column: $table.aqi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get humidity => $composableBuilder(
    column: $table.humidity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get safetyScore => $composableBuilder(
    column: $table.safetyScore,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EnvironmentReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $EnvironmentReadingsTable> {
  $$EnvironmentReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get observedAt => $composableBuilder(
    column: $table.observedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aqi => $composableBuilder(
    column: $table.aqi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get humidity => $composableBuilder(
    column: $table.humidity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get safetyScore => $composableBuilder(
    column: $table.safetyScore,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EnvironmentReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EnvironmentReadingsTable> {
  $$EnvironmentReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get observedAt => $composableBuilder(
    column: $table.observedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get aqi =>
      $composableBuilder(column: $table.aqi, builder: (column) => column);

  GeneratedColumn<double> get humidity =>
      $composableBuilder(column: $table.humidity, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<int> get safetyScore => $composableBuilder(
    column: $table.safetyScore,
    builder: (column) => column,
  );
}

class $$EnvironmentReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EnvironmentReadingsTable,
          EnvironmentReading,
          $$EnvironmentReadingsTableFilterComposer,
          $$EnvironmentReadingsTableOrderingComposer,
          $$EnvironmentReadingsTableAnnotationComposer,
          $$EnvironmentReadingsTableCreateCompanionBuilder,
          $$EnvironmentReadingsTableUpdateCompanionBuilder,
          (
            EnvironmentReading,
            BaseReferences<
              _$AppDatabase,
              $EnvironmentReadingsTable,
              EnvironmentReading
            >,
          ),
          EnvironmentReading,
          PrefetchHooks Function()
        > {
  $$EnvironmentReadingsTableTableManager(
    _$AppDatabase db,
    $EnvironmentReadingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$EnvironmentReadingsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$EnvironmentReadingsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$EnvironmentReadingsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> observedAt = const Value.absent(),
                Value<int> aqi = const Value.absent(),
                Value<double> humidity = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<int> safetyScore = const Value.absent(),
              }) => EnvironmentReadingsCompanion(
                id: id,
                observedAt: observedAt,
                aqi: aqi,
                humidity: humidity,
                latitude: latitude,
                longitude: longitude,
                safetyScore: safetyScore,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime observedAt,
                required int aqi,
                required double humidity,
                required double latitude,
                required double longitude,
                required int safetyScore,
              }) => EnvironmentReadingsCompanion.insert(
                id: id,
                observedAt: observedAt,
                aqi: aqi,
                humidity: humidity,
                latitude: latitude,
                longitude: longitude,
                safetyScore: safetyScore,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EnvironmentReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EnvironmentReadingsTable,
      EnvironmentReading,
      $$EnvironmentReadingsTableFilterComposer,
      $$EnvironmentReadingsTableOrderingComposer,
      $$EnvironmentReadingsTableAnnotationComposer,
      $$EnvironmentReadingsTableCreateCompanionBuilder,
      $$EnvironmentReadingsTableUpdateCompanionBuilder,
      (
        EnvironmentReading,
        BaseReferences<
          _$AppDatabase,
          $EnvironmentReadingsTable,
          EnvironmentReading
        >,
      ),
      EnvironmentReading,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DailyHealthRecordsTableTableManager get dailyHealthRecords =>
      $$DailyHealthRecordsTableTableManager(_db, _db.dailyHealthRecords);
  $$EnvironmentReadingsTableTableManager get environmentReadings =>
      $$EnvironmentReadingsTableTableManager(_db, _db.environmentReadings);
}

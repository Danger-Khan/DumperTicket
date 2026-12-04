// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engineer_db.dart';

// ignore_for_file: type=lint
class $SiteTable extends Site with TableInfo<$SiteTable, SiteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SiteTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 6,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exitLatMeta = const VerificationMeta(
    'exitLat',
  );
  @override
  late final GeneratedColumn<double> exitLat = GeneratedColumn<double>(
    'exit_lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exitLngMeta = const VerificationMeta(
    'exitLng',
  );
  @override
  late final GeneratedColumn<double> exitLng = GeneratedColumn<double>(
    'exit_lng',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _radiusMMeta = const VerificationMeta(
    'radiusM',
  );
  @override
  late final GeneratedColumn<int> radiusM = GeneratedColumn<int>(
    'radius_m',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(150),
  );
  static const VerificationMeta _counterDayMeta = const VerificationMeta(
    'counterDay',
  );
  @override
  late final GeneratedColumn<String> counterDay = GeneratedColumn<String>(
    'counter_day',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _counterMeta = const VerificationMeta(
    'counter',
  );
  @override
  late final GeneratedColumn<int> counter = GeneratedColumn<int>(
    'counter',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    exitLat,
    exitLng,
    radiusM,
    counterDay,
    counter,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'site';
  @override
  VerificationContext validateIntegrity(
    Insertable<SiteData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('exit_lat')) {
      context.handle(
        _exitLatMeta,
        exitLat.isAcceptableOrUnknown(data['exit_lat']!, _exitLatMeta),
      );
    }
    if (data.containsKey('exit_lng')) {
      context.handle(
        _exitLngMeta,
        exitLng.isAcceptableOrUnknown(data['exit_lng']!, _exitLngMeta),
      );
    }
    if (data.containsKey('radius_m')) {
      context.handle(
        _radiusMMeta,
        radiusM.isAcceptableOrUnknown(data['radius_m']!, _radiusMMeta),
      );
    }
    if (data.containsKey('counter_day')) {
      context.handle(
        _counterDayMeta,
        counterDay.isAcceptableOrUnknown(data['counter_day']!, _counterDayMeta),
      );
    }
    if (data.containsKey('counter')) {
      context.handle(
        _counterMeta,
        counter.isAcceptableOrUnknown(data['counter']!, _counterMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SiteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SiteData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      exitLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}exit_lat'],
      ),
      exitLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}exit_lng'],
      ),
      radiusM: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}radius_m'],
      )!,
      counterDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counter_day'],
      ),
      counter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}counter'],
      )!,
    );
  }

  @override
  $SiteTable createAlias(String alias) {
    return $SiteTable(attachedDatabase, alias);
  }
}

class SiteData extends DataClass implements Insertable<SiteData> {
  final int id;
  final String code;
  final String name;
  final double? exitLat;
  final double? exitLng;
  final int radiusM;
  final String? counterDay;
  final int counter;
  const SiteData({
    required this.id,
    required this.code,
    required this.name,
    this.exitLat,
    this.exitLng,
    required this.radiusM,
    this.counterDay,
    required this.counter,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || exitLat != null) {
      map['exit_lat'] = Variable<double>(exitLat);
    }
    if (!nullToAbsent || exitLng != null) {
      map['exit_lng'] = Variable<double>(exitLng);
    }
    map['radius_m'] = Variable<int>(radiusM);
    if (!nullToAbsent || counterDay != null) {
      map['counter_day'] = Variable<String>(counterDay);
    }
    map['counter'] = Variable<int>(counter);
    return map;
  }

  SiteCompanion toCompanion(bool nullToAbsent) {
    return SiteCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      exitLat: exitLat == null && nullToAbsent
          ? const Value.absent()
          : Value(exitLat),
      exitLng: exitLng == null && nullToAbsent
          ? const Value.absent()
          : Value(exitLng),
      radiusM: Value(radiusM),
      counterDay: counterDay == null && nullToAbsent
          ? const Value.absent()
          : Value(counterDay),
      counter: Value(counter),
    );
  }

  factory SiteData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SiteData(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      exitLat: serializer.fromJson<double?>(json['exitLat']),
      exitLng: serializer.fromJson<double?>(json['exitLng']),
      radiusM: serializer.fromJson<int>(json['radiusM']),
      counterDay: serializer.fromJson<String?>(json['counterDay']),
      counter: serializer.fromJson<int>(json['counter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'exitLat': serializer.toJson<double?>(exitLat),
      'exitLng': serializer.toJson<double?>(exitLng),
      'radiusM': serializer.toJson<int>(radiusM),
      'counterDay': serializer.toJson<String?>(counterDay),
      'counter': serializer.toJson<int>(counter),
    };
  }

  SiteData copyWith({
    int? id,
    String? code,
    String? name,
    Value<double?> exitLat = const Value.absent(),
    Value<double?> exitLng = const Value.absent(),
    int? radiusM,
    Value<String?> counterDay = const Value.absent(),
    int? counter,
  }) => SiteData(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    exitLat: exitLat.present ? exitLat.value : this.exitLat,
    exitLng: exitLng.present ? exitLng.value : this.exitLng,
    radiusM: radiusM ?? this.radiusM,
    counterDay: counterDay.present ? counterDay.value : this.counterDay,
    counter: counter ?? this.counter,
  );
  SiteData copyWithCompanion(SiteCompanion data) {
    return SiteData(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      exitLat: data.exitLat.present ? data.exitLat.value : this.exitLat,
      exitLng: data.exitLng.present ? data.exitLng.value : this.exitLng,
      radiusM: data.radiusM.present ? data.radiusM.value : this.radiusM,
      counterDay: data.counterDay.present
          ? data.counterDay.value
          : this.counterDay,
      counter: data.counter.present ? data.counter.value : this.counter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SiteData(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('exitLat: $exitLat, ')
          ..write('exitLng: $exitLng, ')
          ..write('radiusM: $radiusM, ')
          ..write('counterDay: $counterDay, ')
          ..write('counter: $counter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    name,
    exitLat,
    exitLng,
    radiusM,
    counterDay,
    counter,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SiteData &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.exitLat == this.exitLat &&
          other.exitLng == this.exitLng &&
          other.radiusM == this.radiusM &&
          other.counterDay == this.counterDay &&
          other.counter == this.counter);
}

class SiteCompanion extends UpdateCompanion<SiteData> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<double?> exitLat;
  final Value<double?> exitLng;
  final Value<int> radiusM;
  final Value<String?> counterDay;
  final Value<int> counter;
  const SiteCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.exitLat = const Value.absent(),
    this.exitLng = const Value.absent(),
    this.radiusM = const Value.absent(),
    this.counterDay = const Value.absent(),
    this.counter = const Value.absent(),
  });
  SiteCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    this.exitLat = const Value.absent(),
    this.exitLng = const Value.absent(),
    this.radiusM = const Value.absent(),
    this.counterDay = const Value.absent(),
    this.counter = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<SiteData> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<double>? exitLat,
    Expression<double>? exitLng,
    Expression<int>? radiusM,
    Expression<String>? counterDay,
    Expression<int>? counter,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (exitLat != null) 'exit_lat': exitLat,
      if (exitLng != null) 'exit_lng': exitLng,
      if (radiusM != null) 'radius_m': radiusM,
      if (counterDay != null) 'counter_day': counterDay,
      if (counter != null) 'counter': counter,
    });
  }

  SiteCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<double?>? exitLat,
    Value<double?>? exitLng,
    Value<int>? radiusM,
    Value<String?>? counterDay,
    Value<int>? counter,
  }) {
    return SiteCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      exitLat: exitLat ?? this.exitLat,
      exitLng: exitLng ?? this.exitLng,
      radiusM: radiusM ?? this.radiusM,
      counterDay: counterDay ?? this.counterDay,
      counter: counter ?? this.counter,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (exitLat.present) {
      map['exit_lat'] = Variable<double>(exitLat.value);
    }
    if (exitLng.present) {
      map['exit_lng'] = Variable<double>(exitLng.value);
    }
    if (radiusM.present) {
      map['radius_m'] = Variable<int>(radiusM.value);
    }
    if (counterDay.present) {
      map['counter_day'] = Variable<String>(counterDay.value);
    }
    if (counter.present) {
      map['counter'] = Variable<int>(counter.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SiteCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('exitLat: $exitLat, ')
          ..write('exitLng: $exitLng, ')
          ..write('radiusM: $radiusM, ')
          ..write('counterDay: $counterDay, ')
          ..write('counter: $counter')
          ..write(')'))
        .toString();
  }
}

class $OperatorsTable extends Operators
    with TableInfo<$OperatorsTable, Operator> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OperatorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _opIdMeta = const VerificationMeta('opId');
  @override
  late final GeneratedColumn<String> opId = GeneratedColumn<String>(
    'op_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plateMeta = const VerificationMeta('plate');
  @override
  late final GeneratedColumn<String> plate = GeneratedColumn<String>(
    'plate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publicKeyMeta = const VerificationMeta(
    'publicKey',
  );
  @override
  late final GeneratedColumn<Uint8List> publicKey = GeneratedColumn<Uint8List>(
    'public_key',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _registeredAtMeta = const VerificationMeta(
    'registeredAt',
  );
  @override
  late final GeneratedColumn<DateTime> registeredAt = GeneratedColumn<DateTime>(
    'registered_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    opId,
    name,
    plate,
    publicKey,
    active,
    registeredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'operators';
  @override
  VerificationContext validateIntegrity(
    Insertable<Operator> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('op_id')) {
      context.handle(
        _opIdMeta,
        opId.isAcceptableOrUnknown(data['op_id']!, _opIdMeta),
      );
    } else if (isInserting) {
      context.missing(_opIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('plate')) {
      context.handle(
        _plateMeta,
        plate.isAcceptableOrUnknown(data['plate']!, _plateMeta),
      );
    } else if (isInserting) {
      context.missing(_plateMeta);
    }
    if (data.containsKey('public_key')) {
      context.handle(
        _publicKeyMeta,
        publicKey.isAcceptableOrUnknown(data['public_key']!, _publicKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_publicKeyMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('registered_at')) {
      context.handle(
        _registeredAtMeta,
        registeredAt.isAcceptableOrUnknown(
          data['registered_at']!,
          _registeredAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_registeredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {opId};
  @override
  Operator map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Operator(
      opId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      plate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plate'],
      )!,
      publicKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}public_key'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      registeredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}registered_at'],
      )!,
    );
  }

  @override
  $OperatorsTable createAlias(String alias) {
    return $OperatorsTable(attachedDatabase, alias);
  }
}

class Operator extends DataClass implements Insertable<Operator> {
  final String opId;
  final String name;
  final String plate;
  final Uint8List publicKey;
  final bool active;
  final DateTime registeredAt;
  const Operator({
    required this.opId,
    required this.name,
    required this.plate,
    required this.publicKey,
    required this.active,
    required this.registeredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['op_id'] = Variable<String>(opId);
    map['name'] = Variable<String>(name);
    map['plate'] = Variable<String>(plate);
    map['public_key'] = Variable<Uint8List>(publicKey);
    map['active'] = Variable<bool>(active);
    map['registered_at'] = Variable<DateTime>(registeredAt);
    return map;
  }

  OperatorsCompanion toCompanion(bool nullToAbsent) {
    return OperatorsCompanion(
      opId: Value(opId),
      name: Value(name),
      plate: Value(plate),
      publicKey: Value(publicKey),
      active: Value(active),
      registeredAt: Value(registeredAt),
    );
  }

  factory Operator.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Operator(
      opId: serializer.fromJson<String>(json['opId']),
      name: serializer.fromJson<String>(json['name']),
      plate: serializer.fromJson<String>(json['plate']),
      publicKey: serializer.fromJson<Uint8List>(json['publicKey']),
      active: serializer.fromJson<bool>(json['active']),
      registeredAt: serializer.fromJson<DateTime>(json['registeredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'opId': serializer.toJson<String>(opId),
      'name': serializer.toJson<String>(name),
      'plate': serializer.toJson<String>(plate),
      'publicKey': serializer.toJson<Uint8List>(publicKey),
      'active': serializer.toJson<bool>(active),
      'registeredAt': serializer.toJson<DateTime>(registeredAt),
    };
  }

  Operator copyWith({
    String? opId,
    String? name,
    String? plate,
    Uint8List? publicKey,
    bool? active,
    DateTime? registeredAt,
  }) => Operator(
    opId: opId ?? this.opId,
    name: name ?? this.name,
    plate: plate ?? this.plate,
    publicKey: publicKey ?? this.publicKey,
    active: active ?? this.active,
    registeredAt: registeredAt ?? this.registeredAt,
  );
  Operator copyWithCompanion(OperatorsCompanion data) {
    return Operator(
      opId: data.opId.present ? data.opId.value : this.opId,
      name: data.name.present ? data.name.value : this.name,
      plate: data.plate.present ? data.plate.value : this.plate,
      publicKey: data.publicKey.present ? data.publicKey.value : this.publicKey,
      active: data.active.present ? data.active.value : this.active,
      registeredAt: data.registeredAt.present
          ? data.registeredAt.value
          : this.registeredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Operator(')
          ..write('opId: $opId, ')
          ..write('name: $name, ')
          ..write('plate: $plate, ')
          ..write('publicKey: $publicKey, ')
          ..write('active: $active, ')
          ..write('registeredAt: $registeredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    opId,
    name,
    plate,
    $driftBlobEquality.hash(publicKey),
    active,
    registeredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Operator &&
          other.opId == this.opId &&
          other.name == this.name &&
          other.plate == this.plate &&
          $driftBlobEquality.equals(other.publicKey, this.publicKey) &&
          other.active == this.active &&
          other.registeredAt == this.registeredAt);
}

class OperatorsCompanion extends UpdateCompanion<Operator> {
  final Value<String> opId;
  final Value<String> name;
  final Value<String> plate;
  final Value<Uint8List> publicKey;
  final Value<bool> active;
  final Value<DateTime> registeredAt;
  final Value<int> rowid;
  const OperatorsCompanion({
    this.opId = const Value.absent(),
    this.name = const Value.absent(),
    this.plate = const Value.absent(),
    this.publicKey = const Value.absent(),
    this.active = const Value.absent(),
    this.registeredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OperatorsCompanion.insert({
    required String opId,
    required String name,
    required String plate,
    required Uint8List publicKey,
    this.active = const Value.absent(),
    required DateTime registeredAt,
    this.rowid = const Value.absent(),
  }) : opId = Value(opId),
       name = Value(name),
       plate = Value(plate),
       publicKey = Value(publicKey),
       registeredAt = Value(registeredAt);
  static Insertable<Operator> custom({
    Expression<String>? opId,
    Expression<String>? name,
    Expression<String>? plate,
    Expression<Uint8List>? publicKey,
    Expression<bool>? active,
    Expression<DateTime>? registeredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (opId != null) 'op_id': opId,
      if (name != null) 'name': name,
      if (plate != null) 'plate': plate,
      if (publicKey != null) 'public_key': publicKey,
      if (active != null) 'active': active,
      if (registeredAt != null) 'registered_at': registeredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OperatorsCompanion copyWith({
    Value<String>? opId,
    Value<String>? name,
    Value<String>? plate,
    Value<Uint8List>? publicKey,
    Value<bool>? active,
    Value<DateTime>? registeredAt,
    Value<int>? rowid,
  }) {
    return OperatorsCompanion(
      opId: opId ?? this.opId,
      name: name ?? this.name,
      plate: plate ?? this.plate,
      publicKey: publicKey ?? this.publicKey,
      active: active ?? this.active,
      registeredAt: registeredAt ?? this.registeredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (opId.present) {
      map['op_id'] = Variable<String>(opId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (plate.present) {
      map['plate'] = Variable<String>(plate.value);
    }
    if (publicKey.present) {
      map['public_key'] = Variable<Uint8List>(publicKey.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (registeredAt.present) {
      map['registered_at'] = Variable<DateTime>(registeredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OperatorsCompanion(')
          ..write('opId: $opId, ')
          ..write('name: $name, ')
          ..write('plate: $plate, ')
          ..write('publicKey: $publicKey, ')
          ..write('active: $active, ')
          ..write('registeredAt: $registeredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TicketsTable extends Tickets with TableInfo<$TicketsTable, Ticket> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TicketsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dayKeyMeta = const VerificationMeta('dayKey');
  @override
  late final GeneratedColumn<String> dayKey = GeneratedColumn<String>(
    'day_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ticketNoMeta = const VerificationMeta(
    'ticketNo',
  );
  @override
  late final GeneratedColumn<String> ticketNo = GeneratedColumn<String>(
    'ticket_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opIdMeta = const VerificationMeta('opId');
  @override
  late final GeneratedColumn<String> opId = GeneratedColumn<String>(
    'op_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES operators (op_id)',
    ),
  );
  static const VerificationMeta _plateMeta = const VerificationMeta('plate');
  @override
  late final GeneratedColumn<String> plate = GeneratedColumn<String>(
    'plate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qrAtMeta = const VerificationMeta('qrAt');
  @override
  late final GeneratedColumn<DateTime> qrAt = GeneratedColumn<DateTime>(
    'qr_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scanAtMeta = const VerificationMeta('scanAt');
  @override
  late final GeneratedColumn<DateTime> scanAt = GeneratedColumn<DateTime>(
    'scan_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nonceMeta = const VerificationMeta('nonce');
  @override
  late final GeneratedColumn<String> nonce = GeneratedColumn<String>(
    'nonce',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opLatMeta = const VerificationMeta('opLat');
  @override
  late final GeneratedColumn<double> opLat = GeneratedColumn<double>(
    'op_lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _opLngMeta = const VerificationMeta('opLng');
  @override
  late final GeneratedColumn<double> opLng = GeneratedColumn<double>(
    'op_lng',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _engLatMeta = const VerificationMeta('engLat');
  @override
  late final GeneratedColumn<double> engLat = GeneratedColumn<double>(
    'eng_lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _engLngMeta = const VerificationMeta('engLng');
  @override
  late final GeneratedColumn<double> engLng = GeneratedColumn<double>(
    'eng_lng',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceMMeta = const VerificationMeta(
    'distanceM',
  );
  @override
  late final GeneratedColumn<int> distanceM = GeneratedColumn<int>(
    'distance_m',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawQrMeta = const VerificationMeta('rawQr');
  @override
  late final GeneratedColumn<String> rawQr = GeneratedColumn<String>(
    'raw_qr',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prevHashMeta = const VerificationMeta(
    'prevHash',
  );
  @override
  late final GeneratedColumn<String> prevHash = GeneratedColumn<String>(
    'prev_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hashMeta = const VerificationMeta('hash');
  @override
  late final GeneratedColumn<String> hash = GeneratedColumn<String>(
    'hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dayKey,
    ticketNo,
    opId,
    plate,
    qrAt,
    scanAt,
    nonce,
    opLat,
    opLng,
    engLat,
    engLng,
    distanceM,
    rawQr,
    prevHash,
    hash,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tickets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ticket> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('day_key')) {
      context.handle(
        _dayKeyMeta,
        dayKey.isAcceptableOrUnknown(data['day_key']!, _dayKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dayKeyMeta);
    }
    if (data.containsKey('ticket_no')) {
      context.handle(
        _ticketNoMeta,
        ticketNo.isAcceptableOrUnknown(data['ticket_no']!, _ticketNoMeta),
      );
    } else if (isInserting) {
      context.missing(_ticketNoMeta);
    }
    if (data.containsKey('op_id')) {
      context.handle(
        _opIdMeta,
        opId.isAcceptableOrUnknown(data['op_id']!, _opIdMeta),
      );
    } else if (isInserting) {
      context.missing(_opIdMeta);
    }
    if (data.containsKey('plate')) {
      context.handle(
        _plateMeta,
        plate.isAcceptableOrUnknown(data['plate']!, _plateMeta),
      );
    } else if (isInserting) {
      context.missing(_plateMeta);
    }
    if (data.containsKey('qr_at')) {
      context.handle(
        _qrAtMeta,
        qrAt.isAcceptableOrUnknown(data['qr_at']!, _qrAtMeta),
      );
    } else if (isInserting) {
      context.missing(_qrAtMeta);
    }
    if (data.containsKey('scan_at')) {
      context.handle(
        _scanAtMeta,
        scanAt.isAcceptableOrUnknown(data['scan_at']!, _scanAtMeta),
      );
    } else if (isInserting) {
      context.missing(_scanAtMeta);
    }
    if (data.containsKey('nonce')) {
      context.handle(
        _nonceMeta,
        nonce.isAcceptableOrUnknown(data['nonce']!, _nonceMeta),
      );
    } else if (isInserting) {
      context.missing(_nonceMeta);
    }
    if (data.containsKey('op_lat')) {
      context.handle(
        _opLatMeta,
        opLat.isAcceptableOrUnknown(data['op_lat']!, _opLatMeta),
      );
    }
    if (data.containsKey('op_lng')) {
      context.handle(
        _opLngMeta,
        opLng.isAcceptableOrUnknown(data['op_lng']!, _opLngMeta),
      );
    }
    if (data.containsKey('eng_lat')) {
      context.handle(
        _engLatMeta,
        engLat.isAcceptableOrUnknown(data['eng_lat']!, _engLatMeta),
      );
    }
    if (data.containsKey('eng_lng')) {
      context.handle(
        _engLngMeta,
        engLng.isAcceptableOrUnknown(data['eng_lng']!, _engLngMeta),
      );
    }
    if (data.containsKey('distance_m')) {
      context.handle(
        _distanceMMeta,
        distanceM.isAcceptableOrUnknown(data['distance_m']!, _distanceMMeta),
      );
    }
    if (data.containsKey('raw_qr')) {
      context.handle(
        _rawQrMeta,
        rawQr.isAcceptableOrUnknown(data['raw_qr']!, _rawQrMeta),
      );
    } else if (isInserting) {
      context.missing(_rawQrMeta);
    }
    if (data.containsKey('prev_hash')) {
      context.handle(
        _prevHashMeta,
        prevHash.isAcceptableOrUnknown(data['prev_hash']!, _prevHashMeta),
      );
    } else if (isInserting) {
      context.missing(_prevHashMeta);
    }
    if (data.containsKey('hash')) {
      context.handle(
        _hashMeta,
        hash.isAcceptableOrUnknown(data['hash']!, _hashMeta),
      );
    } else if (isInserting) {
      context.missing(_hashMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {dayKey, ticketNo},
    {opId, nonce},
  ];
  @override
  Ticket map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ticket(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day_key'],
      )!,
      ticketNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ticket_no'],
      )!,
      opId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_id'],
      )!,
      plate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plate'],
      )!,
      qrAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}qr_at'],
      )!,
      scanAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scan_at'],
      )!,
      nonce: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nonce'],
      )!,
      opLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}op_lat'],
      ),
      opLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}op_lng'],
      ),
      engLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}eng_lat'],
      ),
      engLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}eng_lng'],
      ),
      distanceM: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_m'],
      ),
      rawQr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_qr'],
      )!,
      prevHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prev_hash'],
      )!,
      hash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hash'],
      )!,
    );
  }

  @override
  $TicketsTable createAlias(String alias) {
    return $TicketsTable(attachedDatabase, alias);
  }
}

class Ticket extends DataClass implements Insertable<Ticket> {
  final int id;
  final String dayKey;
  final String ticketNo;
  final String opId;
  final String plate;
  final DateTime qrAt;
  final DateTime scanAt;
  final String nonce;
  final double? opLat;
  final double? opLng;
  final double? engLat;
  final double? engLng;
  final int? distanceM;
  final String rawQr;
  final String prevHash;
  final String hash;
  const Ticket({
    required this.id,
    required this.dayKey,
    required this.ticketNo,
    required this.opId,
    required this.plate,
    required this.qrAt,
    required this.scanAt,
    required this.nonce,
    this.opLat,
    this.opLng,
    this.engLat,
    this.engLng,
    this.distanceM,
    required this.rawQr,
    required this.prevHash,
    required this.hash,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['day_key'] = Variable<String>(dayKey);
    map['ticket_no'] = Variable<String>(ticketNo);
    map['op_id'] = Variable<String>(opId);
    map['plate'] = Variable<String>(plate);
    map['qr_at'] = Variable<DateTime>(qrAt);
    map['scan_at'] = Variable<DateTime>(scanAt);
    map['nonce'] = Variable<String>(nonce);
    if (!nullToAbsent || opLat != null) {
      map['op_lat'] = Variable<double>(opLat);
    }
    if (!nullToAbsent || opLng != null) {
      map['op_lng'] = Variable<double>(opLng);
    }
    if (!nullToAbsent || engLat != null) {
      map['eng_lat'] = Variable<double>(engLat);
    }
    if (!nullToAbsent || engLng != null) {
      map['eng_lng'] = Variable<double>(engLng);
    }
    if (!nullToAbsent || distanceM != null) {
      map['distance_m'] = Variable<int>(distanceM);
    }
    map['raw_qr'] = Variable<String>(rawQr);
    map['prev_hash'] = Variable<String>(prevHash);
    map['hash'] = Variable<String>(hash);
    return map;
  }

  TicketsCompanion toCompanion(bool nullToAbsent) {
    return TicketsCompanion(
      id: Value(id),
      dayKey: Value(dayKey),
      ticketNo: Value(ticketNo),
      opId: Value(opId),
      plate: Value(plate),
      qrAt: Value(qrAt),
      scanAt: Value(scanAt),
      nonce: Value(nonce),
      opLat: opLat == null && nullToAbsent
          ? const Value.absent()
          : Value(opLat),
      opLng: opLng == null && nullToAbsent
          ? const Value.absent()
          : Value(opLng),
      engLat: engLat == null && nullToAbsent
          ? const Value.absent()
          : Value(engLat),
      engLng: engLng == null && nullToAbsent
          ? const Value.absent()
          : Value(engLng),
      distanceM: distanceM == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceM),
      rawQr: Value(rawQr),
      prevHash: Value(prevHash),
      hash: Value(hash),
    );
  }

  factory Ticket.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ticket(
      id: serializer.fromJson<int>(json['id']),
      dayKey: serializer.fromJson<String>(json['dayKey']),
      ticketNo: serializer.fromJson<String>(json['ticketNo']),
      opId: serializer.fromJson<String>(json['opId']),
      plate: serializer.fromJson<String>(json['plate']),
      qrAt: serializer.fromJson<DateTime>(json['qrAt']),
      scanAt: serializer.fromJson<DateTime>(json['scanAt']),
      nonce: serializer.fromJson<String>(json['nonce']),
      opLat: serializer.fromJson<double?>(json['opLat']),
      opLng: serializer.fromJson<double?>(json['opLng']),
      engLat: serializer.fromJson<double?>(json['engLat']),
      engLng: serializer.fromJson<double?>(json['engLng']),
      distanceM: serializer.fromJson<int?>(json['distanceM']),
      rawQr: serializer.fromJson<String>(json['rawQr']),
      prevHash: serializer.fromJson<String>(json['prevHash']),
      hash: serializer.fromJson<String>(json['hash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dayKey': serializer.toJson<String>(dayKey),
      'ticketNo': serializer.toJson<String>(ticketNo),
      'opId': serializer.toJson<String>(opId),
      'plate': serializer.toJson<String>(plate),
      'qrAt': serializer.toJson<DateTime>(qrAt),
      'scanAt': serializer.toJson<DateTime>(scanAt),
      'nonce': serializer.toJson<String>(nonce),
      'opLat': serializer.toJson<double?>(opLat),
      'opLng': serializer.toJson<double?>(opLng),
      'engLat': serializer.toJson<double?>(engLat),
      'engLng': serializer.toJson<double?>(engLng),
      'distanceM': serializer.toJson<int?>(distanceM),
      'rawQr': serializer.toJson<String>(rawQr),
      'prevHash': serializer.toJson<String>(prevHash),
      'hash': serializer.toJson<String>(hash),
    };
  }

  Ticket copyWith({
    int? id,
    String? dayKey,
    String? ticketNo,
    String? opId,
    String? plate,
    DateTime? qrAt,
    DateTime? scanAt,
    String? nonce,
    Value<double?> opLat = const Value.absent(),
    Value<double?> opLng = const Value.absent(),
    Value<double?> engLat = const Value.absent(),
    Value<double?> engLng = const Value.absent(),
    Value<int?> distanceM = const Value.absent(),
    String? rawQr,
    String? prevHash,
    String? hash,
  }) => Ticket(
    id: id ?? this.id,
    dayKey: dayKey ?? this.dayKey,
    ticketNo: ticketNo ?? this.ticketNo,
    opId: opId ?? this.opId,
    plate: plate ?? this.plate,
    qrAt: qrAt ?? this.qrAt,
    scanAt: scanAt ?? this.scanAt,
    nonce: nonce ?? this.nonce,
    opLat: opLat.present ? opLat.value : this.opLat,
    opLng: opLng.present ? opLng.value : this.opLng,
    engLat: engLat.present ? engLat.value : this.engLat,
    engLng: engLng.present ? engLng.value : this.engLng,
    distanceM: distanceM.present ? distanceM.value : this.distanceM,
    rawQr: rawQr ?? this.rawQr,
    prevHash: prevHash ?? this.prevHash,
    hash: hash ?? this.hash,
  );
  Ticket copyWithCompanion(TicketsCompanion data) {
    return Ticket(
      id: data.id.present ? data.id.value : this.id,
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      ticketNo: data.ticketNo.present ? data.ticketNo.value : this.ticketNo,
      opId: data.opId.present ? data.opId.value : this.opId,
      plate: data.plate.present ? data.plate.value : this.plate,
      qrAt: data.qrAt.present ? data.qrAt.value : this.qrAt,
      scanAt: data.scanAt.present ? data.scanAt.value : this.scanAt,
      nonce: data.nonce.present ? data.nonce.value : this.nonce,
      opLat: data.opLat.present ? data.opLat.value : this.opLat,
      opLng: data.opLng.present ? data.opLng.value : this.opLng,
      engLat: data.engLat.present ? data.engLat.value : this.engLat,
      engLng: data.engLng.present ? data.engLng.value : this.engLng,
      distanceM: data.distanceM.present ? data.distanceM.value : this.distanceM,
      rawQr: data.rawQr.present ? data.rawQr.value : this.rawQr,
      prevHash: data.prevHash.present ? data.prevHash.value : this.prevHash,
      hash: data.hash.present ? data.hash.value : this.hash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ticket(')
          ..write('id: $id, ')
          ..write('dayKey: $dayKey, ')
          ..write('ticketNo: $ticketNo, ')
          ..write('opId: $opId, ')
          ..write('plate: $plate, ')
          ..write('qrAt: $qrAt, ')
          ..write('scanAt: $scanAt, ')
          ..write('nonce: $nonce, ')
          ..write('opLat: $opLat, ')
          ..write('opLng: $opLng, ')
          ..write('engLat: $engLat, ')
          ..write('engLng: $engLng, ')
          ..write('distanceM: $distanceM, ')
          ..write('rawQr: $rawQr, ')
          ..write('prevHash: $prevHash, ')
          ..write('hash: $hash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dayKey,
    ticketNo,
    opId,
    plate,
    qrAt,
    scanAt,
    nonce,
    opLat,
    opLng,
    engLat,
    engLng,
    distanceM,
    rawQr,
    prevHash,
    hash,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ticket &&
          other.id == this.id &&
          other.dayKey == this.dayKey &&
          other.ticketNo == this.ticketNo &&
          other.opId == this.opId &&
          other.plate == this.plate &&
          other.qrAt == this.qrAt &&
          other.scanAt == this.scanAt &&
          other.nonce == this.nonce &&
          other.opLat == this.opLat &&
          other.opLng == this.opLng &&
          other.engLat == this.engLat &&
          other.engLng == this.engLng &&
          other.distanceM == this.distanceM &&
          other.rawQr == this.rawQr &&
          other.prevHash == this.prevHash &&
          other.hash == this.hash);
}

class TicketsCompanion extends UpdateCompanion<Ticket> {
  final Value<int> id;
  final Value<String> dayKey;
  final Value<String> ticketNo;
  final Value<String> opId;
  final Value<String> plate;
  final Value<DateTime> qrAt;
  final Value<DateTime> scanAt;
  final Value<String> nonce;
  final Value<double?> opLat;
  final Value<double?> opLng;
  final Value<double?> engLat;
  final Value<double?> engLng;
  final Value<int?> distanceM;
  final Value<String> rawQr;
  final Value<String> prevHash;
  final Value<String> hash;
  const TicketsCompanion({
    this.id = const Value.absent(),
    this.dayKey = const Value.absent(),
    this.ticketNo = const Value.absent(),
    this.opId = const Value.absent(),
    this.plate = const Value.absent(),
    this.qrAt = const Value.absent(),
    this.scanAt = const Value.absent(),
    this.nonce = const Value.absent(),
    this.opLat = const Value.absent(),
    this.opLng = const Value.absent(),
    this.engLat = const Value.absent(),
    this.engLng = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.rawQr = const Value.absent(),
    this.prevHash = const Value.absent(),
    this.hash = const Value.absent(),
  });
  TicketsCompanion.insert({
    this.id = const Value.absent(),
    required String dayKey,
    required String ticketNo,
    required String opId,
    required String plate,
    required DateTime qrAt,
    required DateTime scanAt,
    required String nonce,
    this.opLat = const Value.absent(),
    this.opLng = const Value.absent(),
    this.engLat = const Value.absent(),
    this.engLng = const Value.absent(),
    this.distanceM = const Value.absent(),
    required String rawQr,
    required String prevHash,
    required String hash,
  }) : dayKey = Value(dayKey),
       ticketNo = Value(ticketNo),
       opId = Value(opId),
       plate = Value(plate),
       qrAt = Value(qrAt),
       scanAt = Value(scanAt),
       nonce = Value(nonce),
       rawQr = Value(rawQr),
       prevHash = Value(prevHash),
       hash = Value(hash);
  static Insertable<Ticket> custom({
    Expression<int>? id,
    Expression<String>? dayKey,
    Expression<String>? ticketNo,
    Expression<String>? opId,
    Expression<String>? plate,
    Expression<DateTime>? qrAt,
    Expression<DateTime>? scanAt,
    Expression<String>? nonce,
    Expression<double>? opLat,
    Expression<double>? opLng,
    Expression<double>? engLat,
    Expression<double>? engLng,
    Expression<int>? distanceM,
    Expression<String>? rawQr,
    Expression<String>? prevHash,
    Expression<String>? hash,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dayKey != null) 'day_key': dayKey,
      if (ticketNo != null) 'ticket_no': ticketNo,
      if (opId != null) 'op_id': opId,
      if (plate != null) 'plate': plate,
      if (qrAt != null) 'qr_at': qrAt,
      if (scanAt != null) 'scan_at': scanAt,
      if (nonce != null) 'nonce': nonce,
      if (opLat != null) 'op_lat': opLat,
      if (opLng != null) 'op_lng': opLng,
      if (engLat != null) 'eng_lat': engLat,
      if (engLng != null) 'eng_lng': engLng,
      if (distanceM != null) 'distance_m': distanceM,
      if (rawQr != null) 'raw_qr': rawQr,
      if (prevHash != null) 'prev_hash': prevHash,
      if (hash != null) 'hash': hash,
    });
  }

  TicketsCompanion copyWith({
    Value<int>? id,
    Value<String>? dayKey,
    Value<String>? ticketNo,
    Value<String>? opId,
    Value<String>? plate,
    Value<DateTime>? qrAt,
    Value<DateTime>? scanAt,
    Value<String>? nonce,
    Value<double?>? opLat,
    Value<double?>? opLng,
    Value<double?>? engLat,
    Value<double?>? engLng,
    Value<int?>? distanceM,
    Value<String>? rawQr,
    Value<String>? prevHash,
    Value<String>? hash,
  }) {
    return TicketsCompanion(
      id: id ?? this.id,
      dayKey: dayKey ?? this.dayKey,
      ticketNo: ticketNo ?? this.ticketNo,
      opId: opId ?? this.opId,
      plate: plate ?? this.plate,
      qrAt: qrAt ?? this.qrAt,
      scanAt: scanAt ?? this.scanAt,
      nonce: nonce ?? this.nonce,
      opLat: opLat ?? this.opLat,
      opLng: opLng ?? this.opLng,
      engLat: engLat ?? this.engLat,
      engLng: engLng ?? this.engLng,
      distanceM: distanceM ?? this.distanceM,
      rawQr: rawQr ?? this.rawQr,
      prevHash: prevHash ?? this.prevHash,
      hash: hash ?? this.hash,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dayKey.present) {
      map['day_key'] = Variable<String>(dayKey.value);
    }
    if (ticketNo.present) {
      map['ticket_no'] = Variable<String>(ticketNo.value);
    }
    if (opId.present) {
      map['op_id'] = Variable<String>(opId.value);
    }
    if (plate.present) {
      map['plate'] = Variable<String>(plate.value);
    }
    if (qrAt.present) {
      map['qr_at'] = Variable<DateTime>(qrAt.value);
    }
    if (scanAt.present) {
      map['scan_at'] = Variable<DateTime>(scanAt.value);
    }
    if (nonce.present) {
      map['nonce'] = Variable<String>(nonce.value);
    }
    if (opLat.present) {
      map['op_lat'] = Variable<double>(opLat.value);
    }
    if (opLng.present) {
      map['op_lng'] = Variable<double>(opLng.value);
    }
    if (engLat.present) {
      map['eng_lat'] = Variable<double>(engLat.value);
    }
    if (engLng.present) {
      map['eng_lng'] = Variable<double>(engLng.value);
    }
    if (distanceM.present) {
      map['distance_m'] = Variable<int>(distanceM.value);
    }
    if (rawQr.present) {
      map['raw_qr'] = Variable<String>(rawQr.value);
    }
    if (prevHash.present) {
      map['prev_hash'] = Variable<String>(prevHash.value);
    }
    if (hash.present) {
      map['hash'] = Variable<String>(hash.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TicketsCompanion(')
          ..write('id: $id, ')
          ..write('dayKey: $dayKey, ')
          ..write('ticketNo: $ticketNo, ')
          ..write('opId: $opId, ')
          ..write('plate: $plate, ')
          ..write('qrAt: $qrAt, ')
          ..write('scanAt: $scanAt, ')
          ..write('nonce: $nonce, ')
          ..write('opLat: $opLat, ')
          ..write('opLng: $opLng, ')
          ..write('engLat: $engLat, ')
          ..write('engLng: $engLng, ')
          ..write('distanceM: $distanceM, ')
          ..write('rawQr: $rawQr, ')
          ..write('prevHash: $prevHash, ')
          ..write('hash: $hash')
          ..write(')'))
        .toString();
  }
}

class $FailedScansTable extends FailedScans
    with TableInfo<$FailedScansTable, FailedScan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FailedScansTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opIdMeta = const VerificationMeta('opId');
  @override
  late final GeneratedColumn<String> opId = GeneratedColumn<String>(
    'op_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plateMeta = const VerificationMeta('plate');
  @override
  late final GeneratedColumn<String> plate = GeneratedColumn<String>(
    'plate',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, at, reason, opId, plate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'failed_scans';
  @override
  VerificationContext validateIntegrity(
    Insertable<FailedScan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('op_id')) {
      context.handle(
        _opIdMeta,
        opId.isAcceptableOrUnknown(data['op_id']!, _opIdMeta),
      );
    }
    if (data.containsKey('plate')) {
      context.handle(
        _plateMeta,
        plate.isAcceptableOrUnknown(data['plate']!, _plateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FailedScan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FailedScan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      opId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_id'],
      ),
      plate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plate'],
      ),
    );
  }

  @override
  $FailedScansTable createAlias(String alias) {
    return $FailedScansTable(attachedDatabase, alias);
  }
}

class FailedScan extends DataClass implements Insertable<FailedScan> {
  final int id;
  final DateTime at;
  final String reason;
  final String? opId;
  final String? plate;
  const FailedScan({
    required this.id,
    required this.at,
    required this.reason,
    this.opId,
    this.plate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['at'] = Variable<DateTime>(at);
    map['reason'] = Variable<String>(reason);
    if (!nullToAbsent || opId != null) {
      map['op_id'] = Variable<String>(opId);
    }
    if (!nullToAbsent || plate != null) {
      map['plate'] = Variable<String>(plate);
    }
    return map;
  }

  FailedScansCompanion toCompanion(bool nullToAbsent) {
    return FailedScansCompanion(
      id: Value(id),
      at: Value(at),
      reason: Value(reason),
      opId: opId == null && nullToAbsent ? const Value.absent() : Value(opId),
      plate: plate == null && nullToAbsent
          ? const Value.absent()
          : Value(plate),
    );
  }

  factory FailedScan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FailedScan(
      id: serializer.fromJson<int>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      reason: serializer.fromJson<String>(json['reason']),
      opId: serializer.fromJson<String?>(json['opId']),
      plate: serializer.fromJson<String?>(json['plate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'at': serializer.toJson<DateTime>(at),
      'reason': serializer.toJson<String>(reason),
      'opId': serializer.toJson<String?>(opId),
      'plate': serializer.toJson<String?>(plate),
    };
  }

  FailedScan copyWith({
    int? id,
    DateTime? at,
    String? reason,
    Value<String?> opId = const Value.absent(),
    Value<String?> plate = const Value.absent(),
  }) => FailedScan(
    id: id ?? this.id,
    at: at ?? this.at,
    reason: reason ?? this.reason,
    opId: opId.present ? opId.value : this.opId,
    plate: plate.present ? plate.value : this.plate,
  );
  FailedScan copyWithCompanion(FailedScansCompanion data) {
    return FailedScan(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      reason: data.reason.present ? data.reason.value : this.reason,
      opId: data.opId.present ? data.opId.value : this.opId,
      plate: data.plate.present ? data.plate.value : this.plate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FailedScan(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('reason: $reason, ')
          ..write('opId: $opId, ')
          ..write('plate: $plate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, at, reason, opId, plate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FailedScan &&
          other.id == this.id &&
          other.at == this.at &&
          other.reason == this.reason &&
          other.opId == this.opId &&
          other.plate == this.plate);
}

class FailedScansCompanion extends UpdateCompanion<FailedScan> {
  final Value<int> id;
  final Value<DateTime> at;
  final Value<String> reason;
  final Value<String?> opId;
  final Value<String?> plate;
  const FailedScansCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.reason = const Value.absent(),
    this.opId = const Value.absent(),
    this.plate = const Value.absent(),
  });
  FailedScansCompanion.insert({
    this.id = const Value.absent(),
    required DateTime at,
    required String reason,
    this.opId = const Value.absent(),
    this.plate = const Value.absent(),
  }) : at = Value(at),
       reason = Value(reason);
  static Insertable<FailedScan> custom({
    Expression<int>? id,
    Expression<DateTime>? at,
    Expression<String>? reason,
    Expression<String>? opId,
    Expression<String>? plate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (reason != null) 'reason': reason,
      if (opId != null) 'op_id': opId,
      if (plate != null) 'plate': plate,
    });
  }

  FailedScansCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? at,
    Value<String>? reason,
    Value<String?>? opId,
    Value<String?>? plate,
  }) {
    return FailedScansCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      reason: reason ?? this.reason,
      opId: opId ?? this.opId,
      plate: plate ?? this.plate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (opId.present) {
      map['op_id'] = Variable<String>(opId.value);
    }
    if (plate.present) {
      map['plate'] = Variable<String>(plate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FailedScansCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('reason: $reason, ')
          ..write('opId: $opId, ')
          ..write('plate: $plate')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String value;
  const Setting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? key, String? value}) =>
      Setting(key: key ?? this.key, value: value ?? this.value);
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.key == this.key && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AdminLogTable extends AdminLog
    with TableInfo<$AdminLogTable, AdminLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdminLogTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _settingMeta = const VerificationMeta(
    'setting',
  );
  @override
  late final GeneratedColumn<String> setting = GeneratedColumn<String>(
    'setting',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _oldValueMeta = const VerificationMeta(
    'oldValue',
  );
  @override
  late final GeneratedColumn<String> oldValue = GeneratedColumn<String>(
    'old_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newValueMeta = const VerificationMeta(
    'newValue',
  );
  @override
  late final GeneratedColumn<String> newValue = GeneratedColumn<String>(
    'new_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, at, setting, oldValue, newValue];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'admin_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<AdminLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('setting')) {
      context.handle(
        _settingMeta,
        setting.isAcceptableOrUnknown(data['setting']!, _settingMeta),
      );
    } else if (isInserting) {
      context.missing(_settingMeta);
    }
    if (data.containsKey('old_value')) {
      context.handle(
        _oldValueMeta,
        oldValue.isAcceptableOrUnknown(data['old_value']!, _oldValueMeta),
      );
    }
    if (data.containsKey('new_value')) {
      context.handle(
        _newValueMeta,
        newValue.isAcceptableOrUnknown(data['new_value']!, _newValueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AdminLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AdminLogData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      setting: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting'],
      )!,
      oldValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}old_value'],
      ),
      newValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_value'],
      ),
    );
  }

  @override
  $AdminLogTable createAlias(String alias) {
    return $AdminLogTable(attachedDatabase, alias);
  }
}

class AdminLogData extends DataClass implements Insertable<AdminLogData> {
  final int id;
  final DateTime at;
  final String setting;
  final String? oldValue;
  final String? newValue;
  const AdminLogData({
    required this.id,
    required this.at,
    required this.setting,
    this.oldValue,
    this.newValue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['at'] = Variable<DateTime>(at);
    map['setting'] = Variable<String>(setting);
    if (!nullToAbsent || oldValue != null) {
      map['old_value'] = Variable<String>(oldValue);
    }
    if (!nullToAbsent || newValue != null) {
      map['new_value'] = Variable<String>(newValue);
    }
    return map;
  }

  AdminLogCompanion toCompanion(bool nullToAbsent) {
    return AdminLogCompanion(
      id: Value(id),
      at: Value(at),
      setting: Value(setting),
      oldValue: oldValue == null && nullToAbsent
          ? const Value.absent()
          : Value(oldValue),
      newValue: newValue == null && nullToAbsent
          ? const Value.absent()
          : Value(newValue),
    );
  }

  factory AdminLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AdminLogData(
      id: serializer.fromJson<int>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      setting: serializer.fromJson<String>(json['setting']),
      oldValue: serializer.fromJson<String?>(json['oldValue']),
      newValue: serializer.fromJson<String?>(json['newValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'at': serializer.toJson<DateTime>(at),
      'setting': serializer.toJson<String>(setting),
      'oldValue': serializer.toJson<String?>(oldValue),
      'newValue': serializer.toJson<String?>(newValue),
    };
  }

  AdminLogData copyWith({
    int? id,
    DateTime? at,
    String? setting,
    Value<String?> oldValue = const Value.absent(),
    Value<String?> newValue = const Value.absent(),
  }) => AdminLogData(
    id: id ?? this.id,
    at: at ?? this.at,
    setting: setting ?? this.setting,
    oldValue: oldValue.present ? oldValue.value : this.oldValue,
    newValue: newValue.present ? newValue.value : this.newValue,
  );
  AdminLogData copyWithCompanion(AdminLogCompanion data) {
    return AdminLogData(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      setting: data.setting.present ? data.setting.value : this.setting,
      oldValue: data.oldValue.present ? data.oldValue.value : this.oldValue,
      newValue: data.newValue.present ? data.newValue.value : this.newValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AdminLogData(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('setting: $setting, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, at, setting, oldValue, newValue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AdminLogData &&
          other.id == this.id &&
          other.at == this.at &&
          other.setting == this.setting &&
          other.oldValue == this.oldValue &&
          other.newValue == this.newValue);
}

class AdminLogCompanion extends UpdateCompanion<AdminLogData> {
  final Value<int> id;
  final Value<DateTime> at;
  final Value<String> setting;
  final Value<String?> oldValue;
  final Value<String?> newValue;
  const AdminLogCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.setting = const Value.absent(),
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
  });
  AdminLogCompanion.insert({
    this.id = const Value.absent(),
    required DateTime at,
    required String setting,
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
  }) : at = Value(at),
       setting = Value(setting);
  static Insertable<AdminLogData> custom({
    Expression<int>? id,
    Expression<DateTime>? at,
    Expression<String>? setting,
    Expression<String>? oldValue,
    Expression<String>? newValue,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (setting != null) 'setting': setting,
      if (oldValue != null) 'old_value': oldValue,
      if (newValue != null) 'new_value': newValue,
    });
  }

  AdminLogCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? at,
    Value<String>? setting,
    Value<String?>? oldValue,
    Value<String?>? newValue,
  }) {
    return AdminLogCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      setting: setting ?? this.setting,
      oldValue: oldValue ?? this.oldValue,
      newValue: newValue ?? this.newValue,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (setting.present) {
      map['setting'] = Variable<String>(setting.value);
    }
    if (oldValue.present) {
      map['old_value'] = Variable<String>(oldValue.value);
    }
    if (newValue.present) {
      map['new_value'] = Variable<String>(newValue.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdminLogCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('setting: $setting, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue')
          ..write(')'))
        .toString();
  }
}

class $FeatureSwitchesTable extends FeatureSwitches
    with TableInfo<$FeatureSwitchesTable, FeatureSwitche> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeatureSwitchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _featureMeta = const VerificationMeta(
    'feature',
  );
  @override
  late final GeneratedColumn<String> feature = GeneratedColumn<String>(
    'feature',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('off'),
  );
  @override
  List<GeneratedColumn> get $columns => [feature, state];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feature_switches';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeatureSwitche> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('feature')) {
      context.handle(
        _featureMeta,
        feature.isAcceptableOrUnknown(data['feature']!, _featureMeta),
      );
    } else if (isInserting) {
      context.missing(_featureMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {feature};
  @override
  FeatureSwitche map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeatureSwitche(
      feature: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feature'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
    );
  }

  @override
  $FeatureSwitchesTable createAlias(String alias) {
    return $FeatureSwitchesTable(attachedDatabase, alias);
  }
}

class FeatureSwitche extends DataClass implements Insertable<FeatureSwitche> {
  final String feature;
  final String state;
  const FeatureSwitche({required this.feature, required this.state});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['feature'] = Variable<String>(feature);
    map['state'] = Variable<String>(state);
    return map;
  }

  FeatureSwitchesCompanion toCompanion(bool nullToAbsent) {
    return FeatureSwitchesCompanion(
      feature: Value(feature),
      state: Value(state),
    );
  }

  factory FeatureSwitche.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeatureSwitche(
      feature: serializer.fromJson<String>(json['feature']),
      state: serializer.fromJson<String>(json['state']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'feature': serializer.toJson<String>(feature),
      'state': serializer.toJson<String>(state),
    };
  }

  FeatureSwitche copyWith({String? feature, String? state}) => FeatureSwitche(
    feature: feature ?? this.feature,
    state: state ?? this.state,
  );
  FeatureSwitche copyWithCompanion(FeatureSwitchesCompanion data) {
    return FeatureSwitche(
      feature: data.feature.present ? data.feature.value : this.feature,
      state: data.state.present ? data.state.value : this.state,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeatureSwitche(')
          ..write('feature: $feature, ')
          ..write('state: $state')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(feature, state);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeatureSwitche &&
          other.feature == this.feature &&
          other.state == this.state);
}

class FeatureSwitchesCompanion extends UpdateCompanion<FeatureSwitche> {
  final Value<String> feature;
  final Value<String> state;
  final Value<int> rowid;
  const FeatureSwitchesCompanion({
    this.feature = const Value.absent(),
    this.state = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FeatureSwitchesCompanion.insert({
    required String feature,
    this.state = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : feature = Value(feature);
  static Insertable<FeatureSwitche> custom({
    Expression<String>? feature,
    Expression<String>? state,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (feature != null) 'feature': feature,
      if (state != null) 'state': state,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FeatureSwitchesCompanion copyWith({
    Value<String>? feature,
    Value<String>? state,
    Value<int>? rowid,
  }) {
    return FeatureSwitchesCompanion(
      feature: feature ?? this.feature,
      state: state ?? this.state,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (feature.present) {
      map['feature'] = Variable<String>(feature.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeatureSwitchesCompanion(')
          ..write('feature: $feature, ')
          ..write('state: $state, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoadsTable extends Loads with TableInfo<$LoadsTable, Load> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ticketIdMeta = const VerificationMeta(
    'ticketId',
  );
  @override
  late final GeneratedColumn<int> ticketId = GeneratedColumn<int>(
    'ticket_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tickets (id)',
    ),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fillMeta = const VerificationMeta('fill');
  @override
  late final GeneratedColumn<double> fill = GeneratedColumn<double>(
    'fill',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _m3Meta = const VerificationMeta('m3');
  @override
  late final GeneratedColumn<double> m3 = GeneratedColumn<double>(
    'm3',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tonnesMeta = const VerificationMeta('tonnes');
  @override
  late final GeneratedColumn<double> tonnes = GeneratedColumn<double>(
    'tonnes',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costPkrMeta = const VerificationMeta(
    'costPkr',
  );
  @override
  late final GeneratedColumn<double> costPkr = GeneratedColumn<double>(
    'cost_pkr',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ticketId,
    source,
    fill,
    m3,
    tonnes,
    costPkr,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loads';
  @override
  VerificationContext validateIntegrity(
    Insertable<Load> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ticket_id')) {
      context.handle(
        _ticketIdMeta,
        ticketId.isAcceptableOrUnknown(data['ticket_id']!, _ticketIdMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('fill')) {
      context.handle(
        _fillMeta,
        fill.isAcceptableOrUnknown(data['fill']!, _fillMeta),
      );
    }
    if (data.containsKey('m3')) {
      context.handle(_m3Meta, m3.isAcceptableOrUnknown(data['m3']!, _m3Meta));
    }
    if (data.containsKey('tonnes')) {
      context.handle(
        _tonnesMeta,
        tonnes.isAcceptableOrUnknown(data['tonnes']!, _tonnesMeta),
      );
    }
    if (data.containsKey('cost_pkr')) {
      context.handle(
        _costPkrMeta,
        costPkr.isAcceptableOrUnknown(data['cost_pkr']!, _costPkrMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ticketId};
  @override
  Load map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Load(
      ticketId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ticket_id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      fill: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fill'],
      ),
      m3: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}m3'],
      ),
      tonnes: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tonnes'],
      ),
      costPkr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost_pkr'],
      ),
    );
  }

  @override
  $LoadsTable createAlias(String alias) {
    return $LoadsTable(attachedDatabase, alias);
  }
}

class Load extends DataClass implements Insertable<Load> {
  final int ticketId;
  final String source;
  final double? fill;
  final double? m3;
  final double? tonnes;
  final double? costPkr;
  const Load({
    required this.ticketId,
    required this.source,
    this.fill,
    this.m3,
    this.tonnes,
    this.costPkr,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ticket_id'] = Variable<int>(ticketId);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || fill != null) {
      map['fill'] = Variable<double>(fill);
    }
    if (!nullToAbsent || m3 != null) {
      map['m3'] = Variable<double>(m3);
    }
    if (!nullToAbsent || tonnes != null) {
      map['tonnes'] = Variable<double>(tonnes);
    }
    if (!nullToAbsent || costPkr != null) {
      map['cost_pkr'] = Variable<double>(costPkr);
    }
    return map;
  }

  LoadsCompanion toCompanion(bool nullToAbsent) {
    return LoadsCompanion(
      ticketId: Value(ticketId),
      source: Value(source),
      fill: fill == null && nullToAbsent ? const Value.absent() : Value(fill),
      m3: m3 == null && nullToAbsent ? const Value.absent() : Value(m3),
      tonnes: tonnes == null && nullToAbsent
          ? const Value.absent()
          : Value(tonnes),
      costPkr: costPkr == null && nullToAbsent
          ? const Value.absent()
          : Value(costPkr),
    );
  }

  factory Load.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Load(
      ticketId: serializer.fromJson<int>(json['ticketId']),
      source: serializer.fromJson<String>(json['source']),
      fill: serializer.fromJson<double?>(json['fill']),
      m3: serializer.fromJson<double?>(json['m3']),
      tonnes: serializer.fromJson<double?>(json['tonnes']),
      costPkr: serializer.fromJson<double?>(json['costPkr']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ticketId': serializer.toJson<int>(ticketId),
      'source': serializer.toJson<String>(source),
      'fill': serializer.toJson<double?>(fill),
      'm3': serializer.toJson<double?>(m3),
      'tonnes': serializer.toJson<double?>(tonnes),
      'costPkr': serializer.toJson<double?>(costPkr),
    };
  }

  Load copyWith({
    int? ticketId,
    String? source,
    Value<double?> fill = const Value.absent(),
    Value<double?> m3 = const Value.absent(),
    Value<double?> tonnes = const Value.absent(),
    Value<double?> costPkr = const Value.absent(),
  }) => Load(
    ticketId: ticketId ?? this.ticketId,
    source: source ?? this.source,
    fill: fill.present ? fill.value : this.fill,
    m3: m3.present ? m3.value : this.m3,
    tonnes: tonnes.present ? tonnes.value : this.tonnes,
    costPkr: costPkr.present ? costPkr.value : this.costPkr,
  );
  Load copyWithCompanion(LoadsCompanion data) {
    return Load(
      ticketId: data.ticketId.present ? data.ticketId.value : this.ticketId,
      source: data.source.present ? data.source.value : this.source,
      fill: data.fill.present ? data.fill.value : this.fill,
      m3: data.m3.present ? data.m3.value : this.m3,
      tonnes: data.tonnes.present ? data.tonnes.value : this.tonnes,
      costPkr: data.costPkr.present ? data.costPkr.value : this.costPkr,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Load(')
          ..write('ticketId: $ticketId, ')
          ..write('source: $source, ')
          ..write('fill: $fill, ')
          ..write('m3: $m3, ')
          ..write('tonnes: $tonnes, ')
          ..write('costPkr: $costPkr')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ticketId, source, fill, m3, tonnes, costPkr);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Load &&
          other.ticketId == this.ticketId &&
          other.source == this.source &&
          other.fill == this.fill &&
          other.m3 == this.m3 &&
          other.tonnes == this.tonnes &&
          other.costPkr == this.costPkr);
}

class LoadsCompanion extends UpdateCompanion<Load> {
  final Value<int> ticketId;
  final Value<String> source;
  final Value<double?> fill;
  final Value<double?> m3;
  final Value<double?> tonnes;
  final Value<double?> costPkr;
  const LoadsCompanion({
    this.ticketId = const Value.absent(),
    this.source = const Value.absent(),
    this.fill = const Value.absent(),
    this.m3 = const Value.absent(),
    this.tonnes = const Value.absent(),
    this.costPkr = const Value.absent(),
  });
  LoadsCompanion.insert({
    this.ticketId = const Value.absent(),
    required String source,
    this.fill = const Value.absent(),
    this.m3 = const Value.absent(),
    this.tonnes = const Value.absent(),
    this.costPkr = const Value.absent(),
  }) : source = Value(source);
  static Insertable<Load> custom({
    Expression<int>? ticketId,
    Expression<String>? source,
    Expression<double>? fill,
    Expression<double>? m3,
    Expression<double>? tonnes,
    Expression<double>? costPkr,
  }) {
    return RawValuesInsertable({
      if (ticketId != null) 'ticket_id': ticketId,
      if (source != null) 'source': source,
      if (fill != null) 'fill': fill,
      if (m3 != null) 'm3': m3,
      if (tonnes != null) 'tonnes': tonnes,
      if (costPkr != null) 'cost_pkr': costPkr,
    });
  }

  LoadsCompanion copyWith({
    Value<int>? ticketId,
    Value<String>? source,
    Value<double?>? fill,
    Value<double?>? m3,
    Value<double?>? tonnes,
    Value<double?>? costPkr,
  }) {
    return LoadsCompanion(
      ticketId: ticketId ?? this.ticketId,
      source: source ?? this.source,
      fill: fill ?? this.fill,
      m3: m3 ?? this.m3,
      tonnes: tonnes ?? this.tonnes,
      costPkr: costPkr ?? this.costPkr,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ticketId.present) {
      map['ticket_id'] = Variable<int>(ticketId.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (fill.present) {
      map['fill'] = Variable<double>(fill.value);
    }
    if (m3.present) {
      map['m3'] = Variable<double>(m3.value);
    }
    if (tonnes.present) {
      map['tonnes'] = Variable<double>(tonnes.value);
    }
    if (costPkr.present) {
      map['cost_pkr'] = Variable<double>(costPkr.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoadsCompanion(')
          ..write('ticketId: $ticketId, ')
          ..write('source: $source, ')
          ..write('fill: $fill, ')
          ..write('m3: $m3, ')
          ..write('tonnes: $tonnes, ')
          ..write('costPkr: $costPkr')
          ..write(')'))
        .toString();
  }
}

class $SensorDevicesTable extends SensorDevices
    with TableInfo<$SensorDevicesTable, SensorDevice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SensorDevicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plateMeta = const VerificationMeta('plate');
  @override
  late final GeneratedColumn<String> plate = GeneratedColumn<String>(
    'plate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pairingKeyMeta = const VerificationMeta(
    'pairingKey',
  );
  @override
  late final GeneratedColumn<Uint8List> pairingKey = GeneratedColumn<Uint8List>(
    'pairing_key',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastReadingMeta = const VerificationMeta(
    'lastReading',
  );
  @override
  late final GeneratedColumn<String> lastReading = GeneratedColumn<String>(
    'last_reading',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryMeta = const VerificationMeta(
    'battery',
  );
  @override
  late final GeneratedColumn<int> battery = GeneratedColumn<int>(
    'battery',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    name,
    plate,
    pairingKey,
    lastReading,
    battery,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sensor_devices';
  @override
  VerificationContext validateIntegrity(
    Insertable<SensorDevice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('plate')) {
      context.handle(
        _plateMeta,
        plate.isAcceptableOrUnknown(data['plate']!, _plateMeta),
      );
    } else if (isInserting) {
      context.missing(_plateMeta);
    }
    if (data.containsKey('pairing_key')) {
      context.handle(
        _pairingKeyMeta,
        pairingKey.isAcceptableOrUnknown(data['pairing_key']!, _pairingKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_pairingKeyMeta);
    }
    if (data.containsKey('last_reading')) {
      context.handle(
        _lastReadingMeta,
        lastReading.isAcceptableOrUnknown(
          data['last_reading']!,
          _lastReadingMeta,
        ),
      );
    }
    if (data.containsKey('battery')) {
      context.handle(
        _batteryMeta,
        battery.isAcceptableOrUnknown(data['battery']!, _batteryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  SensorDevice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SensorDevice(
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      plate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plate'],
      )!,
      pairingKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}pairing_key'],
      )!,
      lastReading: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_reading'],
      ),
      battery: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery'],
      ),
    );
  }

  @override
  $SensorDevicesTable createAlias(String alias) {
    return $SensorDevicesTable(attachedDatabase, alias);
  }
}

class SensorDevice extends DataClass implements Insertable<SensorDevice> {
  final String name;
  final String plate;
  final Uint8List pairingKey;
  final String? lastReading;
  final int? battery;
  const SensorDevice({
    required this.name,
    required this.plate,
    required this.pairingKey,
    this.lastReading,
    this.battery,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    map['plate'] = Variable<String>(plate);
    map['pairing_key'] = Variable<Uint8List>(pairingKey);
    if (!nullToAbsent || lastReading != null) {
      map['last_reading'] = Variable<String>(lastReading);
    }
    if (!nullToAbsent || battery != null) {
      map['battery'] = Variable<int>(battery);
    }
    return map;
  }

  SensorDevicesCompanion toCompanion(bool nullToAbsent) {
    return SensorDevicesCompanion(
      name: Value(name),
      plate: Value(plate),
      pairingKey: Value(pairingKey),
      lastReading: lastReading == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReading),
      battery: battery == null && nullToAbsent
          ? const Value.absent()
          : Value(battery),
    );
  }

  factory SensorDevice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SensorDevice(
      name: serializer.fromJson<String>(json['name']),
      plate: serializer.fromJson<String>(json['plate']),
      pairingKey: serializer.fromJson<Uint8List>(json['pairingKey']),
      lastReading: serializer.fromJson<String?>(json['lastReading']),
      battery: serializer.fromJson<int?>(json['battery']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'plate': serializer.toJson<String>(plate),
      'pairingKey': serializer.toJson<Uint8List>(pairingKey),
      'lastReading': serializer.toJson<String?>(lastReading),
      'battery': serializer.toJson<int?>(battery),
    };
  }

  SensorDevice copyWith({
    String? name,
    String? plate,
    Uint8List? pairingKey,
    Value<String?> lastReading = const Value.absent(),
    Value<int?> battery = const Value.absent(),
  }) => SensorDevice(
    name: name ?? this.name,
    plate: plate ?? this.plate,
    pairingKey: pairingKey ?? this.pairingKey,
    lastReading: lastReading.present ? lastReading.value : this.lastReading,
    battery: battery.present ? battery.value : this.battery,
  );
  SensorDevice copyWithCompanion(SensorDevicesCompanion data) {
    return SensorDevice(
      name: data.name.present ? data.name.value : this.name,
      plate: data.plate.present ? data.plate.value : this.plate,
      pairingKey: data.pairingKey.present
          ? data.pairingKey.value
          : this.pairingKey,
      lastReading: data.lastReading.present
          ? data.lastReading.value
          : this.lastReading,
      battery: data.battery.present ? data.battery.value : this.battery,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SensorDevice(')
          ..write('name: $name, ')
          ..write('plate: $plate, ')
          ..write('pairingKey: $pairingKey, ')
          ..write('lastReading: $lastReading, ')
          ..write('battery: $battery')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    name,
    plate,
    $driftBlobEquality.hash(pairingKey),
    lastReading,
    battery,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SensorDevice &&
          other.name == this.name &&
          other.plate == this.plate &&
          $driftBlobEquality.equals(other.pairingKey, this.pairingKey) &&
          other.lastReading == this.lastReading &&
          other.battery == this.battery);
}

class SensorDevicesCompanion extends UpdateCompanion<SensorDevice> {
  final Value<String> name;
  final Value<String> plate;
  final Value<Uint8List> pairingKey;
  final Value<String?> lastReading;
  final Value<int?> battery;
  final Value<int> rowid;
  const SensorDevicesCompanion({
    this.name = const Value.absent(),
    this.plate = const Value.absent(),
    this.pairingKey = const Value.absent(),
    this.lastReading = const Value.absent(),
    this.battery = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SensorDevicesCompanion.insert({
    required String name,
    required String plate,
    required Uint8List pairingKey,
    this.lastReading = const Value.absent(),
    this.battery = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       plate = Value(plate),
       pairingKey = Value(pairingKey);
  static Insertable<SensorDevice> custom({
    Expression<String>? name,
    Expression<String>? plate,
    Expression<Uint8List>? pairingKey,
    Expression<String>? lastReading,
    Expression<int>? battery,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (plate != null) 'plate': plate,
      if (pairingKey != null) 'pairing_key': pairingKey,
      if (lastReading != null) 'last_reading': lastReading,
      if (battery != null) 'battery': battery,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SensorDevicesCompanion copyWith({
    Value<String>? name,
    Value<String>? plate,
    Value<Uint8List>? pairingKey,
    Value<String?>? lastReading,
    Value<int?>? battery,
    Value<int>? rowid,
  }) {
    return SensorDevicesCompanion(
      name: name ?? this.name,
      plate: plate ?? this.plate,
      pairingKey: pairingKey ?? this.pairingKey,
      lastReading: lastReading ?? this.lastReading,
      battery: battery ?? this.battery,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (plate.present) {
      map['plate'] = Variable<String>(plate.value);
    }
    if (pairingKey.present) {
      map['pairing_key'] = Variable<Uint8List>(pairingKey.value);
    }
    if (lastReading.present) {
      map['last_reading'] = Variable<String>(lastReading.value);
    }
    if (battery.present) {
      map['battery'] = Variable<int>(battery.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SensorDevicesCompanion(')
          ..write('name: $name, ')
          ..write('plate: $plate, ')
          ..write('pairingKey: $pairingKey, ')
          ..write('lastReading: $lastReading, ')
          ..write('battery: $battery, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TelemetryRowsTable extends TelemetryRows
    with TableInfo<$TelemetryRowsTable, TelemetryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TelemetryRowsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plateMeta = const VerificationMeta('plate');
  @override
  late final GeneratedColumn<String> plate = GeneratedColumn<String>(
    'plate',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _matchedTicketIdMeta = const VerificationMeta(
    'matchedTicketId',
  );
  @override
  late final GeneratedColumn<int> matchedTicketId = GeneratedColumn<int>(
    'matched_ticket_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tickets (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fileName,
    plate,
    at,
    weightKg,
    matchedTicketId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'telemetry_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<TelemetryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('plate')) {
      context.handle(
        _plateMeta,
        plate.isAcceptableOrUnknown(data['plate']!, _plateMeta),
      );
    } else if (isInserting) {
      context.missing(_plateMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('matched_ticket_id')) {
      context.handle(
        _matchedTicketIdMeta,
        matchedTicketId.isAcceptableOrUnknown(
          data['matched_ticket_id']!,
          _matchedTicketIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TelemetryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TelemetryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      plate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plate'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      matchedTicketId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}matched_ticket_id'],
      ),
    );
  }

  @override
  $TelemetryRowsTable createAlias(String alias) {
    return $TelemetryRowsTable(attachedDatabase, alias);
  }
}

class TelemetryRow extends DataClass implements Insertable<TelemetryRow> {
  final int id;
  final String fileName;
  final String plate;
  final DateTime at;
  final double? weightKg;
  final int? matchedTicketId;
  const TelemetryRow({
    required this.id,
    required this.fileName,
    required this.plate,
    required this.at,
    this.weightKg,
    this.matchedTicketId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_name'] = Variable<String>(fileName);
    map['plate'] = Variable<String>(plate);
    map['at'] = Variable<DateTime>(at);
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || matchedTicketId != null) {
      map['matched_ticket_id'] = Variable<int>(matchedTicketId);
    }
    return map;
  }

  TelemetryRowsCompanion toCompanion(bool nullToAbsent) {
    return TelemetryRowsCompanion(
      id: Value(id),
      fileName: Value(fileName),
      plate: Value(plate),
      at: Value(at),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      matchedTicketId: matchedTicketId == null && nullToAbsent
          ? const Value.absent()
          : Value(matchedTicketId),
    );
  }

  factory TelemetryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TelemetryRow(
      id: serializer.fromJson<int>(json['id']),
      fileName: serializer.fromJson<String>(json['fileName']),
      plate: serializer.fromJson<String>(json['plate']),
      at: serializer.fromJson<DateTime>(json['at']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      matchedTicketId: serializer.fromJson<int?>(json['matchedTicketId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fileName': serializer.toJson<String>(fileName),
      'plate': serializer.toJson<String>(plate),
      'at': serializer.toJson<DateTime>(at),
      'weightKg': serializer.toJson<double?>(weightKg),
      'matchedTicketId': serializer.toJson<int?>(matchedTicketId),
    };
  }

  TelemetryRow copyWith({
    int? id,
    String? fileName,
    String? plate,
    DateTime? at,
    Value<double?> weightKg = const Value.absent(),
    Value<int?> matchedTicketId = const Value.absent(),
  }) => TelemetryRow(
    id: id ?? this.id,
    fileName: fileName ?? this.fileName,
    plate: plate ?? this.plate,
    at: at ?? this.at,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    matchedTicketId: matchedTicketId.present
        ? matchedTicketId.value
        : this.matchedTicketId,
  );
  TelemetryRow copyWithCompanion(TelemetryRowsCompanion data) {
    return TelemetryRow(
      id: data.id.present ? data.id.value : this.id,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      plate: data.plate.present ? data.plate.value : this.plate,
      at: data.at.present ? data.at.value : this.at,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      matchedTicketId: data.matchedTicketId.present
          ? data.matchedTicketId.value
          : this.matchedTicketId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TelemetryRow(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('plate: $plate, ')
          ..write('at: $at, ')
          ..write('weightKg: $weightKg, ')
          ..write('matchedTicketId: $matchedTicketId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, fileName, plate, at, weightKg, matchedTicketId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TelemetryRow &&
          other.id == this.id &&
          other.fileName == this.fileName &&
          other.plate == this.plate &&
          other.at == this.at &&
          other.weightKg == this.weightKg &&
          other.matchedTicketId == this.matchedTicketId);
}

class TelemetryRowsCompanion extends UpdateCompanion<TelemetryRow> {
  final Value<int> id;
  final Value<String> fileName;
  final Value<String> plate;
  final Value<DateTime> at;
  final Value<double?> weightKg;
  final Value<int?> matchedTicketId;
  const TelemetryRowsCompanion({
    this.id = const Value.absent(),
    this.fileName = const Value.absent(),
    this.plate = const Value.absent(),
    this.at = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.matchedTicketId = const Value.absent(),
  });
  TelemetryRowsCompanion.insert({
    this.id = const Value.absent(),
    required String fileName,
    required String plate,
    required DateTime at,
    this.weightKg = const Value.absent(),
    this.matchedTicketId = const Value.absent(),
  }) : fileName = Value(fileName),
       plate = Value(plate),
       at = Value(at);
  static Insertable<TelemetryRow> custom({
    Expression<int>? id,
    Expression<String>? fileName,
    Expression<String>? plate,
    Expression<DateTime>? at,
    Expression<double>? weightKg,
    Expression<int>? matchedTicketId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fileName != null) 'file_name': fileName,
      if (plate != null) 'plate': plate,
      if (at != null) 'at': at,
      if (weightKg != null) 'weight_kg': weightKg,
      if (matchedTicketId != null) 'matched_ticket_id': matchedTicketId,
    });
  }

  TelemetryRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? fileName,
    Value<String>? plate,
    Value<DateTime>? at,
    Value<double?>? weightKg,
    Value<int?>? matchedTicketId,
  }) {
    return TelemetryRowsCompanion(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      plate: plate ?? this.plate,
      at: at ?? this.at,
      weightKg: weightKg ?? this.weightKg,
      matchedTicketId: matchedTicketId ?? this.matchedTicketId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (plate.present) {
      map['plate'] = Variable<String>(plate.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (matchedTicketId.present) {
      map['matched_ticket_id'] = Variable<int>(matchedTicketId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TelemetryRowsCompanion(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('plate: $plate, ')
          ..write('at: $at, ')
          ..write('weightKg: $weightKg, ')
          ..write('matchedTicketId: $matchedTicketId')
          ..write(')'))
        .toString();
  }
}

class $FlagsTable extends Flags with TableInfo<$FlagsTable, Flag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlagsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ticketIdMeta = const VerificationMeta(
    'ticketId',
  );
  @override
  late final GeneratedColumn<int> ticketId = GeneratedColumn<int>(
    'ticket_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tickets (id)',
    ),
  );
  static const VerificationMeta _opIdMeta = const VerificationMeta('opId');
  @override
  late final GeneratedColumn<String> opId = GeneratedColumn<String>(
    'op_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewedMeta = const VerificationMeta(
    'reviewed',
  );
  @override
  late final GeneratedColumn<bool> reviewed = GeneratedColumn<bool>(
    'reviewed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reviewed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    ticketId,
    opId,
    reason,
    score,
    reviewed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flags';
  @override
  VerificationContext validateIntegrity(
    Insertable<Flag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('ticket_id')) {
      context.handle(
        _ticketIdMeta,
        ticketId.isAcceptableOrUnknown(data['ticket_id']!, _ticketIdMeta),
      );
    }
    if (data.containsKey('op_id')) {
      context.handle(
        _opIdMeta,
        opId.isAcceptableOrUnknown(data['op_id']!, _opIdMeta),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('reviewed')) {
      context.handle(
        _reviewedMeta,
        reviewed.isAcceptableOrUnknown(data['reviewed']!, _reviewedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Flag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Flag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      ticketId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ticket_id'],
      ),
      opId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_id'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      )!,
      reviewed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reviewed'],
      )!,
    );
  }

  @override
  $FlagsTable createAlias(String alias) {
    return $FlagsTable(attachedDatabase, alias);
  }
}

class Flag extends DataClass implements Insertable<Flag> {
  final int id;
  final String type;
  final int? ticketId;
  final String? opId;
  final String reason;
  final int score;
  final bool reviewed;
  const Flag({
    required this.id,
    required this.type,
    this.ticketId,
    this.opId,
    required this.reason,
    required this.score,
    required this.reviewed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || ticketId != null) {
      map['ticket_id'] = Variable<int>(ticketId);
    }
    if (!nullToAbsent || opId != null) {
      map['op_id'] = Variable<String>(opId);
    }
    map['reason'] = Variable<String>(reason);
    map['score'] = Variable<int>(score);
    map['reviewed'] = Variable<bool>(reviewed);
    return map;
  }

  FlagsCompanion toCompanion(bool nullToAbsent) {
    return FlagsCompanion(
      id: Value(id),
      type: Value(type),
      ticketId: ticketId == null && nullToAbsent
          ? const Value.absent()
          : Value(ticketId),
      opId: opId == null && nullToAbsent ? const Value.absent() : Value(opId),
      reason: Value(reason),
      score: Value(score),
      reviewed: Value(reviewed),
    );
  }

  factory Flag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Flag(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      ticketId: serializer.fromJson<int?>(json['ticketId']),
      opId: serializer.fromJson<String?>(json['opId']),
      reason: serializer.fromJson<String>(json['reason']),
      score: serializer.fromJson<int>(json['score']),
      reviewed: serializer.fromJson<bool>(json['reviewed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'ticketId': serializer.toJson<int?>(ticketId),
      'opId': serializer.toJson<String?>(opId),
      'reason': serializer.toJson<String>(reason),
      'score': serializer.toJson<int>(score),
      'reviewed': serializer.toJson<bool>(reviewed),
    };
  }

  Flag copyWith({
    int? id,
    String? type,
    Value<int?> ticketId = const Value.absent(),
    Value<String?> opId = const Value.absent(),
    String? reason,
    int? score,
    bool? reviewed,
  }) => Flag(
    id: id ?? this.id,
    type: type ?? this.type,
    ticketId: ticketId.present ? ticketId.value : this.ticketId,
    opId: opId.present ? opId.value : this.opId,
    reason: reason ?? this.reason,
    score: score ?? this.score,
    reviewed: reviewed ?? this.reviewed,
  );
  Flag copyWithCompanion(FlagsCompanion data) {
    return Flag(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      ticketId: data.ticketId.present ? data.ticketId.value : this.ticketId,
      opId: data.opId.present ? data.opId.value : this.opId,
      reason: data.reason.present ? data.reason.value : this.reason,
      score: data.score.present ? data.score.value : this.score,
      reviewed: data.reviewed.present ? data.reviewed.value : this.reviewed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Flag(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('ticketId: $ticketId, ')
          ..write('opId: $opId, ')
          ..write('reason: $reason, ')
          ..write('score: $score, ')
          ..write('reviewed: $reviewed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, type, ticketId, opId, reason, score, reviewed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Flag &&
          other.id == this.id &&
          other.type == this.type &&
          other.ticketId == this.ticketId &&
          other.opId == this.opId &&
          other.reason == this.reason &&
          other.score == this.score &&
          other.reviewed == this.reviewed);
}

class FlagsCompanion extends UpdateCompanion<Flag> {
  final Value<int> id;
  final Value<String> type;
  final Value<int?> ticketId;
  final Value<String?> opId;
  final Value<String> reason;
  final Value<int> score;
  final Value<bool> reviewed;
  const FlagsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.ticketId = const Value.absent(),
    this.opId = const Value.absent(),
    this.reason = const Value.absent(),
    this.score = const Value.absent(),
    this.reviewed = const Value.absent(),
  });
  FlagsCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    this.ticketId = const Value.absent(),
    this.opId = const Value.absent(),
    required String reason,
    required int score,
    this.reviewed = const Value.absent(),
  }) : type = Value(type),
       reason = Value(reason),
       score = Value(score);
  static Insertable<Flag> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<int>? ticketId,
    Expression<String>? opId,
    Expression<String>? reason,
    Expression<int>? score,
    Expression<bool>? reviewed,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (ticketId != null) 'ticket_id': ticketId,
      if (opId != null) 'op_id': opId,
      if (reason != null) 'reason': reason,
      if (score != null) 'score': score,
      if (reviewed != null) 'reviewed': reviewed,
    });
  }

  FlagsCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<int?>? ticketId,
    Value<String?>? opId,
    Value<String>? reason,
    Value<int>? score,
    Value<bool>? reviewed,
  }) {
    return FlagsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      ticketId: ticketId ?? this.ticketId,
      opId: opId ?? this.opId,
      reason: reason ?? this.reason,
      score: score ?? this.score,
      reviewed: reviewed ?? this.reviewed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (ticketId.present) {
      map['ticket_id'] = Variable<int>(ticketId.value);
    }
    if (opId.present) {
      map['op_id'] = Variable<String>(opId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (reviewed.present) {
      map['reviewed'] = Variable<bool>(reviewed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlagsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('ticketId: $ticketId, ')
          ..write('opId: $opId, ')
          ..write('reason: $reason, ')
          ..write('score: $score, ')
          ..write('reviewed: $reviewed')
          ..write(')'))
        .toString();
  }
}

abstract class _$EngineerDb extends GeneratedDatabase {
  _$EngineerDb(QueryExecutor e) : super(e);
  $EngineerDbManager get managers => $EngineerDbManager(this);
  late final $SiteTable site = $SiteTable(this);
  late final $OperatorsTable operators = $OperatorsTable(this);
  late final $TicketsTable tickets = $TicketsTable(this);
  late final $FailedScansTable failedScans = $FailedScansTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $AdminLogTable adminLog = $AdminLogTable(this);
  late final $FeatureSwitchesTable featureSwitches = $FeatureSwitchesTable(
    this,
  );
  late final $LoadsTable loads = $LoadsTable(this);
  late final $SensorDevicesTable sensorDevices = $SensorDevicesTable(this);
  late final $TelemetryRowsTable telemetryRows = $TelemetryRowsTable(this);
  late final $FlagsTable flags = $FlagsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    site,
    operators,
    tickets,
    failedScans,
    settings,
    adminLog,
    featureSwitches,
    loads,
    sensorDevices,
    telemetryRows,
    flags,
  ];
}

typedef $$SiteTableCreateCompanionBuilder =
    SiteCompanion Function({
      Value<int> id,
      required String code,
      required String name,
      Value<double?> exitLat,
      Value<double?> exitLng,
      Value<int> radiusM,
      Value<String?> counterDay,
      Value<int> counter,
    });
typedef $$SiteTableUpdateCompanionBuilder =
    SiteCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> name,
      Value<double?> exitLat,
      Value<double?> exitLng,
      Value<int> radiusM,
      Value<String?> counterDay,
      Value<int> counter,
    });

class $$SiteTableFilterComposer extends Composer<_$EngineerDb, $SiteTable> {
  $$SiteTableFilterComposer({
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

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get exitLat => $composableBuilder(
    column: $table.exitLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get exitLng => $composableBuilder(
    column: $table.exitLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get radiusM => $composableBuilder(
    column: $table.radiusM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get counterDay => $composableBuilder(
    column: $table.counterDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get counter => $composableBuilder(
    column: $table.counter,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SiteTableOrderingComposer extends Composer<_$EngineerDb, $SiteTable> {
  $$SiteTableOrderingComposer({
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

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get exitLat => $composableBuilder(
    column: $table.exitLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get exitLng => $composableBuilder(
    column: $table.exitLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get radiusM => $composableBuilder(
    column: $table.radiusM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get counterDay => $composableBuilder(
    column: $table.counterDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get counter => $composableBuilder(
    column: $table.counter,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SiteTableAnnotationComposer extends Composer<_$EngineerDb, $SiteTable> {
  $$SiteTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get exitLat =>
      $composableBuilder(column: $table.exitLat, builder: (column) => column);

  GeneratedColumn<double> get exitLng =>
      $composableBuilder(column: $table.exitLng, builder: (column) => column);

  GeneratedColumn<int> get radiusM =>
      $composableBuilder(column: $table.radiusM, builder: (column) => column);

  GeneratedColumn<String> get counterDay => $composableBuilder(
    column: $table.counterDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get counter =>
      $composableBuilder(column: $table.counter, builder: (column) => column);
}

class $$SiteTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $SiteTable,
          SiteData,
          $$SiteTableFilterComposer,
          $$SiteTableOrderingComposer,
          $$SiteTableAnnotationComposer,
          $$SiteTableCreateCompanionBuilder,
          $$SiteTableUpdateCompanionBuilder,
          (SiteData, BaseReferences<_$EngineerDb, $SiteTable, SiteData>),
          SiteData,
          PrefetchHooks Function()
        > {
  $$SiteTableTableManager(_$EngineerDb db, $SiteTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SiteTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SiteTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SiteTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> exitLat = const Value.absent(),
                Value<double?> exitLng = const Value.absent(),
                Value<int> radiusM = const Value.absent(),
                Value<String?> counterDay = const Value.absent(),
                Value<int> counter = const Value.absent(),
              }) => SiteCompanion(
                id: id,
                code: code,
                name: name,
                exitLat: exitLat,
                exitLng: exitLng,
                radiusM: radiusM,
                counterDay: counterDay,
                counter: counter,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                Value<double?> exitLat = const Value.absent(),
                Value<double?> exitLng = const Value.absent(),
                Value<int> radiusM = const Value.absent(),
                Value<String?> counterDay = const Value.absent(),
                Value<int> counter = const Value.absent(),
              }) => SiteCompanion.insert(
                id: id,
                code: code,
                name: name,
                exitLat: exitLat,
                exitLng: exitLng,
                radiusM: radiusM,
                counterDay: counterDay,
                counter: counter,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SiteTable, SiteData>(table),
                  BaseReferences<_$EngineerDb, $SiteTable, SiteData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SiteTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $SiteTable,
      SiteData,
      $$SiteTableFilterComposer,
      $$SiteTableOrderingComposer,
      $$SiteTableAnnotationComposer,
      $$SiteTableCreateCompanionBuilder,
      $$SiteTableUpdateCompanionBuilder,
      (SiteData, BaseReferences<_$EngineerDb, $SiteTable, SiteData>),
      SiteData,
      PrefetchHooks Function()
    >;
typedef $$OperatorsTableCreateCompanionBuilder =
    OperatorsCompanion Function({
      required String opId,
      required String name,
      required String plate,
      required Uint8List publicKey,
      Value<bool> active,
      required DateTime registeredAt,
      Value<int> rowid,
    });
typedef $$OperatorsTableUpdateCompanionBuilder =
    OperatorsCompanion Function({
      Value<String> opId,
      Value<String> name,
      Value<String> plate,
      Value<Uint8List> publicKey,
      Value<bool> active,
      Value<DateTime> registeredAt,
      Value<int> rowid,
    });

final class $$OperatorsTableReferences
    extends BaseReferences<_$EngineerDb, $OperatorsTable, Operator> {
  $$OperatorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TicketsTable, List<Ticket>> _ticketsRefsTable(
    _$EngineerDb db,
  ) => MultiTypedResultKey.fromTable(
    db.tickets,
    aliasName: 'operators__op_id__tickets__op_id',
  );

  $$TicketsTableProcessedTableManager get ticketsRefs {
    final manager = $$TicketsTableTableManager(
      $_db,
      $_db.tickets,
    ).filter((f) => f.opId.opId.sqlEquals($_itemColumn<String>('op_id')!));

    final cache = $_typedResult.readTableOrNull(_ticketsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OperatorsTableFilterComposer
    extends Composer<_$EngineerDb, $OperatorsTable> {
  $$OperatorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get opId => $composableBuilder(
    column: $table.opId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get publicKey => $composableBuilder(
    column: $table.publicKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get registeredAt => $composableBuilder(
    column: $table.registeredAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> ticketsRefs(
    Expression<bool> Function($$TicketsTableFilterComposer f) f,
  ) {
    final $$TicketsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.opId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.opId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableFilterComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OperatorsTableOrderingComposer
    extends Composer<_$EngineerDb, $OperatorsTable> {
  $$OperatorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get opId => $composableBuilder(
    column: $table.opId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get publicKey => $composableBuilder(
    column: $table.publicKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get registeredAt => $composableBuilder(
    column: $table.registeredAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OperatorsTableAnnotationComposer
    extends Composer<_$EngineerDb, $OperatorsTable> {
  $$OperatorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get opId =>
      $composableBuilder(column: $table.opId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get plate =>
      $composableBuilder(column: $table.plate, builder: (column) => column);

  GeneratedColumn<Uint8List> get publicKey =>
      $composableBuilder(column: $table.publicKey, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<DateTime> get registeredAt => $composableBuilder(
    column: $table.registeredAt,
    builder: (column) => column,
  );

  Expression<T> ticketsRefs<T extends Object>(
    Expression<T> Function($$TicketsTableAnnotationComposer a) f,
  ) {
    final $$TicketsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.opId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.opId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableAnnotationComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OperatorsTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $OperatorsTable,
          Operator,
          $$OperatorsTableFilterComposer,
          $$OperatorsTableOrderingComposer,
          $$OperatorsTableAnnotationComposer,
          $$OperatorsTableCreateCompanionBuilder,
          $$OperatorsTableUpdateCompanionBuilder,
          (Operator, $$OperatorsTableReferences),
          Operator,
          PrefetchHooks Function({bool ticketsRefs})
        > {
  $$OperatorsTableTableManager(_$EngineerDb db, $OperatorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OperatorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OperatorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OperatorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> opId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> plate = const Value.absent(),
                Value<Uint8List> publicKey = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<DateTime> registeredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperatorsCompanion(
                opId: opId,
                name: name,
                plate: plate,
                publicKey: publicKey,
                active: active,
                registeredAt: registeredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String opId,
                required String name,
                required String plate,
                required Uint8List publicKey,
                Value<bool> active = const Value.absent(),
                required DateTime registeredAt,
                Value<int> rowid = const Value.absent(),
              }) => OperatorsCompanion.insert(
                opId: opId,
                name: name,
                plate: plate,
                publicKey: publicKey,
                active: active,
                registeredAt: registeredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OperatorsTable, Operator>(table),
                  $$OperatorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ticketsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (ticketsRefs) db.tickets],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ticketsRefs)
                    await $_getPrefetchedDataByColumns<
                      Operator,
                      $OperatorsTable,
                      Ticket,
                      $TicketsTable
                    >(
                      currentTable: table,
                      referencedTable: $$OperatorsTableReferences
                          ._ticketsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$OperatorsTableReferences(db, table, p0).ticketsRefs,
                      currentColumn: 'op_id',
                      referencedColumn: 'op_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$OperatorsTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $OperatorsTable,
      Operator,
      $$OperatorsTableFilterComposer,
      $$OperatorsTableOrderingComposer,
      $$OperatorsTableAnnotationComposer,
      $$OperatorsTableCreateCompanionBuilder,
      $$OperatorsTableUpdateCompanionBuilder,
      (Operator, $$OperatorsTableReferences),
      Operator,
      PrefetchHooks Function({bool ticketsRefs})
    >;
typedef $$TicketsTableCreateCompanionBuilder =
    TicketsCompanion Function({
      Value<int> id,
      required String dayKey,
      required String ticketNo,
      required String opId,
      required String plate,
      required DateTime qrAt,
      required DateTime scanAt,
      required String nonce,
      Value<double?> opLat,
      Value<double?> opLng,
      Value<double?> engLat,
      Value<double?> engLng,
      Value<int?> distanceM,
      required String rawQr,
      required String prevHash,
      required String hash,
    });
typedef $$TicketsTableUpdateCompanionBuilder =
    TicketsCompanion Function({
      Value<int> id,
      Value<String> dayKey,
      Value<String> ticketNo,
      Value<String> opId,
      Value<String> plate,
      Value<DateTime> qrAt,
      Value<DateTime> scanAt,
      Value<String> nonce,
      Value<double?> opLat,
      Value<double?> opLng,
      Value<double?> engLat,
      Value<double?> engLng,
      Value<int?> distanceM,
      Value<String> rawQr,
      Value<String> prevHash,
      Value<String> hash,
    });

final class $$TicketsTableReferences
    extends BaseReferences<_$EngineerDb, $TicketsTable, Ticket> {
  $$TicketsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OperatorsTable _opIdTable(_$EngineerDb db) =>
      db.operators.createAlias('tickets__op_id__operators__op_id');

  $$OperatorsTableProcessedTableManager get opId {
    final $_column = $_itemColumn<String>('op_id')!;

    final manager = $$OperatorsTableTableManager(
      $_db,
      $_db.operators,
    ).filter((f) => f.opId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_opIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$LoadsTable, List<Load>> _loadsRefsTable(
    _$EngineerDb db,
  ) => MultiTypedResultKey.fromTable(
    db.loads,
    aliasName: 'tickets__id__loads__ticket_id',
  );

  $$LoadsTableProcessedTableManager get loadsRefs {
    final manager = $$LoadsTableTableManager(
      $_db,
      $_db.loads,
    ).filter((f) => f.ticketId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_loadsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TelemetryRowsTable, List<TelemetryRow>>
  _telemetryRowsRefsTable(_$EngineerDb db) => MultiTypedResultKey.fromTable(
    db.telemetryRows,
    aliasName: 'tickets__id__telemetry_rows__matched_ticket_id',
  );

  $$TelemetryRowsTableProcessedTableManager get telemetryRowsRefs {
    final manager = $$TelemetryRowsTableTableManager(
      $_db,
      $_db.telemetryRows,
    ).filter((f) => f.matchedTicketId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_telemetryRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FlagsTable, List<Flag>> _flagsRefsTable(
    _$EngineerDb db,
  ) => MultiTypedResultKey.fromTable(
    db.flags,
    aliasName: 'tickets__id__flags__ticket_id',
  );

  $$FlagsTableProcessedTableManager get flagsRefs {
    final manager = $$FlagsTableTableManager(
      $_db,
      $_db.flags,
    ).filter((f) => f.ticketId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_flagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TicketsTableFilterComposer
    extends Composer<_$EngineerDb, $TicketsTable> {
  $$TicketsTableFilterComposer({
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

  ColumnFilters<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ticketNo => $composableBuilder(
    column: $table.ticketNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get qrAt => $composableBuilder(
    column: $table.qrAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scanAt => $composableBuilder(
    column: $table.scanAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nonce => $composableBuilder(
    column: $table.nonce,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get opLat => $composableBuilder(
    column: $table.opLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get opLng => $composableBuilder(
    column: $table.opLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get engLat => $composableBuilder(
    column: $table.engLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get engLng => $composableBuilder(
    column: $table.engLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawQr => $composableBuilder(
    column: $table.rawQr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prevHash => $composableBuilder(
    column: $table.prevHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnFilters(column),
  );

  $$OperatorsTableFilterComposer get opId {
    final $$OperatorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.opId,
      referencedTable: $db.operators,
      getReferencedColumn: (t) => t.opId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperatorsTableFilterComposer(
            $db: $db,
            $table: $db.operators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> loadsRefs(
    Expression<bool> Function($$LoadsTableFilterComposer f) f,
  ) {
    final $$LoadsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loads,
      getReferencedColumn: (t) => t.ticketId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadsTableFilterComposer(
            $db: $db,
            $table: $db.loads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> telemetryRowsRefs(
    Expression<bool> Function($$TelemetryRowsTableFilterComposer f) f,
  ) {
    final $$TelemetryRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.telemetryRows,
      getReferencedColumn: (t) => t.matchedTicketId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TelemetryRowsTableFilterComposer(
            $db: $db,
            $table: $db.telemetryRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> flagsRefs(
    Expression<bool> Function($$FlagsTableFilterComposer f) f,
  ) {
    final $$FlagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flags,
      getReferencedColumn: (t) => t.ticketId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlagsTableFilterComposer(
            $db: $db,
            $table: $db.flags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TicketsTableOrderingComposer
    extends Composer<_$EngineerDb, $TicketsTable> {
  $$TicketsTableOrderingComposer({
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

  ColumnOrderings<String> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ticketNo => $composableBuilder(
    column: $table.ticketNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get qrAt => $composableBuilder(
    column: $table.qrAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scanAt => $composableBuilder(
    column: $table.scanAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nonce => $composableBuilder(
    column: $table.nonce,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get opLat => $composableBuilder(
    column: $table.opLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get opLng => $composableBuilder(
    column: $table.opLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get engLat => $composableBuilder(
    column: $table.engLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get engLng => $composableBuilder(
    column: $table.engLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawQr => $composableBuilder(
    column: $table.rawQr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prevHash => $composableBuilder(
    column: $table.prevHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnOrderings(column),
  );

  $$OperatorsTableOrderingComposer get opId {
    final $$OperatorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.opId,
      referencedTable: $db.operators,
      getReferencedColumn: (t) => t.opId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperatorsTableOrderingComposer(
            $db: $db,
            $table: $db.operators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TicketsTableAnnotationComposer
    extends Composer<_$EngineerDb, $TicketsTable> {
  $$TicketsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dayKey =>
      $composableBuilder(column: $table.dayKey, builder: (column) => column);

  GeneratedColumn<String> get ticketNo =>
      $composableBuilder(column: $table.ticketNo, builder: (column) => column);

  GeneratedColumn<String> get plate =>
      $composableBuilder(column: $table.plate, builder: (column) => column);

  GeneratedColumn<DateTime> get qrAt =>
      $composableBuilder(column: $table.qrAt, builder: (column) => column);

  GeneratedColumn<DateTime> get scanAt =>
      $composableBuilder(column: $table.scanAt, builder: (column) => column);

  GeneratedColumn<String> get nonce =>
      $composableBuilder(column: $table.nonce, builder: (column) => column);

  GeneratedColumn<double> get opLat =>
      $composableBuilder(column: $table.opLat, builder: (column) => column);

  GeneratedColumn<double> get opLng =>
      $composableBuilder(column: $table.opLng, builder: (column) => column);

  GeneratedColumn<double> get engLat =>
      $composableBuilder(column: $table.engLat, builder: (column) => column);

  GeneratedColumn<double> get engLng =>
      $composableBuilder(column: $table.engLng, builder: (column) => column);

  GeneratedColumn<int> get distanceM =>
      $composableBuilder(column: $table.distanceM, builder: (column) => column);

  GeneratedColumn<String> get rawQr =>
      $composableBuilder(column: $table.rawQr, builder: (column) => column);

  GeneratedColumn<String> get prevHash =>
      $composableBuilder(column: $table.prevHash, builder: (column) => column);

  GeneratedColumn<String> get hash =>
      $composableBuilder(column: $table.hash, builder: (column) => column);

  $$OperatorsTableAnnotationComposer get opId {
    final $$OperatorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.opId,
      referencedTable: $db.operators,
      getReferencedColumn: (t) => t.opId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OperatorsTableAnnotationComposer(
            $db: $db,
            $table: $db.operators,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> loadsRefs<T extends Object>(
    Expression<T> Function($$LoadsTableAnnotationComposer a) f,
  ) {
    final $$LoadsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loads,
      getReferencedColumn: (t) => t.ticketId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadsTableAnnotationComposer(
            $db: $db,
            $table: $db.loads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> telemetryRowsRefs<T extends Object>(
    Expression<T> Function($$TelemetryRowsTableAnnotationComposer a) f,
  ) {
    final $$TelemetryRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.telemetryRows,
      getReferencedColumn: (t) => t.matchedTicketId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TelemetryRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.telemetryRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> flagsRefs<T extends Object>(
    Expression<T> Function($$FlagsTableAnnotationComposer a) f,
  ) {
    final $$FlagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flags,
      getReferencedColumn: (t) => t.ticketId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlagsTableAnnotationComposer(
            $db: $db,
            $table: $db.flags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TicketsTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $TicketsTable,
          Ticket,
          $$TicketsTableFilterComposer,
          $$TicketsTableOrderingComposer,
          $$TicketsTableAnnotationComposer,
          $$TicketsTableCreateCompanionBuilder,
          $$TicketsTableUpdateCompanionBuilder,
          (Ticket, $$TicketsTableReferences),
          Ticket,
          PrefetchHooks Function({
            bool opId,
            bool loadsRefs,
            bool telemetryRowsRefs,
            bool flagsRefs,
          })
        > {
  $$TicketsTableTableManager(_$EngineerDb db, $TicketsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TicketsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TicketsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TicketsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> dayKey = const Value.absent(),
                Value<String> ticketNo = const Value.absent(),
                Value<String> opId = const Value.absent(),
                Value<String> plate = const Value.absent(),
                Value<DateTime> qrAt = const Value.absent(),
                Value<DateTime> scanAt = const Value.absent(),
                Value<String> nonce = const Value.absent(),
                Value<double?> opLat = const Value.absent(),
                Value<double?> opLng = const Value.absent(),
                Value<double?> engLat = const Value.absent(),
                Value<double?> engLng = const Value.absent(),
                Value<int?> distanceM = const Value.absent(),
                Value<String> rawQr = const Value.absent(),
                Value<String> prevHash = const Value.absent(),
                Value<String> hash = const Value.absent(),
              }) => TicketsCompanion(
                id: id,
                dayKey: dayKey,
                ticketNo: ticketNo,
                opId: opId,
                plate: plate,
                qrAt: qrAt,
                scanAt: scanAt,
                nonce: nonce,
                opLat: opLat,
                opLng: opLng,
                engLat: engLat,
                engLng: engLng,
                distanceM: distanceM,
                rawQr: rawQr,
                prevHash: prevHash,
                hash: hash,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String dayKey,
                required String ticketNo,
                required String opId,
                required String plate,
                required DateTime qrAt,
                required DateTime scanAt,
                required String nonce,
                Value<double?> opLat = const Value.absent(),
                Value<double?> opLng = const Value.absent(),
                Value<double?> engLat = const Value.absent(),
                Value<double?> engLng = const Value.absent(),
                Value<int?> distanceM = const Value.absent(),
                required String rawQr,
                required String prevHash,
                required String hash,
              }) => TicketsCompanion.insert(
                id: id,
                dayKey: dayKey,
                ticketNo: ticketNo,
                opId: opId,
                plate: plate,
                qrAt: qrAt,
                scanAt: scanAt,
                nonce: nonce,
                opLat: opLat,
                opLng: opLng,
                engLat: engLat,
                engLng: engLng,
                distanceM: distanceM,
                rawQr: rawQr,
                prevHash: prevHash,
                hash: hash,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TicketsTable, Ticket>(table),
                  $$TicketsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                opId = false,
                loadsRefs = false,
                telemetryRowsRefs = false,
                flagsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (loadsRefs) db.loads,
                    if (telemetryRowsRefs) db.telemetryRows,
                    if (flagsRefs) db.flags,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (opId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.opId,
                                    referencedTable: $$TicketsTableReferences
                                        ._opIdTable(db),
                                    referencedColumn: $$TicketsTableReferences
                                        ._opIdTable(db)
                                        .opId,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (loadsRefs)
                        await $_getPrefetchedDataByColumns<
                          Ticket,
                          $TicketsTable,
                          Load,
                          $LoadsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TicketsTableReferences
                              ._loadsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TicketsTableReferences(db, table, p0).loadsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'ticket_id',
                          typedResults: items,
                        ),
                      if (telemetryRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          Ticket,
                          $TicketsTable,
                          TelemetryRow,
                          $TelemetryRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TicketsTableReferences
                              ._telemetryRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TicketsTableReferences(
                                db,
                                table,
                                p0,
                              ).telemetryRowsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'matched_ticket_id',
                          typedResults: items,
                        ),
                      if (flagsRefs)
                        await $_getPrefetchedDataByColumns<
                          Ticket,
                          $TicketsTable,
                          Flag,
                          $FlagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TicketsTableReferences
                              ._flagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TicketsTableReferences(db, table, p0).flagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'ticket_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TicketsTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $TicketsTable,
      Ticket,
      $$TicketsTableFilterComposer,
      $$TicketsTableOrderingComposer,
      $$TicketsTableAnnotationComposer,
      $$TicketsTableCreateCompanionBuilder,
      $$TicketsTableUpdateCompanionBuilder,
      (Ticket, $$TicketsTableReferences),
      Ticket,
      PrefetchHooks Function({
        bool opId,
        bool loadsRefs,
        bool telemetryRowsRefs,
        bool flagsRefs,
      })
    >;
typedef $$FailedScansTableCreateCompanionBuilder =
    FailedScansCompanion Function({
      Value<int> id,
      required DateTime at,
      required String reason,
      Value<String?> opId,
      Value<String?> plate,
    });
typedef $$FailedScansTableUpdateCompanionBuilder =
    FailedScansCompanion Function({
      Value<int> id,
      Value<DateTime> at,
      Value<String> reason,
      Value<String?> opId,
      Value<String?> plate,
    });

class $$FailedScansTableFilterComposer
    extends Composer<_$EngineerDb, $FailedScansTable> {
  $$FailedScansTableFilterComposer({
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

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opId => $composableBuilder(
    column: $table.opId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FailedScansTableOrderingComposer
    extends Composer<_$EngineerDb, $FailedScansTable> {
  $$FailedScansTableOrderingComposer({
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

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opId => $composableBuilder(
    column: $table.opId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FailedScansTableAnnotationComposer
    extends Composer<_$EngineerDb, $FailedScansTable> {
  $$FailedScansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get opId =>
      $composableBuilder(column: $table.opId, builder: (column) => column);

  GeneratedColumn<String> get plate =>
      $composableBuilder(column: $table.plate, builder: (column) => column);
}

class $$FailedScansTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $FailedScansTable,
          FailedScan,
          $$FailedScansTableFilterComposer,
          $$FailedScansTableOrderingComposer,
          $$FailedScansTableAnnotationComposer,
          $$FailedScansTableCreateCompanionBuilder,
          $$FailedScansTableUpdateCompanionBuilder,
          (
            FailedScan,
            BaseReferences<_$EngineerDb, $FailedScansTable, FailedScan>,
          ),
          FailedScan,
          PrefetchHooks Function()
        > {
  $$FailedScansTableTableManager(_$EngineerDb db, $FailedScansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FailedScansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FailedScansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FailedScansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String?> opId = const Value.absent(),
                Value<String?> plate = const Value.absent(),
              }) => FailedScansCompanion(
                id: id,
                at: at,
                reason: reason,
                opId: opId,
                plate: plate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime at,
                required String reason,
                Value<String?> opId = const Value.absent(),
                Value<String?> plate = const Value.absent(),
              }) => FailedScansCompanion.insert(
                id: id,
                at: at,
                reason: reason,
                opId: opId,
                plate: plate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FailedScansTable, FailedScan>(table),
                  BaseReferences<_$EngineerDb, $FailedScansTable, FailedScan>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FailedScansTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $FailedScansTable,
      FailedScan,
      $$FailedScansTableFilterComposer,
      $$FailedScansTableOrderingComposer,
      $$FailedScansTableAnnotationComposer,
      $$FailedScansTableCreateCompanionBuilder,
      $$FailedScansTableUpdateCompanionBuilder,
      (FailedScan, BaseReferences<_$EngineerDb, $FailedScansTable, FailedScan>),
      FailedScan,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$EngineerDb, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$EngineerDb, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$EngineerDb, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$EngineerDb, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$EngineerDb db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, Setting>(table),
                  BaseReferences<_$EngineerDb, $SettingsTable, Setting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$EngineerDb, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;
typedef $$AdminLogTableCreateCompanionBuilder =
    AdminLogCompanion Function({
      Value<int> id,
      required DateTime at,
      required String setting,
      Value<String?> oldValue,
      Value<String?> newValue,
    });
typedef $$AdminLogTableUpdateCompanionBuilder =
    AdminLogCompanion Function({
      Value<int> id,
      Value<DateTime> at,
      Value<String> setting,
      Value<String?> oldValue,
      Value<String?> newValue,
    });

class $$AdminLogTableFilterComposer
    extends Composer<_$EngineerDb, $AdminLogTable> {
  $$AdminLogTableFilterComposer({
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

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setting => $composableBuilder(
    column: $table.setting,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AdminLogTableOrderingComposer
    extends Composer<_$EngineerDb, $AdminLogTable> {
  $$AdminLogTableOrderingComposer({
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

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setting => $composableBuilder(
    column: $table.setting,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AdminLogTableAnnotationComposer
    extends Composer<_$EngineerDb, $AdminLogTable> {
  $$AdminLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get setting =>
      $composableBuilder(column: $table.setting, builder: (column) => column);

  GeneratedColumn<String> get oldValue =>
      $composableBuilder(column: $table.oldValue, builder: (column) => column);

  GeneratedColumn<String> get newValue =>
      $composableBuilder(column: $table.newValue, builder: (column) => column);
}

class $$AdminLogTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $AdminLogTable,
          AdminLogData,
          $$AdminLogTableFilterComposer,
          $$AdminLogTableOrderingComposer,
          $$AdminLogTableAnnotationComposer,
          $$AdminLogTableCreateCompanionBuilder,
          $$AdminLogTableUpdateCompanionBuilder,
          (
            AdminLogData,
            BaseReferences<_$EngineerDb, $AdminLogTable, AdminLogData>,
          ),
          AdminLogData,
          PrefetchHooks Function()
        > {
  $$AdminLogTableTableManager(_$EngineerDb db, $AdminLogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdminLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AdminLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AdminLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> setting = const Value.absent(),
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
              }) => AdminLogCompanion(
                id: id,
                at: at,
                setting: setting,
                oldValue: oldValue,
                newValue: newValue,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime at,
                required String setting,
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
              }) => AdminLogCompanion.insert(
                id: id,
                at: at,
                setting: setting,
                oldValue: oldValue,
                newValue: newValue,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AdminLogTable, AdminLogData>(table),
                  BaseReferences<_$EngineerDb, $AdminLogTable, AdminLogData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AdminLogTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $AdminLogTable,
      AdminLogData,
      $$AdminLogTableFilterComposer,
      $$AdminLogTableOrderingComposer,
      $$AdminLogTableAnnotationComposer,
      $$AdminLogTableCreateCompanionBuilder,
      $$AdminLogTableUpdateCompanionBuilder,
      (
        AdminLogData,
        BaseReferences<_$EngineerDb, $AdminLogTable, AdminLogData>,
      ),
      AdminLogData,
      PrefetchHooks Function()
    >;
typedef $$FeatureSwitchesTableCreateCompanionBuilder =
    FeatureSwitchesCompanion Function({
      required String feature,
      Value<String> state,
      Value<int> rowid,
    });
typedef $$FeatureSwitchesTableUpdateCompanionBuilder =
    FeatureSwitchesCompanion Function({
      Value<String> feature,
      Value<String> state,
      Value<int> rowid,
    });

class $$FeatureSwitchesTableFilterComposer
    extends Composer<_$EngineerDb, $FeatureSwitchesTable> {
  $$FeatureSwitchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get feature => $composableBuilder(
    column: $table.feature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FeatureSwitchesTableOrderingComposer
    extends Composer<_$EngineerDb, $FeatureSwitchesTable> {
  $$FeatureSwitchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get feature => $composableBuilder(
    column: $table.feature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FeatureSwitchesTableAnnotationComposer
    extends Composer<_$EngineerDb, $FeatureSwitchesTable> {
  $$FeatureSwitchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get feature =>
      $composableBuilder(column: $table.feature, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);
}

class $$FeatureSwitchesTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $FeatureSwitchesTable,
          FeatureSwitche,
          $$FeatureSwitchesTableFilterComposer,
          $$FeatureSwitchesTableOrderingComposer,
          $$FeatureSwitchesTableAnnotationComposer,
          $$FeatureSwitchesTableCreateCompanionBuilder,
          $$FeatureSwitchesTableUpdateCompanionBuilder,
          (
            FeatureSwitche,
            BaseReferences<_$EngineerDb, $FeatureSwitchesTable, FeatureSwitche>,
          ),
          FeatureSwitche,
          PrefetchHooks Function()
        > {
  $$FeatureSwitchesTableTableManager(
    _$EngineerDb db,
    $FeatureSwitchesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeatureSwitchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeatureSwitchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeatureSwitchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> feature = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FeatureSwitchesCompanion(
                feature: feature,
                state: state,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String feature,
                Value<String> state = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FeatureSwitchesCompanion.insert(
                feature: feature,
                state: state,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeatureSwitchesTable, FeatureSwitche>(table),
                  BaseReferences<
                    _$EngineerDb,
                    $FeatureSwitchesTable,
                    FeatureSwitche
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FeatureSwitchesTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $FeatureSwitchesTable,
      FeatureSwitche,
      $$FeatureSwitchesTableFilterComposer,
      $$FeatureSwitchesTableOrderingComposer,
      $$FeatureSwitchesTableAnnotationComposer,
      $$FeatureSwitchesTableCreateCompanionBuilder,
      $$FeatureSwitchesTableUpdateCompanionBuilder,
      (
        FeatureSwitche,
        BaseReferences<_$EngineerDb, $FeatureSwitchesTable, FeatureSwitche>,
      ),
      FeatureSwitche,
      PrefetchHooks Function()
    >;
typedef $$LoadsTableCreateCompanionBuilder =
    LoadsCompanion Function({
      Value<int> ticketId,
      required String source,
      Value<double?> fill,
      Value<double?> m3,
      Value<double?> tonnes,
      Value<double?> costPkr,
    });
typedef $$LoadsTableUpdateCompanionBuilder =
    LoadsCompanion Function({
      Value<int> ticketId,
      Value<String> source,
      Value<double?> fill,
      Value<double?> m3,
      Value<double?> tonnes,
      Value<double?> costPkr,
    });

final class $$LoadsTableReferences
    extends BaseReferences<_$EngineerDb, $LoadsTable, Load> {
  $$LoadsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TicketsTable _ticketIdTable(_$EngineerDb db) =>
      db.tickets.createAlias('loads__ticket_id__tickets__id');

  $$TicketsTableProcessedTableManager get ticketId {
    final $_column = $_itemColumn<int>('ticket_id')!;

    final manager = $$TicketsTableTableManager(
      $_db,
      $_db.tickets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ticketIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LoadsTableFilterComposer extends Composer<_$EngineerDb, $LoadsTable> {
  $$LoadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fill => $composableBuilder(
    column: $table.fill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get m3 => $composableBuilder(
    column: $table.m3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tonnes => $composableBuilder(
    column: $table.tonnes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get costPkr => $composableBuilder(
    column: $table.costPkr,
    builder: (column) => ColumnFilters(column),
  );

  $$TicketsTableFilterComposer get ticketId {
    final $$TicketsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticketId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableFilterComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoadsTableOrderingComposer extends Composer<_$EngineerDb, $LoadsTable> {
  $$LoadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fill => $composableBuilder(
    column: $table.fill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get m3 => $composableBuilder(
    column: $table.m3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tonnes => $composableBuilder(
    column: $table.tonnes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get costPkr => $composableBuilder(
    column: $table.costPkr,
    builder: (column) => ColumnOrderings(column),
  );

  $$TicketsTableOrderingComposer get ticketId {
    final $$TicketsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticketId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableOrderingComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoadsTableAnnotationComposer
    extends Composer<_$EngineerDb, $LoadsTable> {
  $$LoadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<double> get fill =>
      $composableBuilder(column: $table.fill, builder: (column) => column);

  GeneratedColumn<double> get m3 =>
      $composableBuilder(column: $table.m3, builder: (column) => column);

  GeneratedColumn<double> get tonnes =>
      $composableBuilder(column: $table.tonnes, builder: (column) => column);

  GeneratedColumn<double> get costPkr =>
      $composableBuilder(column: $table.costPkr, builder: (column) => column);

  $$TicketsTableAnnotationComposer get ticketId {
    final $$TicketsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticketId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableAnnotationComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoadsTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $LoadsTable,
          Load,
          $$LoadsTableFilterComposer,
          $$LoadsTableOrderingComposer,
          $$LoadsTableAnnotationComposer,
          $$LoadsTableCreateCompanionBuilder,
          $$LoadsTableUpdateCompanionBuilder,
          (Load, $$LoadsTableReferences),
          Load,
          PrefetchHooks Function({bool ticketId})
        > {
  $$LoadsTableTableManager(_$EngineerDb db, $LoadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ticketId = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<double?> fill = const Value.absent(),
                Value<double?> m3 = const Value.absent(),
                Value<double?> tonnes = const Value.absent(),
                Value<double?> costPkr = const Value.absent(),
              }) => LoadsCompanion(
                ticketId: ticketId,
                source: source,
                fill: fill,
                m3: m3,
                tonnes: tonnes,
                costPkr: costPkr,
              ),
          createCompanionCallback:
              ({
                Value<int> ticketId = const Value.absent(),
                required String source,
                Value<double?> fill = const Value.absent(),
                Value<double?> m3 = const Value.absent(),
                Value<double?> tonnes = const Value.absent(),
                Value<double?> costPkr = const Value.absent(),
              }) => LoadsCompanion.insert(
                ticketId: ticketId,
                source: source,
                fill: fill,
                m3: m3,
                tonnes: tonnes,
                costPkr: costPkr,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LoadsTable, Load>(table),
                  $$LoadsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ticketId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (ticketId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.ticketId,
                                referencedTable: $$LoadsTableReferences
                                    ._ticketIdTable(db),
                                referencedColumn: $$LoadsTableReferences
                                    ._ticketIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LoadsTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $LoadsTable,
      Load,
      $$LoadsTableFilterComposer,
      $$LoadsTableOrderingComposer,
      $$LoadsTableAnnotationComposer,
      $$LoadsTableCreateCompanionBuilder,
      $$LoadsTableUpdateCompanionBuilder,
      (Load, $$LoadsTableReferences),
      Load,
      PrefetchHooks Function({bool ticketId})
    >;
typedef $$SensorDevicesTableCreateCompanionBuilder =
    SensorDevicesCompanion Function({
      required String name,
      required String plate,
      required Uint8List pairingKey,
      Value<String?> lastReading,
      Value<int?> battery,
      Value<int> rowid,
    });
typedef $$SensorDevicesTableUpdateCompanionBuilder =
    SensorDevicesCompanion Function({
      Value<String> name,
      Value<String> plate,
      Value<Uint8List> pairingKey,
      Value<String?> lastReading,
      Value<int?> battery,
      Value<int> rowid,
    });

class $$SensorDevicesTableFilterComposer
    extends Composer<_$EngineerDb, $SensorDevicesTable> {
  $$SensorDevicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get pairingKey => $composableBuilder(
    column: $table.pairingKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastReading => $composableBuilder(
    column: $table.lastReading,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get battery => $composableBuilder(
    column: $table.battery,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SensorDevicesTableOrderingComposer
    extends Composer<_$EngineerDb, $SensorDevicesTable> {
  $$SensorDevicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get pairingKey => $composableBuilder(
    column: $table.pairingKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastReading => $composableBuilder(
    column: $table.lastReading,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get battery => $composableBuilder(
    column: $table.battery,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SensorDevicesTableAnnotationComposer
    extends Composer<_$EngineerDb, $SensorDevicesTable> {
  $$SensorDevicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get plate =>
      $composableBuilder(column: $table.plate, builder: (column) => column);

  GeneratedColumn<Uint8List> get pairingKey => $composableBuilder(
    column: $table.pairingKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastReading => $composableBuilder(
    column: $table.lastReading,
    builder: (column) => column,
  );

  GeneratedColumn<int> get battery =>
      $composableBuilder(column: $table.battery, builder: (column) => column);
}

class $$SensorDevicesTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $SensorDevicesTable,
          SensorDevice,
          $$SensorDevicesTableFilterComposer,
          $$SensorDevicesTableOrderingComposer,
          $$SensorDevicesTableAnnotationComposer,
          $$SensorDevicesTableCreateCompanionBuilder,
          $$SensorDevicesTableUpdateCompanionBuilder,
          (
            SensorDevice,
            BaseReferences<_$EngineerDb, $SensorDevicesTable, SensorDevice>,
          ),
          SensorDevice,
          PrefetchHooks Function()
        > {
  $$SensorDevicesTableTableManager(_$EngineerDb db, $SensorDevicesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SensorDevicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SensorDevicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SensorDevicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> name = const Value.absent(),
                Value<String> plate = const Value.absent(),
                Value<Uint8List> pairingKey = const Value.absent(),
                Value<String?> lastReading = const Value.absent(),
                Value<int?> battery = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorDevicesCompanion(
                name: name,
                plate: plate,
                pairingKey: pairingKey,
                lastReading: lastReading,
                battery: battery,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String name,
                required String plate,
                required Uint8List pairingKey,
                Value<String?> lastReading = const Value.absent(),
                Value<int?> battery = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorDevicesCompanion.insert(
                name: name,
                plate: plate,
                pairingKey: pairingKey,
                lastReading: lastReading,
                battery: battery,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SensorDevicesTable, SensorDevice>(table),
                  BaseReferences<
                    _$EngineerDb,
                    $SensorDevicesTable,
                    SensorDevice
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SensorDevicesTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $SensorDevicesTable,
      SensorDevice,
      $$SensorDevicesTableFilterComposer,
      $$SensorDevicesTableOrderingComposer,
      $$SensorDevicesTableAnnotationComposer,
      $$SensorDevicesTableCreateCompanionBuilder,
      $$SensorDevicesTableUpdateCompanionBuilder,
      (
        SensorDevice,
        BaseReferences<_$EngineerDb, $SensorDevicesTable, SensorDevice>,
      ),
      SensorDevice,
      PrefetchHooks Function()
    >;
typedef $$TelemetryRowsTableCreateCompanionBuilder =
    TelemetryRowsCompanion Function({
      Value<int> id,
      required String fileName,
      required String plate,
      required DateTime at,
      Value<double?> weightKg,
      Value<int?> matchedTicketId,
    });
typedef $$TelemetryRowsTableUpdateCompanionBuilder =
    TelemetryRowsCompanion Function({
      Value<int> id,
      Value<String> fileName,
      Value<String> plate,
      Value<DateTime> at,
      Value<double?> weightKg,
      Value<int?> matchedTicketId,
    });

final class $$TelemetryRowsTableReferences
    extends BaseReferences<_$EngineerDb, $TelemetryRowsTable, TelemetryRow> {
  $$TelemetryRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TicketsTable _matchedTicketIdTable(_$EngineerDb db) =>
      db.tickets.createAlias('telemetry_rows__matched_ticket_id__tickets__id');

  $$TicketsTableProcessedTableManager? get matchedTicketId {
    final $_column = $_itemColumn<int>('matched_ticket_id');
    if ($_column == null) return null;
    final manager = $$TicketsTableTableManager(
      $_db,
      $_db.tickets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchedTicketIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TelemetryRowsTableFilterComposer
    extends Composer<_$EngineerDb, $TelemetryRowsTable> {
  $$TelemetryRowsTableFilterComposer({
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

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  $$TicketsTableFilterComposer get matchedTicketId {
    final $$TicketsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchedTicketId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableFilterComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TelemetryRowsTableOrderingComposer
    extends Composer<_$EngineerDb, $TelemetryRowsTable> {
  $$TelemetryRowsTableOrderingComposer({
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

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  $$TicketsTableOrderingComposer get matchedTicketId {
    final $$TicketsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchedTicketId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableOrderingComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TelemetryRowsTableAnnotationComposer
    extends Composer<_$EngineerDb, $TelemetryRowsTable> {
  $$TelemetryRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get plate =>
      $composableBuilder(column: $table.plate, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  $$TicketsTableAnnotationComposer get matchedTicketId {
    final $$TicketsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchedTicketId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableAnnotationComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TelemetryRowsTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $TelemetryRowsTable,
          TelemetryRow,
          $$TelemetryRowsTableFilterComposer,
          $$TelemetryRowsTableOrderingComposer,
          $$TelemetryRowsTableAnnotationComposer,
          $$TelemetryRowsTableCreateCompanionBuilder,
          $$TelemetryRowsTableUpdateCompanionBuilder,
          (TelemetryRow, $$TelemetryRowsTableReferences),
          TelemetryRow,
          PrefetchHooks Function({bool matchedTicketId})
        > {
  $$TelemetryRowsTableTableManager(_$EngineerDb db, $TelemetryRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TelemetryRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TelemetryRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TelemetryRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> plate = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<int?> matchedTicketId = const Value.absent(),
              }) => TelemetryRowsCompanion(
                id: id,
                fileName: fileName,
                plate: plate,
                at: at,
                weightKg: weightKg,
                matchedTicketId: matchedTicketId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fileName,
                required String plate,
                required DateTime at,
                Value<double?> weightKg = const Value.absent(),
                Value<int?> matchedTicketId = const Value.absent(),
              }) => TelemetryRowsCompanion.insert(
                id: id,
                fileName: fileName,
                plate: plate,
                at: at,
                weightKg: weightKg,
                matchedTicketId: matchedTicketId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TelemetryRowsTable, TelemetryRow>(table),
                  $$TelemetryRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({matchedTicketId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (matchedTicketId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.matchedTicketId,
                                referencedTable: $$TelemetryRowsTableReferences
                                    ._matchedTicketIdTable(db),
                                referencedColumn: $$TelemetryRowsTableReferences
                                    ._matchedTicketIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TelemetryRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $TelemetryRowsTable,
      TelemetryRow,
      $$TelemetryRowsTableFilterComposer,
      $$TelemetryRowsTableOrderingComposer,
      $$TelemetryRowsTableAnnotationComposer,
      $$TelemetryRowsTableCreateCompanionBuilder,
      $$TelemetryRowsTableUpdateCompanionBuilder,
      (TelemetryRow, $$TelemetryRowsTableReferences),
      TelemetryRow,
      PrefetchHooks Function({bool matchedTicketId})
    >;
typedef $$FlagsTableCreateCompanionBuilder =
    FlagsCompanion Function({
      Value<int> id,
      required String type,
      Value<int?> ticketId,
      Value<String?> opId,
      required String reason,
      required int score,
      Value<bool> reviewed,
    });
typedef $$FlagsTableUpdateCompanionBuilder =
    FlagsCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<int?> ticketId,
      Value<String?> opId,
      Value<String> reason,
      Value<int> score,
      Value<bool> reviewed,
    });

final class $$FlagsTableReferences
    extends BaseReferences<_$EngineerDb, $FlagsTable, Flag> {
  $$FlagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TicketsTable _ticketIdTable(_$EngineerDb db) =>
      db.tickets.createAlias('flags__ticket_id__tickets__id');

  $$TicketsTableProcessedTableManager? get ticketId {
    final $_column = $_itemColumn<int>('ticket_id');
    if ($_column == null) return null;
    final manager = $$TicketsTableTableManager(
      $_db,
      $_db.tickets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ticketIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FlagsTableFilterComposer extends Composer<_$EngineerDb, $FlagsTable> {
  $$FlagsTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opId => $composableBuilder(
    column: $table.opId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reviewed => $composableBuilder(
    column: $table.reviewed,
    builder: (column) => ColumnFilters(column),
  );

  $$TicketsTableFilterComposer get ticketId {
    final $$TicketsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticketId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableFilterComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlagsTableOrderingComposer extends Composer<_$EngineerDb, $FlagsTable> {
  $$FlagsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opId => $composableBuilder(
    column: $table.opId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reviewed => $composableBuilder(
    column: $table.reviewed,
    builder: (column) => ColumnOrderings(column),
  );

  $$TicketsTableOrderingComposer get ticketId {
    final $$TicketsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticketId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableOrderingComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlagsTableAnnotationComposer
    extends Composer<_$EngineerDb, $FlagsTable> {
  $$FlagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get opId =>
      $composableBuilder(column: $table.opId, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<bool> get reviewed =>
      $composableBuilder(column: $table.reviewed, builder: (column) => column);

  $$TicketsTableAnnotationComposer get ticketId {
    final $$TicketsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticketId,
      referencedTable: $db.tickets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TicketsTableAnnotationComposer(
            $db: $db,
            $table: $db.tickets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlagsTableTableManager
    extends
        RootTableManager<
          _$EngineerDb,
          $FlagsTable,
          Flag,
          $$FlagsTableFilterComposer,
          $$FlagsTableOrderingComposer,
          $$FlagsTableAnnotationComposer,
          $$FlagsTableCreateCompanionBuilder,
          $$FlagsTableUpdateCompanionBuilder,
          (Flag, $$FlagsTableReferences),
          Flag,
          PrefetchHooks Function({bool ticketId})
        > {
  $$FlagsTableTableManager(_$EngineerDb db, $FlagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int?> ticketId = const Value.absent(),
                Value<String?> opId = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<bool> reviewed = const Value.absent(),
              }) => FlagsCompanion(
                id: id,
                type: type,
                ticketId: ticketId,
                opId: opId,
                reason: reason,
                score: score,
                reviewed: reviewed,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                Value<int?> ticketId = const Value.absent(),
                Value<String?> opId = const Value.absent(),
                required String reason,
                required int score,
                Value<bool> reviewed = const Value.absent(),
              }) => FlagsCompanion.insert(
                id: id,
                type: type,
                ticketId: ticketId,
                opId: opId,
                reason: reason,
                score: score,
                reviewed: reviewed,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FlagsTable, Flag>(table),
                  $$FlagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ticketId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (ticketId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.ticketId,
                                referencedTable: $$FlagsTableReferences
                                    ._ticketIdTable(db),
                                referencedColumn: $$FlagsTableReferences
                                    ._ticketIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FlagsTableProcessedTableManager =
    ProcessedTableManager<
      _$EngineerDb,
      $FlagsTable,
      Flag,
      $$FlagsTableFilterComposer,
      $$FlagsTableOrderingComposer,
      $$FlagsTableAnnotationComposer,
      $$FlagsTableCreateCompanionBuilder,
      $$FlagsTableUpdateCompanionBuilder,
      (Flag, $$FlagsTableReferences),
      Flag,
      PrefetchHooks Function({bool ticketId})
    >;

class $EngineerDbManager {
  final _$EngineerDb _db;
  $EngineerDbManager(this._db);
  $$SiteTableTableManager get site => $$SiteTableTableManager(_db, _db.site);
  $$OperatorsTableTableManager get operators =>
      $$OperatorsTableTableManager(_db, _db.operators);
  $$TicketsTableTableManager get tickets =>
      $$TicketsTableTableManager(_db, _db.tickets);
  $$FailedScansTableTableManager get failedScans =>
      $$FailedScansTableTableManager(_db, _db.failedScans);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$AdminLogTableTableManager get adminLog =>
      $$AdminLogTableTableManager(_db, _db.adminLog);
  $$FeatureSwitchesTableTableManager get featureSwitches =>
      $$FeatureSwitchesTableTableManager(_db, _db.featureSwitches);
  $$LoadsTableTableManager get loads =>
      $$LoadsTableTableManager(_db, _db.loads);
  $$SensorDevicesTableTableManager get sensorDevices =>
      $$SensorDevicesTableTableManager(_db, _db.sensorDevices);
  $$TelemetryRowsTableTableManager get telemetryRows =>
      $$TelemetryRowsTableTableManager(_db, _db.telemetryRows);
  $$FlagsTableTableManager get flags =>
      $$FlagsTableTableManager(_db, _db.flags);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operator_db.dart';

// ignore_for_file: type=lint
class $MyProfileTable extends MyProfile
    with TableInfo<$MyProfileTable, MyProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MyProfileTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinFailuresMeta = const VerificationMeta(
    'pinFailures',
  );
  @override
  late final GeneratedColumn<int> pinFailures = GeneratedColumn<int>(
    'pin_failures',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _siteCodeMeta = const VerificationMeta(
    'siteCode',
  );
  @override
  late final GeneratedColumn<String> siteCode = GeneratedColumn<String>(
    'site_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _siteNameMeta = const VerificationMeta(
    'siteName',
  );
  @override
  late final GeneratedColumn<String> siteName = GeneratedColumn<String>(
    'site_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _siteLatMeta = const VerificationMeta(
    'siteLat',
  );
  @override
  late final GeneratedColumn<double> siteLat = GeneratedColumn<double>(
    'site_lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _siteLngMeta = const VerificationMeta(
    'siteLng',
  );
  @override
  late final GeneratedColumn<double> siteLng = GeneratedColumn<double>(
    'site_lng',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _siteRadiusMMeta = const VerificationMeta(
    'siteRadiusM',
  );
  @override
  late final GeneratedColumn<int> siteRadiusM = GeneratedColumn<int>(
    'site_radius_m',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clockOffsetSMeta = const VerificationMeta(
    'clockOffsetS',
  );
  @override
  late final GeneratedColumn<int> clockOffsetS = GeneratedColumn<int>(
    'clock_offset_s',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    opId,
    name,
    plate,
    publicKey,
    pinHash,
    pinFailures,
    siteCode,
    siteName,
    siteLat,
    siteLng,
    siteRadiusM,
    clockOffsetS,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'my_profile';
  @override
  VerificationContext validateIntegrity(
    Insertable<MyProfileData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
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
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    }
    if (data.containsKey('pin_failures')) {
      context.handle(
        _pinFailuresMeta,
        pinFailures.isAcceptableOrUnknown(
          data['pin_failures']!,
          _pinFailuresMeta,
        ),
      );
    }
    if (data.containsKey('site_code')) {
      context.handle(
        _siteCodeMeta,
        siteCode.isAcceptableOrUnknown(data['site_code']!, _siteCodeMeta),
      );
    }
    if (data.containsKey('site_name')) {
      context.handle(
        _siteNameMeta,
        siteName.isAcceptableOrUnknown(data['site_name']!, _siteNameMeta),
      );
    }
    if (data.containsKey('site_lat')) {
      context.handle(
        _siteLatMeta,
        siteLat.isAcceptableOrUnknown(data['site_lat']!, _siteLatMeta),
      );
    }
    if (data.containsKey('site_lng')) {
      context.handle(
        _siteLngMeta,
        siteLng.isAcceptableOrUnknown(data['site_lng']!, _siteLngMeta),
      );
    }
    if (data.containsKey('site_radius_m')) {
      context.handle(
        _siteRadiusMMeta,
        siteRadiusM.isAcceptableOrUnknown(
          data['site_radius_m']!,
          _siteRadiusMMeta,
        ),
      );
    }
    if (data.containsKey('clock_offset_s')) {
      context.handle(
        _clockOffsetSMeta,
        clockOffsetS.isAcceptableOrUnknown(
          data['clock_offset_s']!,
          _clockOffsetSMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MyProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MyProfileData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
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
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      ),
      pinFailures: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pin_failures'],
      )!,
      siteCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}site_code'],
      ),
      siteName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}site_name'],
      ),
      siteLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}site_lat'],
      ),
      siteLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}site_lng'],
      ),
      siteRadiusM: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}site_radius_m'],
      ),
      clockOffsetS: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}clock_offset_s'],
      )!,
    );
  }

  @override
  $MyProfileTable createAlias(String alias) {
    return $MyProfileTable(attachedDatabase, alias);
  }
}

class MyProfileData extends DataClass implements Insertable<MyProfileData> {
  final int id;
  final String opId;
  final String name;
  final String plate;
  final Uint8List publicKey;
  final String? pinHash;
  final int pinFailures;
  final String? siteCode;
  final String? siteName;
  final double? siteLat;
  final double? siteLng;
  final int? siteRadiusM;
  final int clockOffsetS;
  const MyProfileData({
    required this.id,
    required this.opId,
    required this.name,
    required this.plate,
    required this.publicKey,
    this.pinHash,
    required this.pinFailures,
    this.siteCode,
    this.siteName,
    this.siteLat,
    this.siteLng,
    this.siteRadiusM,
    required this.clockOffsetS,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['op_id'] = Variable<String>(opId);
    map['name'] = Variable<String>(name);
    map['plate'] = Variable<String>(plate);
    map['public_key'] = Variable<Uint8List>(publicKey);
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    map['pin_failures'] = Variable<int>(pinFailures);
    if (!nullToAbsent || siteCode != null) {
      map['site_code'] = Variable<String>(siteCode);
    }
    if (!nullToAbsent || siteName != null) {
      map['site_name'] = Variable<String>(siteName);
    }
    if (!nullToAbsent || siteLat != null) {
      map['site_lat'] = Variable<double>(siteLat);
    }
    if (!nullToAbsent || siteLng != null) {
      map['site_lng'] = Variable<double>(siteLng);
    }
    if (!nullToAbsent || siteRadiusM != null) {
      map['site_radius_m'] = Variable<int>(siteRadiusM);
    }
    map['clock_offset_s'] = Variable<int>(clockOffsetS);
    return map;
  }

  MyProfileCompanion toCompanion(bool nullToAbsent) {
    return MyProfileCompanion(
      id: Value(id),
      opId: Value(opId),
      name: Value(name),
      plate: Value(plate),
      publicKey: Value(publicKey),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
      pinFailures: Value(pinFailures),
      siteCode: siteCode == null && nullToAbsent
          ? const Value.absent()
          : Value(siteCode),
      siteName: siteName == null && nullToAbsent
          ? const Value.absent()
          : Value(siteName),
      siteLat: siteLat == null && nullToAbsent
          ? const Value.absent()
          : Value(siteLat),
      siteLng: siteLng == null && nullToAbsent
          ? const Value.absent()
          : Value(siteLng),
      siteRadiusM: siteRadiusM == null && nullToAbsent
          ? const Value.absent()
          : Value(siteRadiusM),
      clockOffsetS: Value(clockOffsetS),
    );
  }

  factory MyProfileData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MyProfileData(
      id: serializer.fromJson<int>(json['id']),
      opId: serializer.fromJson<String>(json['opId']),
      name: serializer.fromJson<String>(json['name']),
      plate: serializer.fromJson<String>(json['plate']),
      publicKey: serializer.fromJson<Uint8List>(json['publicKey']),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
      pinFailures: serializer.fromJson<int>(json['pinFailures']),
      siteCode: serializer.fromJson<String?>(json['siteCode']),
      siteName: serializer.fromJson<String?>(json['siteName']),
      siteLat: serializer.fromJson<double?>(json['siteLat']),
      siteLng: serializer.fromJson<double?>(json['siteLng']),
      siteRadiusM: serializer.fromJson<int?>(json['siteRadiusM']),
      clockOffsetS: serializer.fromJson<int>(json['clockOffsetS']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'opId': serializer.toJson<String>(opId),
      'name': serializer.toJson<String>(name),
      'plate': serializer.toJson<String>(plate),
      'publicKey': serializer.toJson<Uint8List>(publicKey),
      'pinHash': serializer.toJson<String?>(pinHash),
      'pinFailures': serializer.toJson<int>(pinFailures),
      'siteCode': serializer.toJson<String?>(siteCode),
      'siteName': serializer.toJson<String?>(siteName),
      'siteLat': serializer.toJson<double?>(siteLat),
      'siteLng': serializer.toJson<double?>(siteLng),
      'siteRadiusM': serializer.toJson<int?>(siteRadiusM),
      'clockOffsetS': serializer.toJson<int>(clockOffsetS),
    };
  }

  MyProfileData copyWith({
    int? id,
    String? opId,
    String? name,
    String? plate,
    Uint8List? publicKey,
    Value<String?> pinHash = const Value.absent(),
    int? pinFailures,
    Value<String?> siteCode = const Value.absent(),
    Value<String?> siteName = const Value.absent(),
    Value<double?> siteLat = const Value.absent(),
    Value<double?> siteLng = const Value.absent(),
    Value<int?> siteRadiusM = const Value.absent(),
    int? clockOffsetS,
  }) => MyProfileData(
    id: id ?? this.id,
    opId: opId ?? this.opId,
    name: name ?? this.name,
    plate: plate ?? this.plate,
    publicKey: publicKey ?? this.publicKey,
    pinHash: pinHash.present ? pinHash.value : this.pinHash,
    pinFailures: pinFailures ?? this.pinFailures,
    siteCode: siteCode.present ? siteCode.value : this.siteCode,
    siteName: siteName.present ? siteName.value : this.siteName,
    siteLat: siteLat.present ? siteLat.value : this.siteLat,
    siteLng: siteLng.present ? siteLng.value : this.siteLng,
    siteRadiusM: siteRadiusM.present ? siteRadiusM.value : this.siteRadiusM,
    clockOffsetS: clockOffsetS ?? this.clockOffsetS,
  );
  MyProfileData copyWithCompanion(MyProfileCompanion data) {
    return MyProfileData(
      id: data.id.present ? data.id.value : this.id,
      opId: data.opId.present ? data.opId.value : this.opId,
      name: data.name.present ? data.name.value : this.name,
      plate: data.plate.present ? data.plate.value : this.plate,
      publicKey: data.publicKey.present ? data.publicKey.value : this.publicKey,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      pinFailures: data.pinFailures.present
          ? data.pinFailures.value
          : this.pinFailures,
      siteCode: data.siteCode.present ? data.siteCode.value : this.siteCode,
      siteName: data.siteName.present ? data.siteName.value : this.siteName,
      siteLat: data.siteLat.present ? data.siteLat.value : this.siteLat,
      siteLng: data.siteLng.present ? data.siteLng.value : this.siteLng,
      siteRadiusM: data.siteRadiusM.present
          ? data.siteRadiusM.value
          : this.siteRadiusM,
      clockOffsetS: data.clockOffsetS.present
          ? data.clockOffsetS.value
          : this.clockOffsetS,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MyProfileData(')
          ..write('id: $id, ')
          ..write('opId: $opId, ')
          ..write('name: $name, ')
          ..write('plate: $plate, ')
          ..write('publicKey: $publicKey, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinFailures: $pinFailures, ')
          ..write('siteCode: $siteCode, ')
          ..write('siteName: $siteName, ')
          ..write('siteLat: $siteLat, ')
          ..write('siteLng: $siteLng, ')
          ..write('siteRadiusM: $siteRadiusM, ')
          ..write('clockOffsetS: $clockOffsetS')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    opId,
    name,
    plate,
    $driftBlobEquality.hash(publicKey),
    pinHash,
    pinFailures,
    siteCode,
    siteName,
    siteLat,
    siteLng,
    siteRadiusM,
    clockOffsetS,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MyProfileData &&
          other.id == this.id &&
          other.opId == this.opId &&
          other.name == this.name &&
          other.plate == this.plate &&
          $driftBlobEquality.equals(other.publicKey, this.publicKey) &&
          other.pinHash == this.pinHash &&
          other.pinFailures == this.pinFailures &&
          other.siteCode == this.siteCode &&
          other.siteName == this.siteName &&
          other.siteLat == this.siteLat &&
          other.siteLng == this.siteLng &&
          other.siteRadiusM == this.siteRadiusM &&
          other.clockOffsetS == this.clockOffsetS);
}

class MyProfileCompanion extends UpdateCompanion<MyProfileData> {
  final Value<int> id;
  final Value<String> opId;
  final Value<String> name;
  final Value<String> plate;
  final Value<Uint8List> publicKey;
  final Value<String?> pinHash;
  final Value<int> pinFailures;
  final Value<String?> siteCode;
  final Value<String?> siteName;
  final Value<double?> siteLat;
  final Value<double?> siteLng;
  final Value<int?> siteRadiusM;
  final Value<int> clockOffsetS;
  const MyProfileCompanion({
    this.id = const Value.absent(),
    this.opId = const Value.absent(),
    this.name = const Value.absent(),
    this.plate = const Value.absent(),
    this.publicKey = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinFailures = const Value.absent(),
    this.siteCode = const Value.absent(),
    this.siteName = const Value.absent(),
    this.siteLat = const Value.absent(),
    this.siteLng = const Value.absent(),
    this.siteRadiusM = const Value.absent(),
    this.clockOffsetS = const Value.absent(),
  });
  MyProfileCompanion.insert({
    this.id = const Value.absent(),
    required String opId,
    required String name,
    required String plate,
    required Uint8List publicKey,
    this.pinHash = const Value.absent(),
    this.pinFailures = const Value.absent(),
    this.siteCode = const Value.absent(),
    this.siteName = const Value.absent(),
    this.siteLat = const Value.absent(),
    this.siteLng = const Value.absent(),
    this.siteRadiusM = const Value.absent(),
    this.clockOffsetS = const Value.absent(),
  }) : opId = Value(opId),
       name = Value(name),
       plate = Value(plate),
       publicKey = Value(publicKey);
  static Insertable<MyProfileData> custom({
    Expression<int>? id,
    Expression<String>? opId,
    Expression<String>? name,
    Expression<String>? plate,
    Expression<Uint8List>? publicKey,
    Expression<String>? pinHash,
    Expression<int>? pinFailures,
    Expression<String>? siteCode,
    Expression<String>? siteName,
    Expression<double>? siteLat,
    Expression<double>? siteLng,
    Expression<int>? siteRadiusM,
    Expression<int>? clockOffsetS,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (opId != null) 'op_id': opId,
      if (name != null) 'name': name,
      if (plate != null) 'plate': plate,
      if (publicKey != null) 'public_key': publicKey,
      if (pinHash != null) 'pin_hash': pinHash,
      if (pinFailures != null) 'pin_failures': pinFailures,
      if (siteCode != null) 'site_code': siteCode,
      if (siteName != null) 'site_name': siteName,
      if (siteLat != null) 'site_lat': siteLat,
      if (siteLng != null) 'site_lng': siteLng,
      if (siteRadiusM != null) 'site_radius_m': siteRadiusM,
      if (clockOffsetS != null) 'clock_offset_s': clockOffsetS,
    });
  }

  MyProfileCompanion copyWith({
    Value<int>? id,
    Value<String>? opId,
    Value<String>? name,
    Value<String>? plate,
    Value<Uint8List>? publicKey,
    Value<String?>? pinHash,
    Value<int>? pinFailures,
    Value<String?>? siteCode,
    Value<String?>? siteName,
    Value<double?>? siteLat,
    Value<double?>? siteLng,
    Value<int?>? siteRadiusM,
    Value<int>? clockOffsetS,
  }) {
    return MyProfileCompanion(
      id: id ?? this.id,
      opId: opId ?? this.opId,
      name: name ?? this.name,
      plate: plate ?? this.plate,
      publicKey: publicKey ?? this.publicKey,
      pinHash: pinHash ?? this.pinHash,
      pinFailures: pinFailures ?? this.pinFailures,
      siteCode: siteCode ?? this.siteCode,
      siteName: siteName ?? this.siteName,
      siteLat: siteLat ?? this.siteLat,
      siteLng: siteLng ?? this.siteLng,
      siteRadiusM: siteRadiusM ?? this.siteRadiusM,
      clockOffsetS: clockOffsetS ?? this.clockOffsetS,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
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
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (pinFailures.present) {
      map['pin_failures'] = Variable<int>(pinFailures.value);
    }
    if (siteCode.present) {
      map['site_code'] = Variable<String>(siteCode.value);
    }
    if (siteName.present) {
      map['site_name'] = Variable<String>(siteName.value);
    }
    if (siteLat.present) {
      map['site_lat'] = Variable<double>(siteLat.value);
    }
    if (siteLng.present) {
      map['site_lng'] = Variable<double>(siteLng.value);
    }
    if (siteRadiusM.present) {
      map['site_radius_m'] = Variable<int>(siteRadiusM.value);
    }
    if (clockOffsetS.present) {
      map['clock_offset_s'] = Variable<int>(clockOffsetS.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MyProfileCompanion(')
          ..write('id: $id, ')
          ..write('opId: $opId, ')
          ..write('name: $name, ')
          ..write('plate: $plate, ')
          ..write('publicKey: $publicKey, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinFailures: $pinFailures, ')
          ..write('siteCode: $siteCode, ')
          ..write('siteName: $siteName, ')
          ..write('siteLat: $siteLat, ')
          ..write('siteLng: $siteLng, ')
          ..write('siteRadiusM: $siteRadiusM, ')
          ..write('clockOffsetS: $clockOffsetS')
          ..write(')'))
        .toString();
  }
}

class $SiteKeysTable extends SiteKeys with TableInfo<$SiteKeysTable, SiteKey> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SiteKeysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _siteCodeMeta = const VerificationMeta(
    'siteCode',
  );
  @override
  late final GeneratedColumn<String> siteCode = GeneratedColumn<String>(
    'site_code',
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
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [siteCode, publicKey, addedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'site_keys';
  @override
  VerificationContext validateIntegrity(
    Insertable<SiteKey> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('site_code')) {
      context.handle(
        _siteCodeMeta,
        siteCode.isAcceptableOrUnknown(data['site_code']!, _siteCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_siteCodeMeta);
    }
    if (data.containsKey('public_key')) {
      context.handle(
        _publicKeyMeta,
        publicKey.isAcceptableOrUnknown(data['public_key']!, _publicKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_publicKeyMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {siteCode, publicKey};
  @override
  SiteKey map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SiteKey(
      siteCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}site_code'],
      )!,
      publicKey: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}public_key'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $SiteKeysTable createAlias(String alias) {
    return $SiteKeysTable(attachedDatabase, alias);
  }
}

class SiteKey extends DataClass implements Insertable<SiteKey> {
  final String siteCode;
  final Uint8List publicKey;
  final DateTime addedAt;
  const SiteKey({
    required this.siteCode,
    required this.publicKey,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['site_code'] = Variable<String>(siteCode);
    map['public_key'] = Variable<Uint8List>(publicKey);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  SiteKeysCompanion toCompanion(bool nullToAbsent) {
    return SiteKeysCompanion(
      siteCode: Value(siteCode),
      publicKey: Value(publicKey),
      addedAt: Value(addedAt),
    );
  }

  factory SiteKey.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SiteKey(
      siteCode: serializer.fromJson<String>(json['siteCode']),
      publicKey: serializer.fromJson<Uint8List>(json['publicKey']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'siteCode': serializer.toJson<String>(siteCode),
      'publicKey': serializer.toJson<Uint8List>(publicKey),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  SiteKey copyWith({
    String? siteCode,
    Uint8List? publicKey,
    DateTime? addedAt,
  }) => SiteKey(
    siteCode: siteCode ?? this.siteCode,
    publicKey: publicKey ?? this.publicKey,
    addedAt: addedAt ?? this.addedAt,
  );
  SiteKey copyWithCompanion(SiteKeysCompanion data) {
    return SiteKey(
      siteCode: data.siteCode.present ? data.siteCode.value : this.siteCode,
      publicKey: data.publicKey.present ? data.publicKey.value : this.publicKey,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SiteKey(')
          ..write('siteCode: $siteCode, ')
          ..write('publicKey: $publicKey, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(siteCode, $driftBlobEquality.hash(publicKey), addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SiteKey &&
          other.siteCode == this.siteCode &&
          $driftBlobEquality.equals(other.publicKey, this.publicKey) &&
          other.addedAt == this.addedAt);
}

class SiteKeysCompanion extends UpdateCompanion<SiteKey> {
  final Value<String> siteCode;
  final Value<Uint8List> publicKey;
  final Value<DateTime> addedAt;
  final Value<int> rowid;
  const SiteKeysCompanion({
    this.siteCode = const Value.absent(),
    this.publicKey = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SiteKeysCompanion.insert({
    required String siteCode,
    required Uint8List publicKey,
    required DateTime addedAt,
    this.rowid = const Value.absent(),
  }) : siteCode = Value(siteCode),
       publicKey = Value(publicKey),
       addedAt = Value(addedAt);
  static Insertable<SiteKey> custom({
    Expression<String>? siteCode,
    Expression<Uint8List>? publicKey,
    Expression<DateTime>? addedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (siteCode != null) 'site_code': siteCode,
      if (publicKey != null) 'public_key': publicKey,
      if (addedAt != null) 'added_at': addedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SiteKeysCompanion copyWith({
    Value<String>? siteCode,
    Value<Uint8List>? publicKey,
    Value<DateTime>? addedAt,
    Value<int>? rowid,
  }) {
    return SiteKeysCompanion(
      siteCode: siteCode ?? this.siteCode,
      publicKey: publicKey ?? this.publicKey,
      addedAt: addedAt ?? this.addedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (siteCode.present) {
      map['site_code'] = Variable<String>(siteCode.value);
    }
    if (publicKey.present) {
      map['public_key'] = Variable<Uint8List>(publicKey.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SiteKeysCompanion(')
          ..write('siteCode: $siteCode, ')
          ..write('publicKey: $publicKey, ')
          ..write('addedAt: $addedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MyTripsTable extends MyTrips with TableInfo<$MyTripsTable, MyTrip> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MyTripsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _qrAtMeta = const VerificationMeta('qrAt');
  @override
  late final GeneratedColumn<DateTime> qrAt = GeneratedColumn<DateTime>(
    'qr_at',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ticketNoMeta = const VerificationMeta(
    'ticketNo',
  );
  @override
  late final GeneratedColumn<String> ticketNo = GeneratedColumn<String>(
    'ticket_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exitAtMeta = const VerificationMeta('exitAt');
  @override
  late final GeneratedColumn<DateTime> exitAt = GeneratedColumn<DateTime>(
    'exit_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawReceiptMeta = const VerificationMeta(
    'rawReceipt',
  );
  @override
  late final GeneratedColumn<String> rawReceipt = GeneratedColumn<String>(
    'raw_receipt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    qrAt,
    nonce,
    lat,
    lng,
    ticketNo,
    exitAt,
    rawReceipt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'my_trips';
  @override
  VerificationContext validateIntegrity(
    Insertable<MyTrip> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('qr_at')) {
      context.handle(
        _qrAtMeta,
        qrAt.isAcceptableOrUnknown(data['qr_at']!, _qrAtMeta),
      );
    } else if (isInserting) {
      context.missing(_qrAtMeta);
    }
    if (data.containsKey('nonce')) {
      context.handle(
        _nonceMeta,
        nonce.isAcceptableOrUnknown(data['nonce']!, _nonceMeta),
      );
    } else if (isInserting) {
      context.missing(_nonceMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    }
    if (data.containsKey('ticket_no')) {
      context.handle(
        _ticketNoMeta,
        ticketNo.isAcceptableOrUnknown(data['ticket_no']!, _ticketNoMeta),
      );
    }
    if (data.containsKey('exit_at')) {
      context.handle(
        _exitAtMeta,
        exitAt.isAcceptableOrUnknown(data['exit_at']!, _exitAtMeta),
      );
    }
    if (data.containsKey('raw_receipt')) {
      context.handle(
        _rawReceiptMeta,
        rawReceipt.isAcceptableOrUnknown(data['raw_receipt']!, _rawReceiptMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MyTrip map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MyTrip(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      qrAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}qr_at'],
      )!,
      nonce: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nonce'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      ),
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      ),
      ticketNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ticket_no'],
      ),
      exitAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}exit_at'],
      ),
      rawReceipt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_receipt'],
      ),
    );
  }

  @override
  $MyTripsTable createAlias(String alias) {
    return $MyTripsTable(attachedDatabase, alias);
  }
}

class MyTrip extends DataClass implements Insertable<MyTrip> {
  final int id;
  final DateTime qrAt;
  final String nonce;
  final double? lat;
  final double? lng;
  final String? ticketNo;
  final DateTime? exitAt;
  final String? rawReceipt;
  const MyTrip({
    required this.id,
    required this.qrAt,
    required this.nonce,
    this.lat,
    this.lng,
    this.ticketNo,
    this.exitAt,
    this.rawReceipt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['qr_at'] = Variable<DateTime>(qrAt);
    map['nonce'] = Variable<String>(nonce);
    if (!nullToAbsent || lat != null) {
      map['lat'] = Variable<double>(lat);
    }
    if (!nullToAbsent || lng != null) {
      map['lng'] = Variable<double>(lng);
    }
    if (!nullToAbsent || ticketNo != null) {
      map['ticket_no'] = Variable<String>(ticketNo);
    }
    if (!nullToAbsent || exitAt != null) {
      map['exit_at'] = Variable<DateTime>(exitAt);
    }
    if (!nullToAbsent || rawReceipt != null) {
      map['raw_receipt'] = Variable<String>(rawReceipt);
    }
    return map;
  }

  MyTripsCompanion toCompanion(bool nullToAbsent) {
    return MyTripsCompanion(
      id: Value(id),
      qrAt: Value(qrAt),
      nonce: Value(nonce),
      lat: lat == null && nullToAbsent ? const Value.absent() : Value(lat),
      lng: lng == null && nullToAbsent ? const Value.absent() : Value(lng),
      ticketNo: ticketNo == null && nullToAbsent
          ? const Value.absent()
          : Value(ticketNo),
      exitAt: exitAt == null && nullToAbsent
          ? const Value.absent()
          : Value(exitAt),
      rawReceipt: rawReceipt == null && nullToAbsent
          ? const Value.absent()
          : Value(rawReceipt),
    );
  }

  factory MyTrip.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MyTrip(
      id: serializer.fromJson<int>(json['id']),
      qrAt: serializer.fromJson<DateTime>(json['qrAt']),
      nonce: serializer.fromJson<String>(json['nonce']),
      lat: serializer.fromJson<double?>(json['lat']),
      lng: serializer.fromJson<double?>(json['lng']),
      ticketNo: serializer.fromJson<String?>(json['ticketNo']),
      exitAt: serializer.fromJson<DateTime?>(json['exitAt']),
      rawReceipt: serializer.fromJson<String?>(json['rawReceipt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'qrAt': serializer.toJson<DateTime>(qrAt),
      'nonce': serializer.toJson<String>(nonce),
      'lat': serializer.toJson<double?>(lat),
      'lng': serializer.toJson<double?>(lng),
      'ticketNo': serializer.toJson<String?>(ticketNo),
      'exitAt': serializer.toJson<DateTime?>(exitAt),
      'rawReceipt': serializer.toJson<String?>(rawReceipt),
    };
  }

  MyTrip copyWith({
    int? id,
    DateTime? qrAt,
    String? nonce,
    Value<double?> lat = const Value.absent(),
    Value<double?> lng = const Value.absent(),
    Value<String?> ticketNo = const Value.absent(),
    Value<DateTime?> exitAt = const Value.absent(),
    Value<String?> rawReceipt = const Value.absent(),
  }) => MyTrip(
    id: id ?? this.id,
    qrAt: qrAt ?? this.qrAt,
    nonce: nonce ?? this.nonce,
    lat: lat.present ? lat.value : this.lat,
    lng: lng.present ? lng.value : this.lng,
    ticketNo: ticketNo.present ? ticketNo.value : this.ticketNo,
    exitAt: exitAt.present ? exitAt.value : this.exitAt,
    rawReceipt: rawReceipt.present ? rawReceipt.value : this.rawReceipt,
  );
  MyTrip copyWithCompanion(MyTripsCompanion data) {
    return MyTrip(
      id: data.id.present ? data.id.value : this.id,
      qrAt: data.qrAt.present ? data.qrAt.value : this.qrAt,
      nonce: data.nonce.present ? data.nonce.value : this.nonce,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      ticketNo: data.ticketNo.present ? data.ticketNo.value : this.ticketNo,
      exitAt: data.exitAt.present ? data.exitAt.value : this.exitAt,
      rawReceipt: data.rawReceipt.present
          ? data.rawReceipt.value
          : this.rawReceipt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MyTrip(')
          ..write('id: $id, ')
          ..write('qrAt: $qrAt, ')
          ..write('nonce: $nonce, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('ticketNo: $ticketNo, ')
          ..write('exitAt: $exitAt, ')
          ..write('rawReceipt: $rawReceipt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, qrAt, nonce, lat, lng, ticketNo, exitAt, rawReceipt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MyTrip &&
          other.id == this.id &&
          other.qrAt == this.qrAt &&
          other.nonce == this.nonce &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.ticketNo == this.ticketNo &&
          other.exitAt == this.exitAt &&
          other.rawReceipt == this.rawReceipt);
}

class MyTripsCompanion extends UpdateCompanion<MyTrip> {
  final Value<int> id;
  final Value<DateTime> qrAt;
  final Value<String> nonce;
  final Value<double?> lat;
  final Value<double?> lng;
  final Value<String?> ticketNo;
  final Value<DateTime?> exitAt;
  final Value<String?> rawReceipt;
  const MyTripsCompanion({
    this.id = const Value.absent(),
    this.qrAt = const Value.absent(),
    this.nonce = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.ticketNo = const Value.absent(),
    this.exitAt = const Value.absent(),
    this.rawReceipt = const Value.absent(),
  });
  MyTripsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime qrAt,
    required String nonce,
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.ticketNo = const Value.absent(),
    this.exitAt = const Value.absent(),
    this.rawReceipt = const Value.absent(),
  }) : qrAt = Value(qrAt),
       nonce = Value(nonce);
  static Insertable<MyTrip> custom({
    Expression<int>? id,
    Expression<DateTime>? qrAt,
    Expression<String>? nonce,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<String>? ticketNo,
    Expression<DateTime>? exitAt,
    Expression<String>? rawReceipt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (qrAt != null) 'qr_at': qrAt,
      if (nonce != null) 'nonce': nonce,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (ticketNo != null) 'ticket_no': ticketNo,
      if (exitAt != null) 'exit_at': exitAt,
      if (rawReceipt != null) 'raw_receipt': rawReceipt,
    });
  }

  MyTripsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? qrAt,
    Value<String>? nonce,
    Value<double?>? lat,
    Value<double?>? lng,
    Value<String?>? ticketNo,
    Value<DateTime?>? exitAt,
    Value<String?>? rawReceipt,
  }) {
    return MyTripsCompanion(
      id: id ?? this.id,
      qrAt: qrAt ?? this.qrAt,
      nonce: nonce ?? this.nonce,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      ticketNo: ticketNo ?? this.ticketNo,
      exitAt: exitAt ?? this.exitAt,
      rawReceipt: rawReceipt ?? this.rawReceipt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (qrAt.present) {
      map['qr_at'] = Variable<DateTime>(qrAt.value);
    }
    if (nonce.present) {
      map['nonce'] = Variable<String>(nonce.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (ticketNo.present) {
      map['ticket_no'] = Variable<String>(ticketNo.value);
    }
    if (exitAt.present) {
      map['exit_at'] = Variable<DateTime>(exitAt.value);
    }
    if (rawReceipt.present) {
      map['raw_receipt'] = Variable<String>(rawReceipt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MyTripsCompanion(')
          ..write('id: $id, ')
          ..write('qrAt: $qrAt, ')
          ..write('nonce: $nonce, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('ticketNo: $ticketNo, ')
          ..write('exitAt: $exitAt, ')
          ..write('rawReceipt: $rawReceipt')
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

abstract class _$OperatorDb extends GeneratedDatabase {
  _$OperatorDb(QueryExecutor e) : super(e);
  $OperatorDbManager get managers => $OperatorDbManager(this);
  late final $MyProfileTable myProfile = $MyProfileTable(this);
  late final $SiteKeysTable siteKeys = $SiteKeysTable(this);
  late final $MyTripsTable myTrips = $MyTripsTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    myProfile,
    siteKeys,
    myTrips,
    settings,
  ];
}

typedef $$MyProfileTableCreateCompanionBuilder =
    MyProfileCompanion Function({
      Value<int> id,
      required String opId,
      required String name,
      required String plate,
      required Uint8List publicKey,
      Value<String?> pinHash,
      Value<int> pinFailures,
      Value<String?> siteCode,
      Value<String?> siteName,
      Value<double?> siteLat,
      Value<double?> siteLng,
      Value<int?> siteRadiusM,
      Value<int> clockOffsetS,
    });
typedef $$MyProfileTableUpdateCompanionBuilder =
    MyProfileCompanion Function({
      Value<int> id,
      Value<String> opId,
      Value<String> name,
      Value<String> plate,
      Value<Uint8List> publicKey,
      Value<String?> pinHash,
      Value<int> pinFailures,
      Value<String?> siteCode,
      Value<String?> siteName,
      Value<double?> siteLat,
      Value<double?> siteLng,
      Value<int?> siteRadiusM,
      Value<int> clockOffsetS,
    });

class $$MyProfileTableFilterComposer
    extends Composer<_$OperatorDb, $MyProfileTable> {
  $$MyProfileTableFilterComposer({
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

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pinFailures => $composableBuilder(
    column: $table.pinFailures,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get siteCode => $composableBuilder(
    column: $table.siteCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get siteName => $composableBuilder(
    column: $table.siteName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get siteLat => $composableBuilder(
    column: $table.siteLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get siteLng => $composableBuilder(
    column: $table.siteLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get siteRadiusM => $composableBuilder(
    column: $table.siteRadiusM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get clockOffsetS => $composableBuilder(
    column: $table.clockOffsetS,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MyProfileTableOrderingComposer
    extends Composer<_$OperatorDb, $MyProfileTable> {
  $$MyProfileTableOrderingComposer({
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

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pinFailures => $composableBuilder(
    column: $table.pinFailures,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get siteCode => $composableBuilder(
    column: $table.siteCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get siteName => $composableBuilder(
    column: $table.siteName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get siteLat => $composableBuilder(
    column: $table.siteLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get siteLng => $composableBuilder(
    column: $table.siteLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get siteRadiusM => $composableBuilder(
    column: $table.siteRadiusM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get clockOffsetS => $composableBuilder(
    column: $table.clockOffsetS,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MyProfileTableAnnotationComposer
    extends Composer<_$OperatorDb, $MyProfileTable> {
  $$MyProfileTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get opId =>
      $composableBuilder(column: $table.opId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get plate =>
      $composableBuilder(column: $table.plate, builder: (column) => column);

  GeneratedColumn<Uint8List> get publicKey =>
      $composableBuilder(column: $table.publicKey, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<int> get pinFailures => $composableBuilder(
    column: $table.pinFailures,
    builder: (column) => column,
  );

  GeneratedColumn<String> get siteCode =>
      $composableBuilder(column: $table.siteCode, builder: (column) => column);

  GeneratedColumn<String> get siteName =>
      $composableBuilder(column: $table.siteName, builder: (column) => column);

  GeneratedColumn<double> get siteLat =>
      $composableBuilder(column: $table.siteLat, builder: (column) => column);

  GeneratedColumn<double> get siteLng =>
      $composableBuilder(column: $table.siteLng, builder: (column) => column);

  GeneratedColumn<int> get siteRadiusM => $composableBuilder(
    column: $table.siteRadiusM,
    builder: (column) => column,
  );

  GeneratedColumn<int> get clockOffsetS => $composableBuilder(
    column: $table.clockOffsetS,
    builder: (column) => column,
  );
}

class $$MyProfileTableTableManager
    extends
        RootTableManager<
          _$OperatorDb,
          $MyProfileTable,
          MyProfileData,
          $$MyProfileTableFilterComposer,
          $$MyProfileTableOrderingComposer,
          $$MyProfileTableAnnotationComposer,
          $$MyProfileTableCreateCompanionBuilder,
          $$MyProfileTableUpdateCompanionBuilder,
          (
            MyProfileData,
            BaseReferences<_$OperatorDb, $MyProfileTable, MyProfileData>,
          ),
          MyProfileData,
          PrefetchHooks Function()
        > {
  $$MyProfileTableTableManager(_$OperatorDb db, $MyProfileTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MyProfileTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MyProfileTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MyProfileTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> opId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> plate = const Value.absent(),
                Value<Uint8List> publicKey = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<int> pinFailures = const Value.absent(),
                Value<String?> siteCode = const Value.absent(),
                Value<String?> siteName = const Value.absent(),
                Value<double?> siteLat = const Value.absent(),
                Value<double?> siteLng = const Value.absent(),
                Value<int?> siteRadiusM = const Value.absent(),
                Value<int> clockOffsetS = const Value.absent(),
              }) => MyProfileCompanion(
                id: id,
                opId: opId,
                name: name,
                plate: plate,
                publicKey: publicKey,
                pinHash: pinHash,
                pinFailures: pinFailures,
                siteCode: siteCode,
                siteName: siteName,
                siteLat: siteLat,
                siteLng: siteLng,
                siteRadiusM: siteRadiusM,
                clockOffsetS: clockOffsetS,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String opId,
                required String name,
                required String plate,
                required Uint8List publicKey,
                Value<String?> pinHash = const Value.absent(),
                Value<int> pinFailures = const Value.absent(),
                Value<String?> siteCode = const Value.absent(),
                Value<String?> siteName = const Value.absent(),
                Value<double?> siteLat = const Value.absent(),
                Value<double?> siteLng = const Value.absent(),
                Value<int?> siteRadiusM = const Value.absent(),
                Value<int> clockOffsetS = const Value.absent(),
              }) => MyProfileCompanion.insert(
                id: id,
                opId: opId,
                name: name,
                plate: plate,
                publicKey: publicKey,
                pinHash: pinHash,
                pinFailures: pinFailures,
                siteCode: siteCode,
                siteName: siteName,
                siteLat: siteLat,
                siteLng: siteLng,
                siteRadiusM: siteRadiusM,
                clockOffsetS: clockOffsetS,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MyProfileTable, MyProfileData>(table),
                  BaseReferences<_$OperatorDb, $MyProfileTable, MyProfileData>(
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

typedef $$MyProfileTableProcessedTableManager =
    ProcessedTableManager<
      _$OperatorDb,
      $MyProfileTable,
      MyProfileData,
      $$MyProfileTableFilterComposer,
      $$MyProfileTableOrderingComposer,
      $$MyProfileTableAnnotationComposer,
      $$MyProfileTableCreateCompanionBuilder,
      $$MyProfileTableUpdateCompanionBuilder,
      (
        MyProfileData,
        BaseReferences<_$OperatorDb, $MyProfileTable, MyProfileData>,
      ),
      MyProfileData,
      PrefetchHooks Function()
    >;
typedef $$SiteKeysTableCreateCompanionBuilder =
    SiteKeysCompanion Function({
      required String siteCode,
      required Uint8List publicKey,
      required DateTime addedAt,
      Value<int> rowid,
    });
typedef $$SiteKeysTableUpdateCompanionBuilder =
    SiteKeysCompanion Function({
      Value<String> siteCode,
      Value<Uint8List> publicKey,
      Value<DateTime> addedAt,
      Value<int> rowid,
    });

class $$SiteKeysTableFilterComposer
    extends Composer<_$OperatorDb, $SiteKeysTable> {
  $$SiteKeysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get siteCode => $composableBuilder(
    column: $table.siteCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get publicKey => $composableBuilder(
    column: $table.publicKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SiteKeysTableOrderingComposer
    extends Composer<_$OperatorDb, $SiteKeysTable> {
  $$SiteKeysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get siteCode => $composableBuilder(
    column: $table.siteCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get publicKey => $composableBuilder(
    column: $table.publicKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SiteKeysTableAnnotationComposer
    extends Composer<_$OperatorDb, $SiteKeysTable> {
  $$SiteKeysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get siteCode =>
      $composableBuilder(column: $table.siteCode, builder: (column) => column);

  GeneratedColumn<Uint8List> get publicKey =>
      $composableBuilder(column: $table.publicKey, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);
}

class $$SiteKeysTableTableManager
    extends
        RootTableManager<
          _$OperatorDb,
          $SiteKeysTable,
          SiteKey,
          $$SiteKeysTableFilterComposer,
          $$SiteKeysTableOrderingComposer,
          $$SiteKeysTableAnnotationComposer,
          $$SiteKeysTableCreateCompanionBuilder,
          $$SiteKeysTableUpdateCompanionBuilder,
          (SiteKey, BaseReferences<_$OperatorDb, $SiteKeysTable, SiteKey>),
          SiteKey,
          PrefetchHooks Function()
        > {
  $$SiteKeysTableTableManager(_$OperatorDb db, $SiteKeysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SiteKeysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SiteKeysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SiteKeysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> siteCode = const Value.absent(),
                Value<Uint8List> publicKey = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SiteKeysCompanion(
                siteCode: siteCode,
                publicKey: publicKey,
                addedAt: addedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String siteCode,
                required Uint8List publicKey,
                required DateTime addedAt,
                Value<int> rowid = const Value.absent(),
              }) => SiteKeysCompanion.insert(
                siteCode: siteCode,
                publicKey: publicKey,
                addedAt: addedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SiteKeysTable, SiteKey>(table),
                  BaseReferences<_$OperatorDb, $SiteKeysTable, SiteKey>(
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

typedef $$SiteKeysTableProcessedTableManager =
    ProcessedTableManager<
      _$OperatorDb,
      $SiteKeysTable,
      SiteKey,
      $$SiteKeysTableFilterComposer,
      $$SiteKeysTableOrderingComposer,
      $$SiteKeysTableAnnotationComposer,
      $$SiteKeysTableCreateCompanionBuilder,
      $$SiteKeysTableUpdateCompanionBuilder,
      (SiteKey, BaseReferences<_$OperatorDb, $SiteKeysTable, SiteKey>),
      SiteKey,
      PrefetchHooks Function()
    >;
typedef $$MyTripsTableCreateCompanionBuilder =
    MyTripsCompanion Function({
      Value<int> id,
      required DateTime qrAt,
      required String nonce,
      Value<double?> lat,
      Value<double?> lng,
      Value<String?> ticketNo,
      Value<DateTime?> exitAt,
      Value<String?> rawReceipt,
    });
typedef $$MyTripsTableUpdateCompanionBuilder =
    MyTripsCompanion Function({
      Value<int> id,
      Value<DateTime> qrAt,
      Value<String> nonce,
      Value<double?> lat,
      Value<double?> lng,
      Value<String?> ticketNo,
      Value<DateTime?> exitAt,
      Value<String?> rawReceipt,
    });

class $$MyTripsTableFilterComposer
    extends Composer<_$OperatorDb, $MyTripsTable> {
  $$MyTripsTableFilterComposer({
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

  ColumnFilters<DateTime> get qrAt => $composableBuilder(
    column: $table.qrAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nonce => $composableBuilder(
    column: $table.nonce,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ticketNo => $composableBuilder(
    column: $table.ticketNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get exitAt => $composableBuilder(
    column: $table.exitAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawReceipt => $composableBuilder(
    column: $table.rawReceipt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MyTripsTableOrderingComposer
    extends Composer<_$OperatorDb, $MyTripsTable> {
  $$MyTripsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get qrAt => $composableBuilder(
    column: $table.qrAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nonce => $composableBuilder(
    column: $table.nonce,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ticketNo => $composableBuilder(
    column: $table.ticketNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get exitAt => $composableBuilder(
    column: $table.exitAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawReceipt => $composableBuilder(
    column: $table.rawReceipt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MyTripsTableAnnotationComposer
    extends Composer<_$OperatorDb, $MyTripsTable> {
  $$MyTripsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get qrAt =>
      $composableBuilder(column: $table.qrAt, builder: (column) => column);

  GeneratedColumn<String> get nonce =>
      $composableBuilder(column: $table.nonce, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<String> get ticketNo =>
      $composableBuilder(column: $table.ticketNo, builder: (column) => column);

  GeneratedColumn<DateTime> get exitAt =>
      $composableBuilder(column: $table.exitAt, builder: (column) => column);

  GeneratedColumn<String> get rawReceipt => $composableBuilder(
    column: $table.rawReceipt,
    builder: (column) => column,
  );
}

class $$MyTripsTableTableManager
    extends
        RootTableManager<
          _$OperatorDb,
          $MyTripsTable,
          MyTrip,
          $$MyTripsTableFilterComposer,
          $$MyTripsTableOrderingComposer,
          $$MyTripsTableAnnotationComposer,
          $$MyTripsTableCreateCompanionBuilder,
          $$MyTripsTableUpdateCompanionBuilder,
          (MyTrip, BaseReferences<_$OperatorDb, $MyTripsTable, MyTrip>),
          MyTrip,
          PrefetchHooks Function()
        > {
  $$MyTripsTableTableManager(_$OperatorDb db, $MyTripsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MyTripsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MyTripsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MyTripsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> qrAt = const Value.absent(),
                Value<String> nonce = const Value.absent(),
                Value<double?> lat = const Value.absent(),
                Value<double?> lng = const Value.absent(),
                Value<String?> ticketNo = const Value.absent(),
                Value<DateTime?> exitAt = const Value.absent(),
                Value<String?> rawReceipt = const Value.absent(),
              }) => MyTripsCompanion(
                id: id,
                qrAt: qrAt,
                nonce: nonce,
                lat: lat,
                lng: lng,
                ticketNo: ticketNo,
                exitAt: exitAt,
                rawReceipt: rawReceipt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime qrAt,
                required String nonce,
                Value<double?> lat = const Value.absent(),
                Value<double?> lng = const Value.absent(),
                Value<String?> ticketNo = const Value.absent(),
                Value<DateTime?> exitAt = const Value.absent(),
                Value<String?> rawReceipt = const Value.absent(),
              }) => MyTripsCompanion.insert(
                id: id,
                qrAt: qrAt,
                nonce: nonce,
                lat: lat,
                lng: lng,
                ticketNo: ticketNo,
                exitAt: exitAt,
                rawReceipt: rawReceipt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MyTripsTable, MyTrip>(table),
                  BaseReferences<_$OperatorDb, $MyTripsTable, MyTrip>(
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

typedef $$MyTripsTableProcessedTableManager =
    ProcessedTableManager<
      _$OperatorDb,
      $MyTripsTable,
      MyTrip,
      $$MyTripsTableFilterComposer,
      $$MyTripsTableOrderingComposer,
      $$MyTripsTableAnnotationComposer,
      $$MyTripsTableCreateCompanionBuilder,
      $$MyTripsTableUpdateCompanionBuilder,
      (MyTrip, BaseReferences<_$OperatorDb, $MyTripsTable, MyTrip>),
      MyTrip,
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
    extends Composer<_$OperatorDb, $SettingsTable> {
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
    extends Composer<_$OperatorDb, $SettingsTable> {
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
    extends Composer<_$OperatorDb, $SettingsTable> {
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
          _$OperatorDb,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$OperatorDb, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$OperatorDb db, $SettingsTable table)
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
                  BaseReferences<_$OperatorDb, $SettingsTable, Setting>(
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
      _$OperatorDb,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$OperatorDb, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;

class $OperatorDbManager {
  final _$OperatorDb _db;
  $OperatorDbManager(this._db);
  $$MyProfileTableTableManager get myProfile =>
      $$MyProfileTableTableManager(_db, _db.myProfile);
  $$SiteKeysTableTableManager get siteKeys =>
      $$SiteKeysTableTableManager(_db, _db.siteKeys);
  $$MyTripsTableTableManager get myTrips =>
      $$MyTripsTableTableManager(_db, _db.myTrips);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}

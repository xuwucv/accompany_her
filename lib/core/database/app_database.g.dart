// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PetsTable extends Pets with TableInfo<$PetsTable, PetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _speciesKeyMeta = const VerificationMeta(
    'speciesKey',
  );
  @override
  late final GeneratedColumn<String> speciesKey = GeneratedColumn<String>(
    'species_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ageLabelMeta = const VerificationMeta(
    'ageLabel',
  );
  @override
  late final GeneratedColumn<String> ageLabel = GeneratedColumn<String>(
    'age_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthMonthMeta = const VerificationMeta(
    'birthMonth',
  );
  @override
  late final GeneratedColumn<DateTime> birthMonth = GeneratedColumn<DateTime>(
    'birth_month',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextCareLabelMeta = const VerificationMeta(
    'nextCareLabel',
  );
  @override
  late final GeneratedColumn<String> nextCareLabel = GeneratedColumn<String>(
    'next_care_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarKeyMeta = const VerificationMeta(
    'avatarKey',
  );
  @override
  late final GeneratedColumn<String> avatarKey = GeneratedColumn<String>(
    'avatar_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarBytesMeta = const VerificationMeta(
    'avatarBytes',
  );
  @override
  late final GeneratedColumn<Uint8List> avatarBytes =
      GeneratedColumn<Uint8List>(
        'avatar_bytes',
        aliasedName,
        true,
        type: DriftSqlType.blob,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    speciesKey,
    kind,
    ageLabel,
    birthMonth,
    nextCareLabel,
    avatarKey,
    avatarBytes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pets';
  @override
  VerificationContext validateIntegrity(
    Insertable<PetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('species_key')) {
      context.handle(
        _speciesKeyMeta,
        speciesKey.isAcceptableOrUnknown(data['species_key']!, _speciesKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesKeyMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('age_label')) {
      context.handle(
        _ageLabelMeta,
        ageLabel.isAcceptableOrUnknown(data['age_label']!, _ageLabelMeta),
      );
    } else if (isInserting) {
      context.missing(_ageLabelMeta);
    }
    if (data.containsKey('birth_month')) {
      context.handle(
        _birthMonthMeta,
        birthMonth.isAcceptableOrUnknown(data['birth_month']!, _birthMonthMeta),
      );
    }
    if (data.containsKey('next_care_label')) {
      context.handle(
        _nextCareLabelMeta,
        nextCareLabel.isAcceptableOrUnknown(
          data['next_care_label']!,
          _nextCareLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextCareLabelMeta);
    }
    if (data.containsKey('avatar_key')) {
      context.handle(
        _avatarKeyMeta,
        avatarKey.isAcceptableOrUnknown(data['avatar_key']!, _avatarKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_avatarKeyMeta);
    }
    if (data.containsKey('avatar_bytes')) {
      context.handle(
        _avatarBytesMeta,
        avatarBytes.isAcceptableOrUnknown(
          data['avatar_bytes']!,
          _avatarBytesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      speciesKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_key'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      ageLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}age_label'],
      )!,
      birthMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_month'],
      ),
      nextCareLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_care_label'],
      )!,
      avatarKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_key'],
      )!,
      avatarBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}avatar_bytes'],
      ),
    );
  }

  @override
  $PetsTable createAlias(String alias) {
    return $PetsTable(attachedDatabase, alias);
  }
}

class PetRow extends DataClass implements Insertable<PetRow> {
  final String id;
  final String name;
  final String speciesKey;
  final String kind;
  final String ageLabel;
  final DateTime? birthMonth;
  final String nextCareLabel;
  final String avatarKey;
  final Uint8List? avatarBytes;
  const PetRow({
    required this.id,
    required this.name,
    required this.speciesKey,
    required this.kind,
    required this.ageLabel,
    this.birthMonth,
    required this.nextCareLabel,
    required this.avatarKey,
    this.avatarBytes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['species_key'] = Variable<String>(speciesKey);
    map['kind'] = Variable<String>(kind);
    map['age_label'] = Variable<String>(ageLabel);
    if (!nullToAbsent || birthMonth != null) {
      map['birth_month'] = Variable<DateTime>(birthMonth);
    }
    map['next_care_label'] = Variable<String>(nextCareLabel);
    map['avatar_key'] = Variable<String>(avatarKey);
    if (!nullToAbsent || avatarBytes != null) {
      map['avatar_bytes'] = Variable<Uint8List>(avatarBytes);
    }
    return map;
  }

  PetsCompanion toCompanion(bool nullToAbsent) {
    return PetsCompanion(
      id: Value(id),
      name: Value(name),
      speciesKey: Value(speciesKey),
      kind: Value(kind),
      ageLabel: Value(ageLabel),
      birthMonth: birthMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(birthMonth),
      nextCareLabel: Value(nextCareLabel),
      avatarKey: Value(avatarKey),
      avatarBytes: avatarBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarBytes),
    );
  }

  factory PetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PetRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      speciesKey: serializer.fromJson<String>(json['speciesKey']),
      kind: serializer.fromJson<String>(json['kind']),
      ageLabel: serializer.fromJson<String>(json['ageLabel']),
      birthMonth: serializer.fromJson<DateTime?>(json['birthMonth']),
      nextCareLabel: serializer.fromJson<String>(json['nextCareLabel']),
      avatarKey: serializer.fromJson<String>(json['avatarKey']),
      avatarBytes: serializer.fromJson<Uint8List?>(json['avatarBytes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'speciesKey': serializer.toJson<String>(speciesKey),
      'kind': serializer.toJson<String>(kind),
      'ageLabel': serializer.toJson<String>(ageLabel),
      'birthMonth': serializer.toJson<DateTime?>(birthMonth),
      'nextCareLabel': serializer.toJson<String>(nextCareLabel),
      'avatarKey': serializer.toJson<String>(avatarKey),
      'avatarBytes': serializer.toJson<Uint8List?>(avatarBytes),
    };
  }

  PetRow copyWith({
    String? id,
    String? name,
    String? speciesKey,
    String? kind,
    String? ageLabel,
    Value<DateTime?> birthMonth = const Value.absent(),
    String? nextCareLabel,
    String? avatarKey,
    Value<Uint8List?> avatarBytes = const Value.absent(),
  }) => PetRow(
    id: id ?? this.id,
    name: name ?? this.name,
    speciesKey: speciesKey ?? this.speciesKey,
    kind: kind ?? this.kind,
    ageLabel: ageLabel ?? this.ageLabel,
    birthMonth: birthMonth.present ? birthMonth.value : this.birthMonth,
    nextCareLabel: nextCareLabel ?? this.nextCareLabel,
    avatarKey: avatarKey ?? this.avatarKey,
    avatarBytes: avatarBytes.present ? avatarBytes.value : this.avatarBytes,
  );
  PetRow copyWithCompanion(PetsCompanion data) {
    return PetRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      speciesKey: data.speciesKey.present
          ? data.speciesKey.value
          : this.speciesKey,
      kind: data.kind.present ? data.kind.value : this.kind,
      ageLabel: data.ageLabel.present ? data.ageLabel.value : this.ageLabel,
      birthMonth: data.birthMonth.present
          ? data.birthMonth.value
          : this.birthMonth,
      nextCareLabel: data.nextCareLabel.present
          ? data.nextCareLabel.value
          : this.nextCareLabel,
      avatarKey: data.avatarKey.present ? data.avatarKey.value : this.avatarKey,
      avatarBytes: data.avatarBytes.present
          ? data.avatarBytes.value
          : this.avatarBytes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PetRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('speciesKey: $speciesKey, ')
          ..write('kind: $kind, ')
          ..write('ageLabel: $ageLabel, ')
          ..write('birthMonth: $birthMonth, ')
          ..write('nextCareLabel: $nextCareLabel, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('avatarBytes: $avatarBytes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    speciesKey,
    kind,
    ageLabel,
    birthMonth,
    nextCareLabel,
    avatarKey,
    $driftBlobEquality.hash(avatarBytes),
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PetRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.speciesKey == this.speciesKey &&
          other.kind == this.kind &&
          other.ageLabel == this.ageLabel &&
          other.birthMonth == this.birthMonth &&
          other.nextCareLabel == this.nextCareLabel &&
          other.avatarKey == this.avatarKey &&
          $driftBlobEquality.equals(other.avatarBytes, this.avatarBytes));
}

class PetsCompanion extends UpdateCompanion<PetRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> speciesKey;
  final Value<String> kind;
  final Value<String> ageLabel;
  final Value<DateTime?> birthMonth;
  final Value<String> nextCareLabel;
  final Value<String> avatarKey;
  final Value<Uint8List?> avatarBytes;
  final Value<int> rowid;
  const PetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.speciesKey = const Value.absent(),
    this.kind = const Value.absent(),
    this.ageLabel = const Value.absent(),
    this.birthMonth = const Value.absent(),
    this.nextCareLabel = const Value.absent(),
    this.avatarKey = const Value.absent(),
    this.avatarBytes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PetsCompanion.insert({
    required String id,
    required String name,
    required String speciesKey,
    required String kind,
    required String ageLabel,
    this.birthMonth = const Value.absent(),
    required String nextCareLabel,
    required String avatarKey,
    this.avatarBytes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       speciesKey = Value(speciesKey),
       kind = Value(kind),
       ageLabel = Value(ageLabel),
       nextCareLabel = Value(nextCareLabel),
       avatarKey = Value(avatarKey);
  static Insertable<PetRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? speciesKey,
    Expression<String>? kind,
    Expression<String>? ageLabel,
    Expression<DateTime>? birthMonth,
    Expression<String>? nextCareLabel,
    Expression<String>? avatarKey,
    Expression<Uint8List>? avatarBytes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (speciesKey != null) 'species_key': speciesKey,
      if (kind != null) 'kind': kind,
      if (ageLabel != null) 'age_label': ageLabel,
      if (birthMonth != null) 'birth_month': birthMonth,
      if (nextCareLabel != null) 'next_care_label': nextCareLabel,
      if (avatarKey != null) 'avatar_key': avatarKey,
      if (avatarBytes != null) 'avatar_bytes': avatarBytes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PetsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? speciesKey,
    Value<String>? kind,
    Value<String>? ageLabel,
    Value<DateTime?>? birthMonth,
    Value<String>? nextCareLabel,
    Value<String>? avatarKey,
    Value<Uint8List?>? avatarBytes,
    Value<int>? rowid,
  }) {
    return PetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      speciesKey: speciesKey ?? this.speciesKey,
      kind: kind ?? this.kind,
      ageLabel: ageLabel ?? this.ageLabel,
      birthMonth: birthMonth ?? this.birthMonth,
      nextCareLabel: nextCareLabel ?? this.nextCareLabel,
      avatarKey: avatarKey ?? this.avatarKey,
      avatarBytes: avatarBytes ?? this.avatarBytes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (speciesKey.present) {
      map['species_key'] = Variable<String>(speciesKey.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (ageLabel.present) {
      map['age_label'] = Variable<String>(ageLabel.value);
    }
    if (birthMonth.present) {
      map['birth_month'] = Variable<DateTime>(birthMonth.value);
    }
    if (nextCareLabel.present) {
      map['next_care_label'] = Variable<String>(nextCareLabel.value);
    }
    if (avatarKey.present) {
      map['avatar_key'] = Variable<String>(avatarKey.value);
    }
    if (avatarBytes.present) {
      map['avatar_bytes'] = Variable<Uint8List>(avatarBytes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('speciesKey: $speciesKey, ')
          ..write('kind: $kind, ')
          ..write('ageLabel: $ageLabel, ')
          ..write('birthMonth: $birthMonth, ')
          ..write('nextCareLabel: $nextCareLabel, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('avatarBytes: $avatarBytes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CareRecordsTable extends CareRecords
    with TableInfo<$CareRecordsTable, CareRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CareRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<String> petId = GeneratedColumn<String>(
    'pet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _petNameMeta = const VerificationMeta(
    'petName',
  );
  @override
  late final GeneratedColumn<String> petName = GeneratedColumn<String>(
    'pet_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeKeyMeta = const VerificationMeta(
    'typeKey',
  );
  @override
  late final GeneratedColumn<String> typeKey = GeneratedColumn<String>(
    'type_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeLabelMeta = const VerificationMeta(
    'typeLabel',
  );
  @override
  late final GeneratedColumn<String> typeLabel = GeneratedColumn<String>(
    'type_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailLabelMeta = const VerificationMeta(
    'detailLabel',
  );
  @override
  late final GeneratedColumn<String> detailLabel = GeneratedColumn<String>(
    'detail_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    petId,
    petName,
    typeKey,
    typeLabel,
    detailLabel,
    note,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'care_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<CareRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petIdMeta);
    }
    if (data.containsKey('pet_name')) {
      context.handle(
        _petNameMeta,
        petName.isAcceptableOrUnknown(data['pet_name']!, _petNameMeta),
      );
    } else if (isInserting) {
      context.missing(_petNameMeta);
    }
    if (data.containsKey('type_key')) {
      context.handle(
        _typeKeyMeta,
        typeKey.isAcceptableOrUnknown(data['type_key']!, _typeKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_typeKeyMeta);
    }
    if (data.containsKey('type_label')) {
      context.handle(
        _typeLabelMeta,
        typeLabel.isAcceptableOrUnknown(data['type_label']!, _typeLabelMeta),
      );
    } else if (isInserting) {
      context.missing(_typeLabelMeta);
    }
    if (data.containsKey('detail_label')) {
      context.handle(
        _detailLabelMeta,
        detailLabel.isAcceptableOrUnknown(
          data['detail_label']!,
          _detailLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_detailLabelMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CareRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CareRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_id'],
      )!,
      petName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_name'],
      )!,
      typeKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_key'],
      )!,
      typeLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_label'],
      )!,
      detailLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail_label'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $CareRecordsTable createAlias(String alias) {
    return $CareRecordsTable(attachedDatabase, alias);
  }
}

class CareRecordRow extends DataClass implements Insertable<CareRecordRow> {
  final String id;
  final String petId;
  final String petName;
  final String typeKey;
  final String typeLabel;
  final String detailLabel;
  final String note;
  final DateTime recordedAt;
  const CareRecordRow({
    required this.id,
    required this.petId,
    required this.petName,
    required this.typeKey,
    required this.typeLabel,
    required this.detailLabel,
    required this.note,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['pet_id'] = Variable<String>(petId);
    map['pet_name'] = Variable<String>(petName);
    map['type_key'] = Variable<String>(typeKey);
    map['type_label'] = Variable<String>(typeLabel);
    map['detail_label'] = Variable<String>(detailLabel);
    map['note'] = Variable<String>(note);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  CareRecordsCompanion toCompanion(bool nullToAbsent) {
    return CareRecordsCompanion(
      id: Value(id),
      petId: Value(petId),
      petName: Value(petName),
      typeKey: Value(typeKey),
      typeLabel: Value(typeLabel),
      detailLabel: Value(detailLabel),
      note: Value(note),
      recordedAt: Value(recordedAt),
    );
  }

  factory CareRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CareRecordRow(
      id: serializer.fromJson<String>(json['id']),
      petId: serializer.fromJson<String>(json['petId']),
      petName: serializer.fromJson<String>(json['petName']),
      typeKey: serializer.fromJson<String>(json['typeKey']),
      typeLabel: serializer.fromJson<String>(json['typeLabel']),
      detailLabel: serializer.fromJson<String>(json['detailLabel']),
      note: serializer.fromJson<String>(json['note']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'petId': serializer.toJson<String>(petId),
      'petName': serializer.toJson<String>(petName),
      'typeKey': serializer.toJson<String>(typeKey),
      'typeLabel': serializer.toJson<String>(typeLabel),
      'detailLabel': serializer.toJson<String>(detailLabel),
      'note': serializer.toJson<String>(note),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  CareRecordRow copyWith({
    String? id,
    String? petId,
    String? petName,
    String? typeKey,
    String? typeLabel,
    String? detailLabel,
    String? note,
    DateTime? recordedAt,
  }) => CareRecordRow(
    id: id ?? this.id,
    petId: petId ?? this.petId,
    petName: petName ?? this.petName,
    typeKey: typeKey ?? this.typeKey,
    typeLabel: typeLabel ?? this.typeLabel,
    detailLabel: detailLabel ?? this.detailLabel,
    note: note ?? this.note,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  CareRecordRow copyWithCompanion(CareRecordsCompanion data) {
    return CareRecordRow(
      id: data.id.present ? data.id.value : this.id,
      petId: data.petId.present ? data.petId.value : this.petId,
      petName: data.petName.present ? data.petName.value : this.petName,
      typeKey: data.typeKey.present ? data.typeKey.value : this.typeKey,
      typeLabel: data.typeLabel.present ? data.typeLabel.value : this.typeLabel,
      detailLabel: data.detailLabel.present
          ? data.detailLabel.value
          : this.detailLabel,
      note: data.note.present ? data.note.value : this.note,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CareRecordRow(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('petName: $petName, ')
          ..write('typeKey: $typeKey, ')
          ..write('typeLabel: $typeLabel, ')
          ..write('detailLabel: $detailLabel, ')
          ..write('note: $note, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    petId,
    petName,
    typeKey,
    typeLabel,
    detailLabel,
    note,
    recordedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CareRecordRow &&
          other.id == this.id &&
          other.petId == this.petId &&
          other.petName == this.petName &&
          other.typeKey == this.typeKey &&
          other.typeLabel == this.typeLabel &&
          other.detailLabel == this.detailLabel &&
          other.note == this.note &&
          other.recordedAt == this.recordedAt);
}

class CareRecordsCompanion extends UpdateCompanion<CareRecordRow> {
  final Value<String> id;
  final Value<String> petId;
  final Value<String> petName;
  final Value<String> typeKey;
  final Value<String> typeLabel;
  final Value<String> detailLabel;
  final Value<String> note;
  final Value<DateTime> recordedAt;
  final Value<int> rowid;
  const CareRecordsCompanion({
    this.id = const Value.absent(),
    this.petId = const Value.absent(),
    this.petName = const Value.absent(),
    this.typeKey = const Value.absent(),
    this.typeLabel = const Value.absent(),
    this.detailLabel = const Value.absent(),
    this.note = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CareRecordsCompanion.insert({
    required String id,
    required String petId,
    required String petName,
    required String typeKey,
    required String typeLabel,
    required String detailLabel,
    required String note,
    required DateTime recordedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       petId = Value(petId),
       petName = Value(petName),
       typeKey = Value(typeKey),
       typeLabel = Value(typeLabel),
       detailLabel = Value(detailLabel),
       note = Value(note),
       recordedAt = Value(recordedAt);
  static Insertable<CareRecordRow> custom({
    Expression<String>? id,
    Expression<String>? petId,
    Expression<String>? petName,
    Expression<String>? typeKey,
    Expression<String>? typeLabel,
    Expression<String>? detailLabel,
    Expression<String>? note,
    Expression<DateTime>? recordedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (petId != null) 'pet_id': petId,
      if (petName != null) 'pet_name': petName,
      if (typeKey != null) 'type_key': typeKey,
      if (typeLabel != null) 'type_label': typeLabel,
      if (detailLabel != null) 'detail_label': detailLabel,
      if (note != null) 'note': note,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CareRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? petId,
    Value<String>? petName,
    Value<String>? typeKey,
    Value<String>? typeLabel,
    Value<String>? detailLabel,
    Value<String>? note,
    Value<DateTime>? recordedAt,
    Value<int>? rowid,
  }) {
    return CareRecordsCompanion(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      petName: petName ?? this.petName,
      typeKey: typeKey ?? this.typeKey,
      typeLabel: typeLabel ?? this.typeLabel,
      detailLabel: detailLabel ?? this.detailLabel,
      note: note ?? this.note,
      recordedAt: recordedAt ?? this.recordedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<String>(petId.value);
    }
    if (petName.present) {
      map['pet_name'] = Variable<String>(petName.value);
    }
    if (typeKey.present) {
      map['type_key'] = Variable<String>(typeKey.value);
    }
    if (typeLabel.present) {
      map['type_label'] = Variable<String>(typeLabel.value);
    }
    if (detailLabel.present) {
      map['detail_label'] = Variable<String>(detailLabel.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CareRecordsCompanion(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('petName: $petName, ')
          ..write('typeKey: $typeKey, ')
          ..write('typeLabel: $typeLabel, ')
          ..write('detailLabel: $detailLabel, ')
          ..write('note: $note, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CareRemindersTable extends CareReminders
    with TableInfo<$CareRemindersTable, CareReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CareRemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _petIdMeta = const VerificationMeta('petId');
  @override
  late final GeneratedColumn<String> petId = GeneratedColumn<String>(
    'pet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _petNameMeta = const VerificationMeta(
    'petName',
  );
  @override
  late final GeneratedColumn<String> petName = GeneratedColumn<String>(
    'pet_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeKeyMeta = const VerificationMeta(
    'typeKey',
  );
  @override
  late final GeneratedColumn<String> typeKey = GeneratedColumn<String>(
    'type_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeLabelMeta = const VerificationMeta(
    'typeLabel',
  );
  @override
  late final GeneratedColumn<String> typeLabel = GeneratedColumn<String>(
    'type_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledAtMeta = const VerificationMeta(
    'scheduledAt',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledAt = GeneratedColumn<DateTime>(
    'scheduled_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderStrengthMeta = const VerificationMeta(
    'reminderStrength',
  );
  @override
  late final GeneratedColumn<String> reminderStrength = GeneratedColumn<String>(
    'reminder_strength',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('weak'),
  );
  static const VerificationMeta _recurrenceRuleMeta = const VerificationMeta(
    'recurrenceRule',
  );
  @override
  late final GeneratedColumn<String> recurrenceRule = GeneratedColumn<String>(
    'recurrence_rule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('once'),
  );
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone = GeneratedColumn<bool>(
    'is_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    petId,
    petName,
    typeKey,
    typeLabel,
    title,
    note,
    scheduledAt,
    reminderStrength,
    recurrenceRule,
    isDone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'care_reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<CareReminderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pet_id')) {
      context.handle(
        _petIdMeta,
        petId.isAcceptableOrUnknown(data['pet_id']!, _petIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petIdMeta);
    }
    if (data.containsKey('pet_name')) {
      context.handle(
        _petNameMeta,
        petName.isAcceptableOrUnknown(data['pet_name']!, _petNameMeta),
      );
    } else if (isInserting) {
      context.missing(_petNameMeta);
    }
    if (data.containsKey('type_key')) {
      context.handle(
        _typeKeyMeta,
        typeKey.isAcceptableOrUnknown(data['type_key']!, _typeKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_typeKeyMeta);
    }
    if (data.containsKey('type_label')) {
      context.handle(
        _typeLabelMeta,
        typeLabel.isAcceptableOrUnknown(data['type_label']!, _typeLabelMeta),
      );
    } else if (isInserting) {
      context.missing(_typeLabelMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('scheduled_at')) {
      context.handle(
        _scheduledAtMeta,
        scheduledAt.isAcceptableOrUnknown(
          data['scheduled_at']!,
          _scheduledAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledAtMeta);
    }
    if (data.containsKey('reminder_strength')) {
      context.handle(
        _reminderStrengthMeta,
        reminderStrength.isAcceptableOrUnknown(
          data['reminder_strength']!,
          _reminderStrengthMeta,
        ),
      );
    }
    if (data.containsKey('recurrence_rule')) {
      context.handle(
        _recurrenceRuleMeta,
        recurrenceRule.isAcceptableOrUnknown(
          data['recurrence_rule']!,
          _recurrenceRuleMeta,
        ),
      );
    }
    if (data.containsKey('is_done')) {
      context.handle(
        _isDoneMeta,
        isDone.isAcceptableOrUnknown(data['is_done']!, _isDoneMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CareReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CareReminderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      petId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_id'],
      )!,
      petName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_name'],
      )!,
      typeKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_key'],
      )!,
      typeLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_label'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      scheduledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_at'],
      )!,
      reminderStrength: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_strength'],
      )!,
      recurrenceRule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence_rule'],
      )!,
      isDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_done'],
      )!,
    );
  }

  @override
  $CareRemindersTable createAlias(String alias) {
    return $CareRemindersTable(attachedDatabase, alias);
  }
}

class CareReminderRow extends DataClass implements Insertable<CareReminderRow> {
  final String id;
  final String petId;
  final String petName;
  final String typeKey;
  final String typeLabel;
  final String title;
  final String note;
  final DateTime scheduledAt;
  final String reminderStrength;
  final String recurrenceRule;
  final bool isDone;
  const CareReminderRow({
    required this.id,
    required this.petId,
    required this.petName,
    required this.typeKey,
    required this.typeLabel,
    required this.title,
    required this.note,
    required this.scheduledAt,
    required this.reminderStrength,
    required this.recurrenceRule,
    required this.isDone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['pet_id'] = Variable<String>(petId);
    map['pet_name'] = Variable<String>(petName);
    map['type_key'] = Variable<String>(typeKey);
    map['type_label'] = Variable<String>(typeLabel);
    map['title'] = Variable<String>(title);
    map['note'] = Variable<String>(note);
    map['scheduled_at'] = Variable<DateTime>(scheduledAt);
    map['reminder_strength'] = Variable<String>(reminderStrength);
    map['recurrence_rule'] = Variable<String>(recurrenceRule);
    map['is_done'] = Variable<bool>(isDone);
    return map;
  }

  CareRemindersCompanion toCompanion(bool nullToAbsent) {
    return CareRemindersCompanion(
      id: Value(id),
      petId: Value(petId),
      petName: Value(petName),
      typeKey: Value(typeKey),
      typeLabel: Value(typeLabel),
      title: Value(title),
      note: Value(note),
      scheduledAt: Value(scheduledAt),
      reminderStrength: Value(reminderStrength),
      recurrenceRule: Value(recurrenceRule),
      isDone: Value(isDone),
    );
  }

  factory CareReminderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CareReminderRow(
      id: serializer.fromJson<String>(json['id']),
      petId: serializer.fromJson<String>(json['petId']),
      petName: serializer.fromJson<String>(json['petName']),
      typeKey: serializer.fromJson<String>(json['typeKey']),
      typeLabel: serializer.fromJson<String>(json['typeLabel']),
      title: serializer.fromJson<String>(json['title']),
      note: serializer.fromJson<String>(json['note']),
      scheduledAt: serializer.fromJson<DateTime>(json['scheduledAt']),
      reminderStrength: serializer.fromJson<String>(json['reminderStrength']),
      recurrenceRule: serializer.fromJson<String>(json['recurrenceRule']),
      isDone: serializer.fromJson<bool>(json['isDone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'petId': serializer.toJson<String>(petId),
      'petName': serializer.toJson<String>(petName),
      'typeKey': serializer.toJson<String>(typeKey),
      'typeLabel': serializer.toJson<String>(typeLabel),
      'title': serializer.toJson<String>(title),
      'note': serializer.toJson<String>(note),
      'scheduledAt': serializer.toJson<DateTime>(scheduledAt),
      'reminderStrength': serializer.toJson<String>(reminderStrength),
      'recurrenceRule': serializer.toJson<String>(recurrenceRule),
      'isDone': serializer.toJson<bool>(isDone),
    };
  }

  CareReminderRow copyWith({
    String? id,
    String? petId,
    String? petName,
    String? typeKey,
    String? typeLabel,
    String? title,
    String? note,
    DateTime? scheduledAt,
    String? reminderStrength,
    String? recurrenceRule,
    bool? isDone,
  }) => CareReminderRow(
    id: id ?? this.id,
    petId: petId ?? this.petId,
    petName: petName ?? this.petName,
    typeKey: typeKey ?? this.typeKey,
    typeLabel: typeLabel ?? this.typeLabel,
    title: title ?? this.title,
    note: note ?? this.note,
    scheduledAt: scheduledAt ?? this.scheduledAt,
    reminderStrength: reminderStrength ?? this.reminderStrength,
    recurrenceRule: recurrenceRule ?? this.recurrenceRule,
    isDone: isDone ?? this.isDone,
  );
  CareReminderRow copyWithCompanion(CareRemindersCompanion data) {
    return CareReminderRow(
      id: data.id.present ? data.id.value : this.id,
      petId: data.petId.present ? data.petId.value : this.petId,
      petName: data.petName.present ? data.petName.value : this.petName,
      typeKey: data.typeKey.present ? data.typeKey.value : this.typeKey,
      typeLabel: data.typeLabel.present ? data.typeLabel.value : this.typeLabel,
      title: data.title.present ? data.title.value : this.title,
      note: data.note.present ? data.note.value : this.note,
      scheduledAt: data.scheduledAt.present
          ? data.scheduledAt.value
          : this.scheduledAt,
      reminderStrength: data.reminderStrength.present
          ? data.reminderStrength.value
          : this.reminderStrength,
      recurrenceRule: data.recurrenceRule.present
          ? data.recurrenceRule.value
          : this.recurrenceRule,
      isDone: data.isDone.present ? data.isDone.value : this.isDone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CareReminderRow(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('petName: $petName, ')
          ..write('typeKey: $typeKey, ')
          ..write('typeLabel: $typeLabel, ')
          ..write('title: $title, ')
          ..write('note: $note, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('reminderStrength: $reminderStrength, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('isDone: $isDone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    petId,
    petName,
    typeKey,
    typeLabel,
    title,
    note,
    scheduledAt,
    reminderStrength,
    recurrenceRule,
    isDone,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CareReminderRow &&
          other.id == this.id &&
          other.petId == this.petId &&
          other.petName == this.petName &&
          other.typeKey == this.typeKey &&
          other.typeLabel == this.typeLabel &&
          other.title == this.title &&
          other.note == this.note &&
          other.scheduledAt == this.scheduledAt &&
          other.reminderStrength == this.reminderStrength &&
          other.recurrenceRule == this.recurrenceRule &&
          other.isDone == this.isDone);
}

class CareRemindersCompanion extends UpdateCompanion<CareReminderRow> {
  final Value<String> id;
  final Value<String> petId;
  final Value<String> petName;
  final Value<String> typeKey;
  final Value<String> typeLabel;
  final Value<String> title;
  final Value<String> note;
  final Value<DateTime> scheduledAt;
  final Value<String> reminderStrength;
  final Value<String> recurrenceRule;
  final Value<bool> isDone;
  final Value<int> rowid;
  const CareRemindersCompanion({
    this.id = const Value.absent(),
    this.petId = const Value.absent(),
    this.petName = const Value.absent(),
    this.typeKey = const Value.absent(),
    this.typeLabel = const Value.absent(),
    this.title = const Value.absent(),
    this.note = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.reminderStrength = const Value.absent(),
    this.recurrenceRule = const Value.absent(),
    this.isDone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CareRemindersCompanion.insert({
    required String id,
    required String petId,
    required String petName,
    required String typeKey,
    required String typeLabel,
    required String title,
    required String note,
    required DateTime scheduledAt,
    this.reminderStrength = const Value.absent(),
    this.recurrenceRule = const Value.absent(),
    this.isDone = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       petId = Value(petId),
       petName = Value(petName),
       typeKey = Value(typeKey),
       typeLabel = Value(typeLabel),
       title = Value(title),
       note = Value(note),
       scheduledAt = Value(scheduledAt);
  static Insertable<CareReminderRow> custom({
    Expression<String>? id,
    Expression<String>? petId,
    Expression<String>? petName,
    Expression<String>? typeKey,
    Expression<String>? typeLabel,
    Expression<String>? title,
    Expression<String>? note,
    Expression<DateTime>? scheduledAt,
    Expression<String>? reminderStrength,
    Expression<String>? recurrenceRule,
    Expression<bool>? isDone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (petId != null) 'pet_id': petId,
      if (petName != null) 'pet_name': petName,
      if (typeKey != null) 'type_key': typeKey,
      if (typeLabel != null) 'type_label': typeLabel,
      if (title != null) 'title': title,
      if (note != null) 'note': note,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (reminderStrength != null) 'reminder_strength': reminderStrength,
      if (recurrenceRule != null) 'recurrence_rule': recurrenceRule,
      if (isDone != null) 'is_done': isDone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CareRemindersCompanion copyWith({
    Value<String>? id,
    Value<String>? petId,
    Value<String>? petName,
    Value<String>? typeKey,
    Value<String>? typeLabel,
    Value<String>? title,
    Value<String>? note,
    Value<DateTime>? scheduledAt,
    Value<String>? reminderStrength,
    Value<String>? recurrenceRule,
    Value<bool>? isDone,
    Value<int>? rowid,
  }) {
    return CareRemindersCompanion(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      petName: petName ?? this.petName,
      typeKey: typeKey ?? this.typeKey,
      typeLabel: typeLabel ?? this.typeLabel,
      title: title ?? this.title,
      note: note ?? this.note,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      reminderStrength: reminderStrength ?? this.reminderStrength,
      recurrenceRule: recurrenceRule ?? this.recurrenceRule,
      isDone: isDone ?? this.isDone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (petId.present) {
      map['pet_id'] = Variable<String>(petId.value);
    }
    if (petName.present) {
      map['pet_name'] = Variable<String>(petName.value);
    }
    if (typeKey.present) {
      map['type_key'] = Variable<String>(typeKey.value);
    }
    if (typeLabel.present) {
      map['type_label'] = Variable<String>(typeLabel.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<DateTime>(scheduledAt.value);
    }
    if (reminderStrength.present) {
      map['reminder_strength'] = Variable<String>(reminderStrength.value);
    }
    if (recurrenceRule.present) {
      map['recurrence_rule'] = Variable<String>(recurrenceRule.value);
    }
    if (isDone.present) {
      map['is_done'] = Variable<bool>(isDone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CareRemindersCompanion(')
          ..write('id: $id, ')
          ..write('petId: $petId, ')
          ..write('petName: $petName, ')
          ..write('typeKey: $typeKey, ')
          ..write('typeLabel: $typeLabel, ')
          ..write('title: $title, ')
          ..write('note: $note, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('reminderStrength: $reminderStrength, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('isDone: $isDone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PetsTable pets = $PetsTable(this);
  late final $CareRecordsTable careRecords = $CareRecordsTable(this);
  late final $CareRemindersTable careReminders = $CareRemindersTable(this);
  late final PetDao petDao = PetDao(this as AppDatabase);
  late final CareRecordDao careRecordDao = CareRecordDao(this as AppDatabase);
  late final CareReminderDao careReminderDao = CareReminderDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    pets,
    careRecords,
    careReminders,
  ];
}

typedef $$PetsTableCreateCompanionBuilder =
    PetsCompanion Function({
      required String id,
      required String name,
      required String speciesKey,
      required String kind,
      required String ageLabel,
      Value<DateTime?> birthMonth,
      required String nextCareLabel,
      required String avatarKey,
      Value<Uint8List?> avatarBytes,
      Value<int> rowid,
    });
typedef $$PetsTableUpdateCompanionBuilder =
    PetsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> speciesKey,
      Value<String> kind,
      Value<String> ageLabel,
      Value<DateTime?> birthMonth,
      Value<String> nextCareLabel,
      Value<String> avatarKey,
      Value<Uint8List?> avatarBytes,
      Value<int> rowid,
    });

class $$PetsTableFilterComposer extends Composer<_$AppDatabase, $PetsTable> {
  $$PetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesKey => $composableBuilder(
    column: $table.speciesKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ageLabel => $composableBuilder(
    column: $table.ageLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthMonth => $composableBuilder(
    column: $table.birthMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextCareLabel => $composableBuilder(
    column: $table.nextCareLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarKey => $composableBuilder(
    column: $table.avatarKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get avatarBytes => $composableBuilder(
    column: $table.avatarBytes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PetsTableOrderingComposer extends Composer<_$AppDatabase, $PetsTable> {
  $$PetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesKey => $composableBuilder(
    column: $table.speciesKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ageLabel => $composableBuilder(
    column: $table.ageLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthMonth => $composableBuilder(
    column: $table.birthMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextCareLabel => $composableBuilder(
    column: $table.nextCareLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarKey => $composableBuilder(
    column: $table.avatarKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get avatarBytes => $composableBuilder(
    column: $table.avatarBytes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PetsTable> {
  $$PetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get speciesKey => $composableBuilder(
    column: $table.speciesKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get ageLabel =>
      $composableBuilder(column: $table.ageLabel, builder: (column) => column);

  GeneratedColumn<DateTime> get birthMonth => $composableBuilder(
    column: $table.birthMonth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nextCareLabel => $composableBuilder(
    column: $table.nextCareLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatarKey =>
      $composableBuilder(column: $table.avatarKey, builder: (column) => column);

  GeneratedColumn<Uint8List> get avatarBytes => $composableBuilder(
    column: $table.avatarBytes,
    builder: (column) => column,
  );
}

class $$PetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PetsTable,
          PetRow,
          $$PetsTableFilterComposer,
          $$PetsTableOrderingComposer,
          $$PetsTableAnnotationComposer,
          $$PetsTableCreateCompanionBuilder,
          $$PetsTableUpdateCompanionBuilder,
          (PetRow, BaseReferences<_$AppDatabase, $PetsTable, PetRow>),
          PetRow,
          PrefetchHooks Function()
        > {
  $$PetsTableTableManager(_$AppDatabase db, $PetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> speciesKey = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> ageLabel = const Value.absent(),
                Value<DateTime?> birthMonth = const Value.absent(),
                Value<String> nextCareLabel = const Value.absent(),
                Value<String> avatarKey = const Value.absent(),
                Value<Uint8List?> avatarBytes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PetsCompanion(
                id: id,
                name: name,
                speciesKey: speciesKey,
                kind: kind,
                ageLabel: ageLabel,
                birthMonth: birthMonth,
                nextCareLabel: nextCareLabel,
                avatarKey: avatarKey,
                avatarBytes: avatarBytes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String speciesKey,
                required String kind,
                required String ageLabel,
                Value<DateTime?> birthMonth = const Value.absent(),
                required String nextCareLabel,
                required String avatarKey,
                Value<Uint8List?> avatarBytes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PetsCompanion.insert(
                id: id,
                name: name,
                speciesKey: speciesKey,
                kind: kind,
                ageLabel: ageLabel,
                birthMonth: birthMonth,
                nextCareLabel: nextCareLabel,
                avatarKey: avatarKey,
                avatarBytes: avatarBytes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PetsTable,
      PetRow,
      $$PetsTableFilterComposer,
      $$PetsTableOrderingComposer,
      $$PetsTableAnnotationComposer,
      $$PetsTableCreateCompanionBuilder,
      $$PetsTableUpdateCompanionBuilder,
      (PetRow, BaseReferences<_$AppDatabase, $PetsTable, PetRow>),
      PetRow,
      PrefetchHooks Function()
    >;
typedef $$CareRecordsTableCreateCompanionBuilder =
    CareRecordsCompanion Function({
      required String id,
      required String petId,
      required String petName,
      required String typeKey,
      required String typeLabel,
      required String detailLabel,
      required String note,
      required DateTime recordedAt,
      Value<int> rowid,
    });
typedef $$CareRecordsTableUpdateCompanionBuilder =
    CareRecordsCompanion Function({
      Value<String> id,
      Value<String> petId,
      Value<String> petName,
      Value<String> typeKey,
      Value<String> typeLabel,
      Value<String> detailLabel,
      Value<String> note,
      Value<DateTime> recordedAt,
      Value<int> rowid,
    });

class $$CareRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $CareRecordsTable> {
  $$CareRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petId => $composableBuilder(
    column: $table.petId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petName => $composableBuilder(
    column: $table.petName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeKey => $composableBuilder(
    column: $table.typeKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeLabel => $composableBuilder(
    column: $table.typeLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detailLabel => $composableBuilder(
    column: $table.detailLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CareRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $CareRecordsTable> {
  $$CareRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petId => $composableBuilder(
    column: $table.petId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petName => $composableBuilder(
    column: $table.petName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeKey => $composableBuilder(
    column: $table.typeKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeLabel => $composableBuilder(
    column: $table.typeLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detailLabel => $composableBuilder(
    column: $table.detailLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CareRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CareRecordsTable> {
  $$CareRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get petId =>
      $composableBuilder(column: $table.petId, builder: (column) => column);

  GeneratedColumn<String> get petName =>
      $composableBuilder(column: $table.petName, builder: (column) => column);

  GeneratedColumn<String> get typeKey =>
      $composableBuilder(column: $table.typeKey, builder: (column) => column);

  GeneratedColumn<String> get typeLabel =>
      $composableBuilder(column: $table.typeLabel, builder: (column) => column);

  GeneratedColumn<String> get detailLabel => $composableBuilder(
    column: $table.detailLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );
}

class $$CareRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CareRecordsTable,
          CareRecordRow,
          $$CareRecordsTableFilterComposer,
          $$CareRecordsTableOrderingComposer,
          $$CareRecordsTableAnnotationComposer,
          $$CareRecordsTableCreateCompanionBuilder,
          $$CareRecordsTableUpdateCompanionBuilder,
          (
            CareRecordRow,
            BaseReferences<_$AppDatabase, $CareRecordsTable, CareRecordRow>,
          ),
          CareRecordRow,
          PrefetchHooks Function()
        > {
  $$CareRecordsTableTableManager(_$AppDatabase db, $CareRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CareRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CareRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CareRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> petId = const Value.absent(),
                Value<String> petName = const Value.absent(),
                Value<String> typeKey = const Value.absent(),
                Value<String> typeLabel = const Value.absent(),
                Value<String> detailLabel = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CareRecordsCompanion(
                id: id,
                petId: petId,
                petName: petName,
                typeKey: typeKey,
                typeLabel: typeLabel,
                detailLabel: detailLabel,
                note: note,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String petId,
                required String petName,
                required String typeKey,
                required String typeLabel,
                required String detailLabel,
                required String note,
                required DateTime recordedAt,
                Value<int> rowid = const Value.absent(),
              }) => CareRecordsCompanion.insert(
                id: id,
                petId: petId,
                petName: petName,
                typeKey: typeKey,
                typeLabel: typeLabel,
                detailLabel: detailLabel,
                note: note,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CareRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CareRecordsTable,
      CareRecordRow,
      $$CareRecordsTableFilterComposer,
      $$CareRecordsTableOrderingComposer,
      $$CareRecordsTableAnnotationComposer,
      $$CareRecordsTableCreateCompanionBuilder,
      $$CareRecordsTableUpdateCompanionBuilder,
      (
        CareRecordRow,
        BaseReferences<_$AppDatabase, $CareRecordsTable, CareRecordRow>,
      ),
      CareRecordRow,
      PrefetchHooks Function()
    >;
typedef $$CareRemindersTableCreateCompanionBuilder =
    CareRemindersCompanion Function({
      required String id,
      required String petId,
      required String petName,
      required String typeKey,
      required String typeLabel,
      required String title,
      required String note,
      required DateTime scheduledAt,
      Value<String> reminderStrength,
      Value<String> recurrenceRule,
      Value<bool> isDone,
      Value<int> rowid,
    });
typedef $$CareRemindersTableUpdateCompanionBuilder =
    CareRemindersCompanion Function({
      Value<String> id,
      Value<String> petId,
      Value<String> petName,
      Value<String> typeKey,
      Value<String> typeLabel,
      Value<String> title,
      Value<String> note,
      Value<DateTime> scheduledAt,
      Value<String> reminderStrength,
      Value<String> recurrenceRule,
      Value<bool> isDone,
      Value<int> rowid,
    });

class $$CareRemindersTableFilterComposer
    extends Composer<_$AppDatabase, $CareRemindersTable> {
  $$CareRemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petId => $composableBuilder(
    column: $table.petId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petName => $composableBuilder(
    column: $table.petName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeKey => $composableBuilder(
    column: $table.typeKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeLabel => $composableBuilder(
    column: $table.typeLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderStrength => $composableBuilder(
    column: $table.reminderStrength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CareRemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $CareRemindersTable> {
  $$CareRemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petId => $composableBuilder(
    column: $table.petId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petName => $composableBuilder(
    column: $table.petName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeKey => $composableBuilder(
    column: $table.typeKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeLabel => $composableBuilder(
    column: $table.typeLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderStrength => $composableBuilder(
    column: $table.reminderStrength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CareRemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CareRemindersTable> {
  $$CareRemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get petId =>
      $composableBuilder(column: $table.petId, builder: (column) => column);

  GeneratedColumn<String> get petName =>
      $composableBuilder(column: $table.petName, builder: (column) => column);

  GeneratedColumn<String> get typeKey =>
      $composableBuilder(column: $table.typeKey, builder: (column) => column);

  GeneratedColumn<String> get typeLabel =>
      $composableBuilder(column: $table.typeLabel, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderStrength => $composableBuilder(
    column: $table.reminderStrength,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDone =>
      $composableBuilder(column: $table.isDone, builder: (column) => column);
}

class $$CareRemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CareRemindersTable,
          CareReminderRow,
          $$CareRemindersTableFilterComposer,
          $$CareRemindersTableOrderingComposer,
          $$CareRemindersTableAnnotationComposer,
          $$CareRemindersTableCreateCompanionBuilder,
          $$CareRemindersTableUpdateCompanionBuilder,
          (
            CareReminderRow,
            BaseReferences<_$AppDatabase, $CareRemindersTable, CareReminderRow>,
          ),
          CareReminderRow,
          PrefetchHooks Function()
        > {
  $$CareRemindersTableTableManager(_$AppDatabase db, $CareRemindersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CareRemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CareRemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CareRemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> petId = const Value.absent(),
                Value<String> petName = const Value.absent(),
                Value<String> typeKey = const Value.absent(),
                Value<String> typeLabel = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> scheduledAt = const Value.absent(),
                Value<String> reminderStrength = const Value.absent(),
                Value<String> recurrenceRule = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CareRemindersCompanion(
                id: id,
                petId: petId,
                petName: petName,
                typeKey: typeKey,
                typeLabel: typeLabel,
                title: title,
                note: note,
                scheduledAt: scheduledAt,
                reminderStrength: reminderStrength,
                recurrenceRule: recurrenceRule,
                isDone: isDone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String petId,
                required String petName,
                required String typeKey,
                required String typeLabel,
                required String title,
                required String note,
                required DateTime scheduledAt,
                Value<String> reminderStrength = const Value.absent(),
                Value<String> recurrenceRule = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CareRemindersCompanion.insert(
                id: id,
                petId: petId,
                petName: petName,
                typeKey: typeKey,
                typeLabel: typeLabel,
                title: title,
                note: note,
                scheduledAt: scheduledAt,
                reminderStrength: reminderStrength,
                recurrenceRule: recurrenceRule,
                isDone: isDone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CareRemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CareRemindersTable,
      CareReminderRow,
      $$CareRemindersTableFilterComposer,
      $$CareRemindersTableOrderingComposer,
      $$CareRemindersTableAnnotationComposer,
      $$CareRemindersTableCreateCompanionBuilder,
      $$CareRemindersTableUpdateCompanionBuilder,
      (
        CareReminderRow,
        BaseReferences<_$AppDatabase, $CareRemindersTable, CareReminderRow>,
      ),
      CareReminderRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PetsTableTableManager get pets => $$PetsTableTableManager(_db, _db.pets);
  $$CareRecordsTableTableManager get careRecords =>
      $$CareRecordsTableTableManager(_db, _db.careRecords);
  $$CareRemindersTableTableManager get careReminders =>
      $$CareRemindersTableTableManager(_db, _db.careReminders);
}

mixin _$PetDaoMixin on DatabaseAccessor<AppDatabase> {
  $PetsTable get pets => attachedDatabase.pets;
  PetDaoManager get managers => PetDaoManager(this);
}

class PetDaoManager {
  final _$PetDaoMixin _db;
  PetDaoManager(this._db);
  $$PetsTableTableManager get pets =>
      $$PetsTableTableManager(_db.attachedDatabase, _db.pets);
}

mixin _$CareRecordDaoMixin on DatabaseAccessor<AppDatabase> {
  $CareRecordsTable get careRecords => attachedDatabase.careRecords;
  CareRecordDaoManager get managers => CareRecordDaoManager(this);
}

class CareRecordDaoManager {
  final _$CareRecordDaoMixin _db;
  CareRecordDaoManager(this._db);
  $$CareRecordsTableTableManager get careRecords =>
      $$CareRecordsTableTableManager(_db.attachedDatabase, _db.careRecords);
}

mixin _$CareReminderDaoMixin on DatabaseAccessor<AppDatabase> {
  $CareRemindersTable get careReminders => attachedDatabase.careReminders;
  CareReminderDaoManager get managers => CareReminderDaoManager(this);
}

class CareReminderDaoManager {
  final _$CareReminderDaoMixin _db;
  CareReminderDaoManager(this._db);
  $$CareRemindersTableTableManager get careReminders =>
      $$CareRemindersTableTableManager(_db.attachedDatabase, _db.careReminders);
}

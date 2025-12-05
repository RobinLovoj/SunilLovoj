// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_database.dart';

// ignore_for_file: type=lint
class $LocalImagesTable extends LocalImages
    with TableInfo<$LocalImagesTable, LocalImage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalImagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _filePathMeta =
      const VerificationMeta('filePath');
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
      'file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
      'tag', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, filePath, tag, customerId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_images';
  @override
  VerificationContext validateIntegrity(Insertable<LocalImage> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_path')) {
      context.handle(_filePathMeta,
          filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta));
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
          _tagMeta, tag.isAcceptableOrUnknown(data['tag']!, _tagMeta));
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalImage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalImage(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      filePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_path'])!,
      tag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tag'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $LocalImagesTable createAlias(String alias) {
    return $LocalImagesTable(attachedDatabase, alias);
  }
}

class LocalImage extends DataClass implements Insertable<LocalImage> {
  final int id;
  final String filePath;
  final String tag;
  final String? customerId;
  final DateTime createdAt;
  const LocalImage(
      {required this.id,
      required this.filePath,
      required this.tag,
      this.customerId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_path'] = Variable<String>(filePath);
    map['tag'] = Variable<String>(tag);
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<String>(customerId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LocalImagesCompanion toCompanion(bool nullToAbsent) {
    return LocalImagesCompanion(
      id: Value(id),
      filePath: Value(filePath),
      tag: Value(tag),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      createdAt: Value(createdAt),
    );
  }

  factory LocalImage.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalImage(
      id: serializer.fromJson<int>(json['id']),
      filePath: serializer.fromJson<String>(json['filePath']),
      tag: serializer.fromJson<String>(json['tag']),
      customerId: serializer.fromJson<String?>(json['customerId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'filePath': serializer.toJson<String>(filePath),
      'tag': serializer.toJson<String>(tag),
      'customerId': serializer.toJson<String?>(customerId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LocalImage copyWith(
          {int? id,
          String? filePath,
          String? tag,
          Value<String?> customerId = const Value.absent(),
          DateTime? createdAt}) =>
      LocalImage(
        id: id ?? this.id,
        filePath: filePath ?? this.filePath,
        tag: tag ?? this.tag,
        customerId: customerId.present ? customerId.value : this.customerId,
        createdAt: createdAt ?? this.createdAt,
      );
  LocalImage copyWithCompanion(LocalImagesCompanion data) {
    return LocalImage(
      id: data.id.present ? data.id.value : this.id,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      tag: data.tag.present ? data.tag.value : this.tag,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalImage(')
          ..write('id: $id, ')
          ..write('filePath: $filePath, ')
          ..write('tag: $tag, ')
          ..write('customerId: $customerId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, filePath, tag, customerId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalImage &&
          other.id == this.id &&
          other.filePath == this.filePath &&
          other.tag == this.tag &&
          other.customerId == this.customerId &&
          other.createdAt == this.createdAt);
}

class LocalImagesCompanion extends UpdateCompanion<LocalImage> {
  final Value<int> id;
  final Value<String> filePath;
  final Value<String> tag;
  final Value<String?> customerId;
  final Value<DateTime> createdAt;
  const LocalImagesCompanion({
    this.id = const Value.absent(),
    this.filePath = const Value.absent(),
    this.tag = const Value.absent(),
    this.customerId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LocalImagesCompanion.insert({
    this.id = const Value.absent(),
    required String filePath,
    required String tag,
    this.customerId = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : filePath = Value(filePath),
        tag = Value(tag);
  static Insertable<LocalImage> custom({
    Expression<int>? id,
    Expression<String>? filePath,
    Expression<String>? tag,
    Expression<String>? customerId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (filePath != null) 'file_path': filePath,
      if (tag != null) 'tag': tag,
      if (customerId != null) 'customer_id': customerId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LocalImagesCompanion copyWith(
      {Value<int>? id,
      Value<String>? filePath,
      Value<String>? tag,
      Value<String?>? customerId,
      Value<DateTime>? createdAt}) {
    return LocalImagesCompanion(
      id: id ?? this.id,
      filePath: filePath ?? this.filePath,
      tag: tag ?? this.tag,
      customerId: customerId ?? this.customerId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalImagesCompanion(')
          ..write('id: $id, ')
          ..write('filePath: $filePath, ')
          ..write('tag: $tag, ')
          ..write('customerId: $customerId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $LocalVideosTable extends LocalVideos
    with TableInfo<$LocalVideosTable, LocalVideo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalVideosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _filePathMeta =
      const VerificationMeta('filePath');
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
      'file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
      'tag', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, filePath, tag, customerId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_videos';
  @override
  VerificationContext validateIntegrity(Insertable<LocalVideo> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_path')) {
      context.handle(_filePathMeta,
          filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta));
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
          _tagMeta, tag.isAcceptableOrUnknown(data['tag']!, _tagMeta));
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalVideo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalVideo(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      filePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_path'])!,
      tag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tag'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $LocalVideosTable createAlias(String alias) {
    return $LocalVideosTable(attachedDatabase, alias);
  }
}

class LocalVideo extends DataClass implements Insertable<LocalVideo> {
  final int id;
  final String filePath;
  final String tag;
  final String? customerId;
  final DateTime createdAt;
  const LocalVideo(
      {required this.id,
      required this.filePath,
      required this.tag,
      this.customerId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_path'] = Variable<String>(filePath);
    map['tag'] = Variable<String>(tag);
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<String>(customerId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LocalVideosCompanion toCompanion(bool nullToAbsent) {
    return LocalVideosCompanion(
      id: Value(id),
      filePath: Value(filePath),
      tag: Value(tag),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      createdAt: Value(createdAt),
    );
  }

  factory LocalVideo.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalVideo(
      id: serializer.fromJson<int>(json['id']),
      filePath: serializer.fromJson<String>(json['filePath']),
      tag: serializer.fromJson<String>(json['tag']),
      customerId: serializer.fromJson<String?>(json['customerId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'filePath': serializer.toJson<String>(filePath),
      'tag': serializer.toJson<String>(tag),
      'customerId': serializer.toJson<String?>(customerId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LocalVideo copyWith(
          {int? id,
          String? filePath,
          String? tag,
          Value<String?> customerId = const Value.absent(),
          DateTime? createdAt}) =>
      LocalVideo(
        id: id ?? this.id,
        filePath: filePath ?? this.filePath,
        tag: tag ?? this.tag,
        customerId: customerId.present ? customerId.value : this.customerId,
        createdAt: createdAt ?? this.createdAt,
      );
  LocalVideo copyWithCompanion(LocalVideosCompanion data) {
    return LocalVideo(
      id: data.id.present ? data.id.value : this.id,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      tag: data.tag.present ? data.tag.value : this.tag,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalVideo(')
          ..write('id: $id, ')
          ..write('filePath: $filePath, ')
          ..write('tag: $tag, ')
          ..write('customerId: $customerId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, filePath, tag, customerId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalVideo &&
          other.id == this.id &&
          other.filePath == this.filePath &&
          other.tag == this.tag &&
          other.customerId == this.customerId &&
          other.createdAt == this.createdAt);
}

class LocalVideosCompanion extends UpdateCompanion<LocalVideo> {
  final Value<int> id;
  final Value<String> filePath;
  final Value<String> tag;
  final Value<String?> customerId;
  final Value<DateTime> createdAt;
  const LocalVideosCompanion({
    this.id = const Value.absent(),
    this.filePath = const Value.absent(),
    this.tag = const Value.absent(),
    this.customerId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LocalVideosCompanion.insert({
    this.id = const Value.absent(),
    required String filePath,
    required String tag,
    this.customerId = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : filePath = Value(filePath),
        tag = Value(tag);
  static Insertable<LocalVideo> custom({
    Expression<int>? id,
    Expression<String>? filePath,
    Expression<String>? tag,
    Expression<String>? customerId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (filePath != null) 'file_path': filePath,
      if (tag != null) 'tag': tag,
      if (customerId != null) 'customer_id': customerId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LocalVideosCompanion copyWith(
      {Value<int>? id,
      Value<String>? filePath,
      Value<String>? tag,
      Value<String?>? customerId,
      Value<DateTime>? createdAt}) {
    return LocalVideosCompanion(
      id: id ?? this.id,
      filePath: filePath ?? this.filePath,
      tag: tag ?? this.tag,
      customerId: customerId ?? this.customerId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalVideosCompanion(')
          ..write('id: $id, ')
          ..write('filePath: $filePath, ')
          ..write('tag: $tag, ')
          ..write('customerId: $customerId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $HandNotesTable extends HandNotes
    with TableInfo<$HandNotesTable, HandNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HandNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
      'tag', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, content, tag, customerId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hand_notes';
  @override
  VerificationContext validateIntegrity(Insertable<HandNote> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
          _tagMeta, tag.isAcceptableOrUnknown(data['tag']!, _tagMeta));
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HandNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HandNote(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content'])!,
      tag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tag'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $HandNotesTable createAlias(String alias) {
    return $HandNotesTable(attachedDatabase, alias);
  }
}

class HandNote extends DataClass implements Insertable<HandNote> {
  final int id;
  final String content;
  final String tag;
  final String customerId;
  final DateTime createdAt;
  const HandNote(
      {required this.id,
      required this.content,
      required this.tag,
      required this.customerId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content'] = Variable<String>(content);
    map['tag'] = Variable<String>(tag);
    map['customer_id'] = Variable<String>(customerId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  HandNotesCompanion toCompanion(bool nullToAbsent) {
    return HandNotesCompanion(
      id: Value(id),
      content: Value(content),
      tag: Value(tag),
      customerId: Value(customerId),
      createdAt: Value(createdAt),
    );
  }

  factory HandNote.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HandNote(
      id: serializer.fromJson<int>(json['id']),
      content: serializer.fromJson<String>(json['content']),
      tag: serializer.fromJson<String>(json['tag']),
      customerId: serializer.fromJson<String>(json['customerId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'content': serializer.toJson<String>(content),
      'tag': serializer.toJson<String>(tag),
      'customerId': serializer.toJson<String>(customerId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  HandNote copyWith(
          {int? id,
          String? content,
          String? tag,
          String? customerId,
          DateTime? createdAt}) =>
      HandNote(
        id: id ?? this.id,
        content: content ?? this.content,
        tag: tag ?? this.tag,
        customerId: customerId ?? this.customerId,
        createdAt: createdAt ?? this.createdAt,
      );
  HandNote copyWithCompanion(HandNotesCompanion data) {
    return HandNote(
      id: data.id.present ? data.id.value : this.id,
      content: data.content.present ? data.content.value : this.content,
      tag: data.tag.present ? data.tag.value : this.tag,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HandNote(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('tag: $tag, ')
          ..write('customerId: $customerId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, content, tag, customerId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HandNote &&
          other.id == this.id &&
          other.content == this.content &&
          other.tag == this.tag &&
          other.customerId == this.customerId &&
          other.createdAt == this.createdAt);
}

class HandNotesCompanion extends UpdateCompanion<HandNote> {
  final Value<int> id;
  final Value<String> content;
  final Value<String> tag;
  final Value<String> customerId;
  final Value<DateTime> createdAt;
  const HandNotesCompanion({
    this.id = const Value.absent(),
    this.content = const Value.absent(),
    this.tag = const Value.absent(),
    this.customerId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  HandNotesCompanion.insert({
    this.id = const Value.absent(),
    required String content,
    required String tag,
    required String customerId,
    this.createdAt = const Value.absent(),
  })  : content = Value(content),
        tag = Value(tag),
        customerId = Value(customerId);
  static Insertable<HandNote> custom({
    Expression<int>? id,
    Expression<String>? content,
    Expression<String>? tag,
    Expression<String>? customerId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (content != null) 'content': content,
      if (tag != null) 'tag': tag,
      if (customerId != null) 'customer_id': customerId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  HandNotesCompanion copyWith(
      {Value<int>? id,
      Value<String>? content,
      Value<String>? tag,
      Value<String>? customerId,
      Value<DateTime>? createdAt}) {
    return HandNotesCompanion(
      id: id ?? this.id,
      content: content ?? this.content,
      tag: tag ?? this.tag,
      customerId: customerId ?? this.customerId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HandNotesCompanion(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('tag: $tag, ')
          ..write('customerId: $customerId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $LocalVoiceTable extends LocalVoice
    with TableInfo<$LocalVoiceTable, LocalVoiceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalVoiceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _filePathMeta =
      const VerificationMeta('filePath');
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
      'file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
      'tag', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, filePath, tag, customerId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_voice';
  @override
  VerificationContext validateIntegrity(Insertable<LocalVoiceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_path')) {
      context.handle(_filePathMeta,
          filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta));
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
          _tagMeta, tag.isAcceptableOrUnknown(data['tag']!, _tagMeta));
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalVoiceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalVoiceData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      filePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_path'])!,
      tag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tag'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $LocalVoiceTable createAlias(String alias) {
    return $LocalVoiceTable(attachedDatabase, alias);
  }
}

class LocalVoiceData extends DataClass implements Insertable<LocalVoiceData> {
  final int id;
  final String filePath;
  final String tag;
  final String? customerId;
  final DateTime createdAt;
  const LocalVoiceData(
      {required this.id,
      required this.filePath,
      required this.tag,
      this.customerId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_path'] = Variable<String>(filePath);
    map['tag'] = Variable<String>(tag);
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<String>(customerId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LocalVoiceCompanion toCompanion(bool nullToAbsent) {
    return LocalVoiceCompanion(
      id: Value(id),
      filePath: Value(filePath),
      tag: Value(tag),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      createdAt: Value(createdAt),
    );
  }

  factory LocalVoiceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalVoiceData(
      id: serializer.fromJson<int>(json['id']),
      filePath: serializer.fromJson<String>(json['filePath']),
      tag: serializer.fromJson<String>(json['tag']),
      customerId: serializer.fromJson<String?>(json['customerId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'filePath': serializer.toJson<String>(filePath),
      'tag': serializer.toJson<String>(tag),
      'customerId': serializer.toJson<String?>(customerId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LocalVoiceData copyWith(
          {int? id,
          String? filePath,
          String? tag,
          Value<String?> customerId = const Value.absent(),
          DateTime? createdAt}) =>
      LocalVoiceData(
        id: id ?? this.id,
        filePath: filePath ?? this.filePath,
        tag: tag ?? this.tag,
        customerId: customerId.present ? customerId.value : this.customerId,
        createdAt: createdAt ?? this.createdAt,
      );
  LocalVoiceData copyWithCompanion(LocalVoiceCompanion data) {
    return LocalVoiceData(
      id: data.id.present ? data.id.value : this.id,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      tag: data.tag.present ? data.tag.value : this.tag,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalVoiceData(')
          ..write('id: $id, ')
          ..write('filePath: $filePath, ')
          ..write('tag: $tag, ')
          ..write('customerId: $customerId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, filePath, tag, customerId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalVoiceData &&
          other.id == this.id &&
          other.filePath == this.filePath &&
          other.tag == this.tag &&
          other.customerId == this.customerId &&
          other.createdAt == this.createdAt);
}

class LocalVoiceCompanion extends UpdateCompanion<LocalVoiceData> {
  final Value<int> id;
  final Value<String> filePath;
  final Value<String> tag;
  final Value<String?> customerId;
  final Value<DateTime> createdAt;
  const LocalVoiceCompanion({
    this.id = const Value.absent(),
    this.filePath = const Value.absent(),
    this.tag = const Value.absent(),
    this.customerId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LocalVoiceCompanion.insert({
    this.id = const Value.absent(),
    required String filePath,
    required String tag,
    this.customerId = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : filePath = Value(filePath),
        tag = Value(tag);
  static Insertable<LocalVoiceData> custom({
    Expression<int>? id,
    Expression<String>? filePath,
    Expression<String>? tag,
    Expression<String>? customerId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (filePath != null) 'file_path': filePath,
      if (tag != null) 'tag': tag,
      if (customerId != null) 'customer_id': customerId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LocalVoiceCompanion copyWith(
      {Value<int>? id,
      Value<String>? filePath,
      Value<String>? tag,
      Value<String?>? customerId,
      Value<DateTime>? createdAt}) {
    return LocalVoiceCompanion(
      id: id ?? this.id,
      filePath: filePath ?? this.filePath,
      tag: tag ?? this.tag,
      customerId: customerId ?? this.customerId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalVoiceCompanion(')
          ..write('id: $id, ')
          ..write('filePath: $filePath, ')
          ..write('tag: $tag, ')
          ..write('customerId: $customerId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$LocalDatabase extends GeneratedDatabase {
  _$LocalDatabase(QueryExecutor e) : super(e);
  $LocalDatabaseManager get managers => $LocalDatabaseManager(this);
  late final $LocalImagesTable localImages = $LocalImagesTable(this);
  late final $LocalVideosTable localVideos = $LocalVideosTable(this);
  late final $HandNotesTable handNotes = $HandNotesTable(this);
  late final $LocalVoiceTable localVoice = $LocalVoiceTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [localImages, localVideos, handNotes, localVoice];
}

typedef $$LocalImagesTableCreateCompanionBuilder = LocalImagesCompanion
    Function({
  Value<int> id,
  required String filePath,
  required String tag,
  Value<String?> customerId,
  Value<DateTime> createdAt,
});
typedef $$LocalImagesTableUpdateCompanionBuilder = LocalImagesCompanion
    Function({
  Value<int> id,
  Value<String> filePath,
  Value<String> tag,
  Value<String?> customerId,
  Value<DateTime> createdAt,
});

class $$LocalImagesTableFilterComposer
    extends Composer<_$LocalDatabase, $LocalImagesTable> {
  $$LocalImagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$LocalImagesTableOrderingComposer
    extends Composer<_$LocalDatabase, $LocalImagesTable> {
  $$LocalImagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$LocalImagesTableAnnotationComposer
    extends Composer<_$LocalDatabase, $LocalImagesTable> {
  $$LocalImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalImagesTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $LocalImagesTable,
    LocalImage,
    $$LocalImagesTableFilterComposer,
    $$LocalImagesTableOrderingComposer,
    $$LocalImagesTableAnnotationComposer,
    $$LocalImagesTableCreateCompanionBuilder,
    $$LocalImagesTableUpdateCompanionBuilder,
    (
      LocalImage,
      BaseReferences<_$LocalDatabase, $LocalImagesTable, LocalImage>
    ),
    LocalImage,
    PrefetchHooks Function()> {
  $$LocalImagesTableTableManager(_$LocalDatabase db, $LocalImagesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalImagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> filePath = const Value.absent(),
            Value<String> tag = const Value.absent(),
            Value<String?> customerId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              LocalImagesCompanion(
            id: id,
            filePath: filePath,
            tag: tag,
            customerId: customerId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String filePath,
            required String tag,
            Value<String?> customerId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              LocalImagesCompanion.insert(
            id: id,
            filePath: filePath,
            tag: tag,
            customerId: customerId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalImagesTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $LocalImagesTable,
    LocalImage,
    $$LocalImagesTableFilterComposer,
    $$LocalImagesTableOrderingComposer,
    $$LocalImagesTableAnnotationComposer,
    $$LocalImagesTableCreateCompanionBuilder,
    $$LocalImagesTableUpdateCompanionBuilder,
    (
      LocalImage,
      BaseReferences<_$LocalDatabase, $LocalImagesTable, LocalImage>
    ),
    LocalImage,
    PrefetchHooks Function()>;
typedef $$LocalVideosTableCreateCompanionBuilder = LocalVideosCompanion
    Function({
  Value<int> id,
  required String filePath,
  required String tag,
  Value<String?> customerId,
  Value<DateTime> createdAt,
});
typedef $$LocalVideosTableUpdateCompanionBuilder = LocalVideosCompanion
    Function({
  Value<int> id,
  Value<String> filePath,
  Value<String> tag,
  Value<String?> customerId,
  Value<DateTime> createdAt,
});

class $$LocalVideosTableFilterComposer
    extends Composer<_$LocalDatabase, $LocalVideosTable> {
  $$LocalVideosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$LocalVideosTableOrderingComposer
    extends Composer<_$LocalDatabase, $LocalVideosTable> {
  $$LocalVideosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$LocalVideosTableAnnotationComposer
    extends Composer<_$LocalDatabase, $LocalVideosTable> {
  $$LocalVideosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalVideosTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $LocalVideosTable,
    LocalVideo,
    $$LocalVideosTableFilterComposer,
    $$LocalVideosTableOrderingComposer,
    $$LocalVideosTableAnnotationComposer,
    $$LocalVideosTableCreateCompanionBuilder,
    $$LocalVideosTableUpdateCompanionBuilder,
    (
      LocalVideo,
      BaseReferences<_$LocalDatabase, $LocalVideosTable, LocalVideo>
    ),
    LocalVideo,
    PrefetchHooks Function()> {
  $$LocalVideosTableTableManager(_$LocalDatabase db, $LocalVideosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalVideosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalVideosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalVideosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> filePath = const Value.absent(),
            Value<String> tag = const Value.absent(),
            Value<String?> customerId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              LocalVideosCompanion(
            id: id,
            filePath: filePath,
            tag: tag,
            customerId: customerId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String filePath,
            required String tag,
            Value<String?> customerId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              LocalVideosCompanion.insert(
            id: id,
            filePath: filePath,
            tag: tag,
            customerId: customerId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalVideosTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $LocalVideosTable,
    LocalVideo,
    $$LocalVideosTableFilterComposer,
    $$LocalVideosTableOrderingComposer,
    $$LocalVideosTableAnnotationComposer,
    $$LocalVideosTableCreateCompanionBuilder,
    $$LocalVideosTableUpdateCompanionBuilder,
    (
      LocalVideo,
      BaseReferences<_$LocalDatabase, $LocalVideosTable, LocalVideo>
    ),
    LocalVideo,
    PrefetchHooks Function()>;
typedef $$HandNotesTableCreateCompanionBuilder = HandNotesCompanion Function({
  Value<int> id,
  required String content,
  required String tag,
  required String customerId,
  Value<DateTime> createdAt,
});
typedef $$HandNotesTableUpdateCompanionBuilder = HandNotesCompanion Function({
  Value<int> id,
  Value<String> content,
  Value<String> tag,
  Value<String> customerId,
  Value<DateTime> createdAt,
});

class $$HandNotesTableFilterComposer
    extends Composer<_$LocalDatabase, $HandNotesTable> {
  $$HandNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$HandNotesTableOrderingComposer
    extends Composer<_$LocalDatabase, $HandNotesTable> {
  $$HandNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$HandNotesTableAnnotationComposer
    extends Composer<_$LocalDatabase, $HandNotesTable> {
  $$HandNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$HandNotesTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $HandNotesTable,
    HandNote,
    $$HandNotesTableFilterComposer,
    $$HandNotesTableOrderingComposer,
    $$HandNotesTableAnnotationComposer,
    $$HandNotesTableCreateCompanionBuilder,
    $$HandNotesTableUpdateCompanionBuilder,
    (HandNote, BaseReferences<_$LocalDatabase, $HandNotesTable, HandNote>),
    HandNote,
    PrefetchHooks Function()> {
  $$HandNotesTableTableManager(_$LocalDatabase db, $HandNotesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HandNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HandNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HandNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> content = const Value.absent(),
            Value<String> tag = const Value.absent(),
            Value<String> customerId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              HandNotesCompanion(
            id: id,
            content: content,
            tag: tag,
            customerId: customerId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String content,
            required String tag,
            required String customerId,
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              HandNotesCompanion.insert(
            id: id,
            content: content,
            tag: tag,
            customerId: customerId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HandNotesTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $HandNotesTable,
    HandNote,
    $$HandNotesTableFilterComposer,
    $$HandNotesTableOrderingComposer,
    $$HandNotesTableAnnotationComposer,
    $$HandNotesTableCreateCompanionBuilder,
    $$HandNotesTableUpdateCompanionBuilder,
    (HandNote, BaseReferences<_$LocalDatabase, $HandNotesTable, HandNote>),
    HandNote,
    PrefetchHooks Function()>;
typedef $$LocalVoiceTableCreateCompanionBuilder = LocalVoiceCompanion Function({
  Value<int> id,
  required String filePath,
  required String tag,
  Value<String?> customerId,
  Value<DateTime> createdAt,
});
typedef $$LocalVoiceTableUpdateCompanionBuilder = LocalVoiceCompanion Function({
  Value<int> id,
  Value<String> filePath,
  Value<String> tag,
  Value<String?> customerId,
  Value<DateTime> createdAt,
});

class $$LocalVoiceTableFilterComposer
    extends Composer<_$LocalDatabase, $LocalVoiceTable> {
  $$LocalVoiceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$LocalVoiceTableOrderingComposer
    extends Composer<_$LocalDatabase, $LocalVoiceTable> {
  $$LocalVoiceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get filePath => $composableBuilder(
      column: $table.filePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$LocalVoiceTableAnnotationComposer
    extends Composer<_$LocalDatabase, $LocalVoiceTable> {
  $$LocalVoiceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalVoiceTableTableManager extends RootTableManager<
    _$LocalDatabase,
    $LocalVoiceTable,
    LocalVoiceData,
    $$LocalVoiceTableFilterComposer,
    $$LocalVoiceTableOrderingComposer,
    $$LocalVoiceTableAnnotationComposer,
    $$LocalVoiceTableCreateCompanionBuilder,
    $$LocalVoiceTableUpdateCompanionBuilder,
    (
      LocalVoiceData,
      BaseReferences<_$LocalDatabase, $LocalVoiceTable, LocalVoiceData>
    ),
    LocalVoiceData,
    PrefetchHooks Function()> {
  $$LocalVoiceTableTableManager(_$LocalDatabase db, $LocalVoiceTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalVoiceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalVoiceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalVoiceTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> filePath = const Value.absent(),
            Value<String> tag = const Value.absent(),
            Value<String?> customerId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              LocalVoiceCompanion(
            id: id,
            filePath: filePath,
            tag: tag,
            customerId: customerId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String filePath,
            required String tag,
            Value<String?> customerId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              LocalVoiceCompanion.insert(
            id: id,
            filePath: filePath,
            tag: tag,
            customerId: customerId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalVoiceTableProcessedTableManager = ProcessedTableManager<
    _$LocalDatabase,
    $LocalVoiceTable,
    LocalVoiceData,
    $$LocalVoiceTableFilterComposer,
    $$LocalVoiceTableOrderingComposer,
    $$LocalVoiceTableAnnotationComposer,
    $$LocalVoiceTableCreateCompanionBuilder,
    $$LocalVoiceTableUpdateCompanionBuilder,
    (
      LocalVoiceData,
      BaseReferences<_$LocalDatabase, $LocalVoiceTable, LocalVoiceData>
    ),
    LocalVoiceData,
    PrefetchHooks Function()>;

class $LocalDatabaseManager {
  final _$LocalDatabase _db;
  $LocalDatabaseManager(this._db);
  $$LocalImagesTableTableManager get localImages =>
      $$LocalImagesTableTableManager(_db, _db.localImages);
  $$LocalVideosTableTableManager get localVideos =>
      $$LocalVideosTableTableManager(_db, _db.localVideos);
  $$HandNotesTableTableManager get handNotes =>
      $$HandNotesTableTableManager(_db, _db.handNotes);
  $$LocalVoiceTableTableManager get localVoice =>
      $$LocalVoiceTableTableManager(_db, _db.localVoice);
}

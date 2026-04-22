// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DraftsTable extends Drafts with TableInfo<$DraftsTable, Draft> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _managerMeta =
      const VerificationMeta('manager');
  @override
  late final GeneratedColumn<String> manager = GeneratedColumn<String>(
      'manager', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _playstyleMeta =
      const VerificationMeta('playstyle');
  @override
  late final GeneratedColumn<String> playstyle = GeneratedColumn<String>(
      'playstyle', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
      'rating', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _startersMeta =
      const VerificationMeta('starters');
  @override
  late final GeneratedColumn<String> starters = GeneratedColumn<String>(
      'starters', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _benchMeta = const VerificationMeta('bench');
  @override
  late final GeneratedColumn<String> bench = GeneratedColumn<String>(
      'bench', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
      'server_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        manager,
        playstyle,
        rating,
        date,
        starters,
        bench,
        serverId,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drafts';
  @override
  VerificationContext validateIntegrity(Insertable<Draft> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('manager')) {
      context.handle(_managerMeta,
          manager.isAcceptableOrUnknown(data['manager']!, _managerMeta));
    } else if (isInserting) {
      context.missing(_managerMeta);
    }
    if (data.containsKey('playstyle')) {
      context.handle(_playstyleMeta,
          playstyle.isAcceptableOrUnknown(data['playstyle']!, _playstyleMeta));
    } else if (isInserting) {
      context.missing(_playstyleMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(_ratingMeta,
          rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta));
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('starters')) {
      context.handle(_startersMeta,
          starters.isAcceptableOrUnknown(data['starters']!, _startersMeta));
    } else if (isInserting) {
      context.missing(_startersMeta);
    }
    if (data.containsKey('bench')) {
      context.handle(
          _benchMeta, bench.isAcceptableOrUnknown(data['bench']!, _benchMeta));
    } else if (isInserting) {
      context.missing(_benchMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Draft map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Draft(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      manager: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}manager'])!,
      playstyle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}playstyle'])!,
      rating: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rating'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      starters: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}starters'])!,
      bench: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bench'])!,
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}server_id']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $DraftsTable createAlias(String alias) {
    return $DraftsTable(attachedDatabase, alias);
  }
}

class Draft extends DataClass implements Insertable<Draft> {
  final int id;
  final String name;
  final String manager;
  final String playstyle;
  final double rating;
  final DateTime date;
  final String starters;
  final String bench;
  final int? serverId;
  final int syncStatus;
  const Draft(
      {required this.id,
      required this.name,
      required this.manager,
      required this.playstyle,
      required this.rating,
      required this.date,
      required this.starters,
      required this.bench,
      this.serverId,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['manager'] = Variable<String>(manager);
    map['playstyle'] = Variable<String>(playstyle);
    map['rating'] = Variable<double>(rating);
    map['date'] = Variable<DateTime>(date);
    map['starters'] = Variable<String>(starters);
    map['bench'] = Variable<String>(bench);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    map['sync_status'] = Variable<int>(syncStatus);
    return map;
  }

  DraftsCompanion toCompanion(bool nullToAbsent) {
    return DraftsCompanion(
      id: Value(id),
      name: Value(name),
      manager: Value(manager),
      playstyle: Value(playstyle),
      rating: Value(rating),
      date: Value(date),
      starters: Value(starters),
      bench: Value(bench),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      syncStatus: Value(syncStatus),
    );
  }

  factory Draft.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Draft(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      manager: serializer.fromJson<String>(json['manager']),
      playstyle: serializer.fromJson<String>(json['playstyle']),
      rating: serializer.fromJson<double>(json['rating']),
      date: serializer.fromJson<DateTime>(json['date']),
      starters: serializer.fromJson<String>(json['starters']),
      bench: serializer.fromJson<String>(json['bench']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'manager': serializer.toJson<String>(manager),
      'playstyle': serializer.toJson<String>(playstyle),
      'rating': serializer.toJson<double>(rating),
      'date': serializer.toJson<DateTime>(date),
      'starters': serializer.toJson<String>(starters),
      'bench': serializer.toJson<String>(bench),
      'serverId': serializer.toJson<int?>(serverId),
      'syncStatus': serializer.toJson<int>(syncStatus),
    };
  }

  Draft copyWith(
          {int? id,
          String? name,
          String? manager,
          String? playstyle,
          double? rating,
          DateTime? date,
          String? starters,
          String? bench,
          Value<int?> serverId = const Value.absent(),
          int? syncStatus}) =>
      Draft(
        id: id ?? this.id,
        name: name ?? this.name,
        manager: manager ?? this.manager,
        playstyle: playstyle ?? this.playstyle,
        rating: rating ?? this.rating,
        date: date ?? this.date,
        starters: starters ?? this.starters,
        bench: bench ?? this.bench,
        serverId: serverId.present ? serverId.value : this.serverId,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  Draft copyWithCompanion(DraftsCompanion data) {
    return Draft(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      manager: data.manager.present ? data.manager.value : this.manager,
      playstyle: data.playstyle.present ? data.playstyle.value : this.playstyle,
      rating: data.rating.present ? data.rating.value : this.rating,
      date: data.date.present ? data.date.value : this.date,
      starters: data.starters.present ? data.starters.value : this.starters,
      bench: data.bench.present ? data.bench.value : this.bench,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Draft(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('manager: $manager, ')
          ..write('playstyle: $playstyle, ')
          ..write('rating: $rating, ')
          ..write('date: $date, ')
          ..write('starters: $starters, ')
          ..write('bench: $bench, ')
          ..write('serverId: $serverId, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, manager, playstyle, rating, date,
      starters, bench, serverId, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Draft &&
          other.id == this.id &&
          other.name == this.name &&
          other.manager == this.manager &&
          other.playstyle == this.playstyle &&
          other.rating == this.rating &&
          other.date == this.date &&
          other.starters == this.starters &&
          other.bench == this.bench &&
          other.serverId == this.serverId &&
          other.syncStatus == this.syncStatus);
}

class DraftsCompanion extends UpdateCompanion<Draft> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> manager;
  final Value<String> playstyle;
  final Value<double> rating;
  final Value<DateTime> date;
  final Value<String> starters;
  final Value<String> bench;
  final Value<int?> serverId;
  final Value<int> syncStatus;
  const DraftsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.manager = const Value.absent(),
    this.playstyle = const Value.absent(),
    this.rating = const Value.absent(),
    this.date = const Value.absent(),
    this.starters = const Value.absent(),
    this.bench = const Value.absent(),
    this.serverId = const Value.absent(),
    this.syncStatus = const Value.absent(),
  });
  DraftsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String manager,
    required String playstyle,
    required double rating,
    required DateTime date,
    required String starters,
    required String bench,
    this.serverId = const Value.absent(),
    this.syncStatus = const Value.absent(),
  })  : name = Value(name),
        manager = Value(manager),
        playstyle = Value(playstyle),
        rating = Value(rating),
        date = Value(date),
        starters = Value(starters),
        bench = Value(bench);
  static Insertable<Draft> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? manager,
    Expression<String>? playstyle,
    Expression<double>? rating,
    Expression<DateTime>? date,
    Expression<String>? starters,
    Expression<String>? bench,
    Expression<int>? serverId,
    Expression<int>? syncStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (manager != null) 'manager': manager,
      if (playstyle != null) 'playstyle': playstyle,
      if (rating != null) 'rating': rating,
      if (date != null) 'date': date,
      if (starters != null) 'starters': starters,
      if (bench != null) 'bench': bench,
      if (serverId != null) 'server_id': serverId,
      if (syncStatus != null) 'sync_status': syncStatus,
    });
  }

  DraftsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? manager,
      Value<String>? playstyle,
      Value<double>? rating,
      Value<DateTime>? date,
      Value<String>? starters,
      Value<String>? bench,
      Value<int?>? serverId,
      Value<int>? syncStatus}) {
    return DraftsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      manager: manager ?? this.manager,
      playstyle: playstyle ?? this.playstyle,
      rating: rating ?? this.rating,
      date: date ?? this.date,
      starters: starters ?? this.starters,
      bench: bench ?? this.bench,
      serverId: serverId ?? this.serverId,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (manager.present) {
      map['manager'] = Variable<String>(manager.value);
    }
    if (playstyle.present) {
      map['playstyle'] = Variable<String>(playstyle.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (starters.present) {
      map['starters'] = Variable<String>(starters.value);
    }
    if (bench.present) {
      map['bench'] = Variable<String>(bench.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DraftsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('manager: $manager, ')
          ..write('playstyle: $playstyle, ')
          ..write('rating: $rating, ')
          ..write('date: $date, ')
          ..write('starters: $starters, ')
          ..write('bench: $bench, ')
          ..write('serverId: $serverId, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }
}

class $PlayersTable extends Players with TableInfo<$PlayersTable, LocalPlayer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlayersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _positionMeta =
      const VerificationMeta('position');
  @override
  late final GeneratedColumn<String> position = GeneratedColumn<String>(
      'position', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
      'rating', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _clubMeta = const VerificationMeta('club');
  @override
  late final GeneratedColumn<String> club = GeneratedColumn<String>(
      'club', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nationMeta = const VerificationMeta('nation');
  @override
  late final GeneratedColumn<String> nation = GeneratedColumn<String>(
      'nation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _imageUrlMeta =
      const VerificationMeta('imageUrl');
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
      'image_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, position, rating, club, nation, imageUrl];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'players';
  @override
  VerificationContext validateIntegrity(Insertable<LocalPlayer> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('position')) {
      context.handle(_positionMeta,
          position.isAcceptableOrUnknown(data['position']!, _positionMeta));
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(_ratingMeta,
          rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta));
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('club')) {
      context.handle(
          _clubMeta, club.isAcceptableOrUnknown(data['club']!, _clubMeta));
    } else if (isInserting) {
      context.missing(_clubMeta);
    }
    if (data.containsKey('nation')) {
      context.handle(_nationMeta,
          nation.isAcceptableOrUnknown(data['nation']!, _nationMeta));
    } else if (isInserting) {
      context.missing(_nationMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(_imageUrlMeta,
          imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta));
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalPlayer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPlayer(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      position: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}position'])!,
      rating: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rating'])!,
      club: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}club'])!,
      nation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nation'])!,
      imageUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_url'])!,
    );
  }

  @override
  $PlayersTable createAlias(String alias) {
    return $PlayersTable(attachedDatabase, alias);
  }
}

class LocalPlayer extends DataClass implements Insertable<LocalPlayer> {
  final int id;
  final String name;
  final String position;
  final int rating;
  final String club;
  final String nation;
  final String imageUrl;
  const LocalPlayer(
      {required this.id,
      required this.name,
      required this.position,
      required this.rating,
      required this.club,
      required this.nation,
      required this.imageUrl});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['position'] = Variable<String>(position);
    map['rating'] = Variable<int>(rating);
    map['club'] = Variable<String>(club);
    map['nation'] = Variable<String>(nation);
    map['image_url'] = Variable<String>(imageUrl);
    return map;
  }

  PlayersCompanion toCompanion(bool nullToAbsent) {
    return PlayersCompanion(
      id: Value(id),
      name: Value(name),
      position: Value(position),
      rating: Value(rating),
      club: Value(club),
      nation: Value(nation),
      imageUrl: Value(imageUrl),
    );
  }

  factory LocalPlayer.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPlayer(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      position: serializer.fromJson<String>(json['position']),
      rating: serializer.fromJson<int>(json['rating']),
      club: serializer.fromJson<String>(json['club']),
      nation: serializer.fromJson<String>(json['nation']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'position': serializer.toJson<String>(position),
      'rating': serializer.toJson<int>(rating),
      'club': serializer.toJson<String>(club),
      'nation': serializer.toJson<String>(nation),
      'imageUrl': serializer.toJson<String>(imageUrl),
    };
  }

  LocalPlayer copyWith(
          {int? id,
          String? name,
          String? position,
          int? rating,
          String? club,
          String? nation,
          String? imageUrl}) =>
      LocalPlayer(
        id: id ?? this.id,
        name: name ?? this.name,
        position: position ?? this.position,
        rating: rating ?? this.rating,
        club: club ?? this.club,
        nation: nation ?? this.nation,
        imageUrl: imageUrl ?? this.imageUrl,
      );
  LocalPlayer copyWithCompanion(PlayersCompanion data) {
    return LocalPlayer(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      position: data.position.present ? data.position.value : this.position,
      rating: data.rating.present ? data.rating.value : this.rating,
      club: data.club.present ? data.club.value : this.club,
      nation: data.nation.present ? data.nation.value : this.nation,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPlayer(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('position: $position, ')
          ..write('rating: $rating, ')
          ..write('club: $club, ')
          ..write('nation: $nation, ')
          ..write('imageUrl: $imageUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, position, rating, club, nation, imageUrl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPlayer &&
          other.id == this.id &&
          other.name == this.name &&
          other.position == this.position &&
          other.rating == this.rating &&
          other.club == this.club &&
          other.nation == this.nation &&
          other.imageUrl == this.imageUrl);
}

class PlayersCompanion extends UpdateCompanion<LocalPlayer> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> position;
  final Value<int> rating;
  final Value<String> club;
  final Value<String> nation;
  final Value<String> imageUrl;
  const PlayersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.position = const Value.absent(),
    this.rating = const Value.absent(),
    this.club = const Value.absent(),
    this.nation = const Value.absent(),
    this.imageUrl = const Value.absent(),
  });
  PlayersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String position,
    required int rating,
    required String club,
    required String nation,
    required String imageUrl,
  })  : name = Value(name),
        position = Value(position),
        rating = Value(rating),
        club = Value(club),
        nation = Value(nation),
        imageUrl = Value(imageUrl);
  static Insertable<LocalPlayer> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? position,
    Expression<int>? rating,
    Expression<String>? club,
    Expression<String>? nation,
    Expression<String>? imageUrl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (position != null) 'position': position,
      if (rating != null) 'rating': rating,
      if (club != null) 'club': club,
      if (nation != null) 'nation': nation,
      if (imageUrl != null) 'image_url': imageUrl,
    });
  }

  PlayersCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? position,
      Value<int>? rating,
      Value<String>? club,
      Value<String>? nation,
      Value<String>? imageUrl}) {
    return PlayersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      position: position ?? this.position,
      rating: rating ?? this.rating,
      club: club ?? this.club,
      nation: nation ?? this.nation,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (position.present) {
      map['position'] = Variable<String>(position.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (club.present) {
      map['club'] = Variable<String>(club.value);
    }
    if (nation.present) {
      map['nation'] = Variable<String>(nation.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlayersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('position: $position, ')
          ..write('rating: $rating, ')
          ..write('club: $club, ')
          ..write('nation: $nation, ')
          ..write('imageUrl: $imageUrl')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DraftsTable drafts = $DraftsTable(this);
  late final $PlayersTable players = $PlayersTable(this);
  late final DraftDao draftDao = DraftDao(this as AppDatabase);
  late final PlayerDao playerDao = PlayerDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [drafts, players];
}

typedef $$DraftsTableCreateCompanionBuilder = DraftsCompanion Function({
  Value<int> id,
  required String name,
  required String manager,
  required String playstyle,
  required double rating,
  required DateTime date,
  required String starters,
  required String bench,
  Value<int?> serverId,
  Value<int> syncStatus,
});
typedef $$DraftsTableUpdateCompanionBuilder = DraftsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> manager,
  Value<String> playstyle,
  Value<double> rating,
  Value<DateTime> date,
  Value<String> starters,
  Value<String> bench,
  Value<int?> serverId,
  Value<int> syncStatus,
});

class $$DraftsTableFilterComposer
    extends Composer<_$AppDatabase, $DraftsTable> {
  $$DraftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get manager => $composableBuilder(
      column: $table.manager, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get playstyle => $composableBuilder(
      column: $table.playstyle, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get starters => $composableBuilder(
      column: $table.starters, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bench => $composableBuilder(
      column: $table.bench, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$DraftsTableOrderingComposer
    extends Composer<_$AppDatabase, $DraftsTable> {
  $$DraftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get manager => $composableBuilder(
      column: $table.manager, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get playstyle => $composableBuilder(
      column: $table.playstyle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get starters => $composableBuilder(
      column: $table.starters, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bench => $composableBuilder(
      column: $table.bench, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$DraftsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DraftsTable> {
  $$DraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get manager =>
      $composableBuilder(column: $table.manager, builder: (column) => column);

  GeneratedColumn<String> get playstyle =>
      $composableBuilder(column: $table.playstyle, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get starters =>
      $composableBuilder(column: $table.starters, builder: (column) => column);

  GeneratedColumn<String> get bench =>
      $composableBuilder(column: $table.bench, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);
}

class $$DraftsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DraftsTable,
    Draft,
    $$DraftsTableFilterComposer,
    $$DraftsTableOrderingComposer,
    $$DraftsTableAnnotationComposer,
    $$DraftsTableCreateCompanionBuilder,
    $$DraftsTableUpdateCompanionBuilder,
    (Draft, BaseReferences<_$AppDatabase, $DraftsTable, Draft>),
    Draft,
    PrefetchHooks Function()> {
  $$DraftsTableTableManager(_$AppDatabase db, $DraftsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> manager = const Value.absent(),
            Value<String> playstyle = const Value.absent(),
            Value<double> rating = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String> starters = const Value.absent(),
            Value<String> bench = const Value.absent(),
            Value<int?> serverId = const Value.absent(),
            Value<int> syncStatus = const Value.absent(),
          }) =>
              DraftsCompanion(
            id: id,
            name: name,
            manager: manager,
            playstyle: playstyle,
            rating: rating,
            date: date,
            starters: starters,
            bench: bench,
            serverId: serverId,
            syncStatus: syncStatus,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String manager,
            required String playstyle,
            required double rating,
            required DateTime date,
            required String starters,
            required String bench,
            Value<int?> serverId = const Value.absent(),
            Value<int> syncStatus = const Value.absent(),
          }) =>
              DraftsCompanion.insert(
            id: id,
            name: name,
            manager: manager,
            playstyle: playstyle,
            rating: rating,
            date: date,
            starters: starters,
            bench: bench,
            serverId: serverId,
            syncStatus: syncStatus,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DraftsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DraftsTable,
    Draft,
    $$DraftsTableFilterComposer,
    $$DraftsTableOrderingComposer,
    $$DraftsTableAnnotationComposer,
    $$DraftsTableCreateCompanionBuilder,
    $$DraftsTableUpdateCompanionBuilder,
    (Draft, BaseReferences<_$AppDatabase, $DraftsTable, Draft>),
    Draft,
    PrefetchHooks Function()>;
typedef $$PlayersTableCreateCompanionBuilder = PlayersCompanion Function({
  Value<int> id,
  required String name,
  required String position,
  required int rating,
  required String club,
  required String nation,
  required String imageUrl,
});
typedef $$PlayersTableUpdateCompanionBuilder = PlayersCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> position,
  Value<int> rating,
  Value<String> club,
  Value<String> nation,
  Value<String> imageUrl,
});

class $$PlayersTableFilterComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get club => $composableBuilder(
      column: $table.club, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nation => $composableBuilder(
      column: $table.nation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnFilters(column));
}

class $$PlayersTableOrderingComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get club => $composableBuilder(
      column: $table.club, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nation => $composableBuilder(
      column: $table.nation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnOrderings(column));
}

class $$PlayersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get club =>
      $composableBuilder(column: $table.club, builder: (column) => column);

  GeneratedColumn<String> get nation =>
      $composableBuilder(column: $table.nation, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);
}

class $$PlayersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlayersTable,
    LocalPlayer,
    $$PlayersTableFilterComposer,
    $$PlayersTableOrderingComposer,
    $$PlayersTableAnnotationComposer,
    $$PlayersTableCreateCompanionBuilder,
    $$PlayersTableUpdateCompanionBuilder,
    (LocalPlayer, BaseReferences<_$AppDatabase, $PlayersTable, LocalPlayer>),
    LocalPlayer,
    PrefetchHooks Function()> {
  $$PlayersTableTableManager(_$AppDatabase db, $PlayersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlayersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlayersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlayersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> position = const Value.absent(),
            Value<int> rating = const Value.absent(),
            Value<String> club = const Value.absent(),
            Value<String> nation = const Value.absent(),
            Value<String> imageUrl = const Value.absent(),
          }) =>
              PlayersCompanion(
            id: id,
            name: name,
            position: position,
            rating: rating,
            club: club,
            nation: nation,
            imageUrl: imageUrl,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String position,
            required int rating,
            required String club,
            required String nation,
            required String imageUrl,
          }) =>
              PlayersCompanion.insert(
            id: id,
            name: name,
            position: position,
            rating: rating,
            club: club,
            nation: nation,
            imageUrl: imageUrl,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PlayersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PlayersTable,
    LocalPlayer,
    $$PlayersTableFilterComposer,
    $$PlayersTableOrderingComposer,
    $$PlayersTableAnnotationComposer,
    $$PlayersTableCreateCompanionBuilder,
    $$PlayersTableUpdateCompanionBuilder,
    (LocalPlayer, BaseReferences<_$AppDatabase, $PlayersTable, LocalPlayer>),
    LocalPlayer,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DraftsTableTableManager get drafts =>
      $$DraftsTableTableManager(_db, _db.drafts);
  $$PlayersTableTableManager get players =>
      $$PlayersTableTableManager(_db, _db.players);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_mom_disposition_data_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class PTPMOMDispositionDataDB extends _PTPMOMDispositionDataDB
    with RealmEntity, RealmObjectBase, RealmObject {
  PTPMOMDispositionDataDB(
    String id,
    String name,
    String actionCode, {
    Iterable<PTPMOMSubDispositionDataDB> subDispositionData = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'name', name);
    RealmObjectBase.set(this, 'actionCode', actionCode);
    RealmObjectBase.set<RealmList<PTPMOMSubDispositionDataDB>>(
        this,
        'subDispositionData',
        RealmList<PTPMOMSubDispositionDataDB>(subDispositionData));
  }

  PTPMOMDispositionDataDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get name => RealmObjectBase.get<String>(this, 'name') as String;
  @override
  set name(String value) => RealmObjectBase.set(this, 'name', value);

  @override
  String get actionCode =>
      RealmObjectBase.get<String>(this, 'actionCode') as String;
  @override
  set actionCode(String value) =>
      RealmObjectBase.set(this, 'actionCode', value);

  @override
  RealmList<PTPMOMSubDispositionDataDB> get subDispositionData =>
      RealmObjectBase.get<PTPMOMSubDispositionDataDB>(
          this, 'subDispositionData') as RealmList<PTPMOMSubDispositionDataDB>;
  @override
  set subDispositionData(
          covariant RealmList<PTPMOMSubDispositionDataDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  Stream<RealmObjectChanges<PTPMOMDispositionDataDB>> get changes =>
      RealmObjectBase.getChanges<PTPMOMDispositionDataDB>(this);

  @override
  PTPMOMDispositionDataDB freeze() =>
      RealmObjectBase.freezeObject<PTPMOMDispositionDataDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(PTPMOMDispositionDataDB._);
    return const SchemaObject(ObjectType.realmObject, PTPMOMDispositionDataDB,
        'PTPMOMDispositionDataDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('name', RealmPropertyType.string),
      SchemaProperty('actionCode', RealmPropertyType.string),
      SchemaProperty('subDispositionData', RealmPropertyType.object,
          linkTarget: 'PTPMOMSubDispositionDataDB',
          collectionType: RealmCollectionType.list),
    ]);
  }
}

class PTPMOMSubDispositionDataDB extends _PTPMOMSubDispositionDataDB
    with RealmEntity, RealmObjectBase, RealmObject {
  PTPMOMSubDispositionDataDB(
    String id,
    String name,
    String actionCode,
    String contactMode,
    int autoFollowupDays,
    bool autoFollowupUnpaid,
    bool autoFollowupMonthEnd,
    bool enableSupervisorFlag,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'name', name);
    RealmObjectBase.set(this, 'actionCode', actionCode);
    RealmObjectBase.set(this, 'contactMode', contactMode);
    RealmObjectBase.set(this, 'autoFollowupDays', autoFollowupDays);
    RealmObjectBase.set(this, 'autoFollowupUnpaid', autoFollowupUnpaid);
    RealmObjectBase.set(this, 'autoFollowupMonthEnd', autoFollowupMonthEnd);
    RealmObjectBase.set(this, 'enableSupervisorFlag', enableSupervisorFlag);
  }

  PTPMOMSubDispositionDataDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get name => RealmObjectBase.get<String>(this, 'name') as String;
  @override
  set name(String value) => RealmObjectBase.set(this, 'name', value);

  @override
  String get actionCode =>
      RealmObjectBase.get<String>(this, 'actionCode') as String;
  @override
  set actionCode(String value) =>
      RealmObjectBase.set(this, 'actionCode', value);

  @override
  String get contactMode =>
      RealmObjectBase.get<String>(this, 'contactMode') as String;
  @override
  set contactMode(String value) =>
      RealmObjectBase.set(this, 'contactMode', value);

  @override
  int get autoFollowupDays =>
      RealmObjectBase.get<int>(this, 'autoFollowupDays') as int;
  @override
  set autoFollowupDays(int value) =>
      RealmObjectBase.set(this, 'autoFollowupDays', value);

  @override
  bool get autoFollowupUnpaid =>
      RealmObjectBase.get<bool>(this, 'autoFollowupUnpaid') as bool;
  @override
  set autoFollowupUnpaid(bool value) =>
      RealmObjectBase.set(this, 'autoFollowupUnpaid', value);

  @override
  bool get autoFollowupMonthEnd =>
      RealmObjectBase.get<bool>(this, 'autoFollowupMonthEnd') as bool;
  @override
  set autoFollowupMonthEnd(bool value) =>
      RealmObjectBase.set(this, 'autoFollowupMonthEnd', value);

  @override
  bool get enableSupervisorFlag =>
      RealmObjectBase.get<bool>(this, 'enableSupervisorFlag') as bool;
  @override
  set enableSupervisorFlag(bool value) =>
      RealmObjectBase.set(this, 'enableSupervisorFlag', value);

  @override
  Stream<RealmObjectChanges<PTPMOMSubDispositionDataDB>> get changes =>
      RealmObjectBase.getChanges<PTPMOMSubDispositionDataDB>(this);

  @override
  PTPMOMSubDispositionDataDB freeze() =>
      RealmObjectBase.freezeObject<PTPMOMSubDispositionDataDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(PTPMOMSubDispositionDataDB._);
    return const SchemaObject(ObjectType.realmObject,
        PTPMOMSubDispositionDataDB, 'PTPMOMSubDispositionDataDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('name', RealmPropertyType.string),
      SchemaProperty('actionCode', RealmPropertyType.string),
      SchemaProperty('contactMode', RealmPropertyType.string),
      SchemaProperty('autoFollowupDays', RealmPropertyType.int),
      SchemaProperty('autoFollowupUnpaid', RealmPropertyType.bool),
      SchemaProperty('autoFollowupMonthEnd', RealmPropertyType.bool),
      SchemaProperty('enableSupervisorFlag', RealmPropertyType.bool),
    ]);
  }
}

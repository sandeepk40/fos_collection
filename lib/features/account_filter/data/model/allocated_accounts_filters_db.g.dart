// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocated_accounts_filters_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class AllocatedAccountsFilterDB extends _AllocatedAccountsFilterDB
    with RealmEntity, RealmObjectBase, RealmObject {
  AllocatedAccountsFilterDB(
    String type,
    String typeDisplayName,
    bool multiSelect,
    int displayOrder, {
    Iterable<String> values = const [],
  }) {
    RealmObjectBase.set(this, 'type', type);
    RealmObjectBase.set(this, 'typeDisplayName', typeDisplayName);
    RealmObjectBase.set(this, 'multiSelect', multiSelect);
    RealmObjectBase.set(this, 'displayOrder', displayOrder);
    RealmObjectBase.set<RealmList<String>>(
        this, 'values', RealmList<String>(values));
  }

  AllocatedAccountsFilterDB._();

  @override
  String get type => RealmObjectBase.get<String>(this, 'type') as String;
  @override
  set type(String value) => RealmObjectBase.set(this, 'type', value);

  @override
  RealmList<String> get values =>
      RealmObjectBase.get<String>(this, 'values') as RealmList<String>;
  @override
  set values(covariant RealmList<String> value) =>
      throw RealmUnsupportedSetError();

  @override
  String get typeDisplayName =>
      RealmObjectBase.get<String>(this, 'typeDisplayName') as String;
  @override
  set typeDisplayName(String value) =>
      RealmObjectBase.set(this, 'typeDisplayName', value);

  @override
  bool get multiSelect =>
      RealmObjectBase.get<bool>(this, 'multiSelect') as bool;
  @override
  set multiSelect(bool value) =>
      RealmObjectBase.set(this, 'multiSelect', value);

  @override
  int get displayOrder => RealmObjectBase.get<int>(this, 'displayOrder') as int;
  @override
  set displayOrder(int value) =>
      RealmObjectBase.set(this, 'displayOrder', value);

  @override
  Stream<RealmObjectChanges<AllocatedAccountsFilterDB>> get changes =>
      RealmObjectBase.getChanges<AllocatedAccountsFilterDB>(this);

  @override
  AllocatedAccountsFilterDB freeze() =>
      RealmObjectBase.freezeObject<AllocatedAccountsFilterDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(AllocatedAccountsFilterDB._);
    return const SchemaObject(ObjectType.realmObject, AllocatedAccountsFilterDB,
        'AllocatedAccountsFilterDB', [
      SchemaProperty('type', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('values', RealmPropertyType.string,
          collectionType: RealmCollectionType.list),
      SchemaProperty('typeDisplayName', RealmPropertyType.string),
      SchemaProperty('multiSelect', RealmPropertyType.bool),
      SchemaProperty('displayOrder', RealmPropertyType.int),
    ]);
  }
}

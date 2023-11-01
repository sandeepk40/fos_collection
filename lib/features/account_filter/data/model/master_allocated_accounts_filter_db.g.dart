// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_allocated_accounts_filter_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class MasterAllocatedAccountsFilterDB extends _MasterAllocatedAccountsFilterDB
    with RealmEntity, RealmObjectBase, RealmObject {
  MasterAllocatedAccountsFilterDB(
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

  MasterAllocatedAccountsFilterDB._();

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
  Stream<RealmObjectChanges<MasterAllocatedAccountsFilterDB>> get changes =>
      RealmObjectBase.getChanges<MasterAllocatedAccountsFilterDB>(this);

  @override
  MasterAllocatedAccountsFilterDB freeze() =>
      RealmObjectBase.freezeObject<MasterAllocatedAccountsFilterDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(MasterAllocatedAccountsFilterDB._);
    return const SchemaObject(ObjectType.realmObject,
        MasterAllocatedAccountsFilterDB, 'MasterAllocatedAccountsFilterDB', [
      SchemaProperty('type', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('values', RealmPropertyType.string,
          collectionType: RealmCollectionType.list),
      SchemaProperty('typeDisplayName', RealmPropertyType.string),
      SchemaProperty('multiSelect', RealmPropertyType.bool),
      SchemaProperty('displayOrder', RealmPropertyType.int),
    ]);
  }
}

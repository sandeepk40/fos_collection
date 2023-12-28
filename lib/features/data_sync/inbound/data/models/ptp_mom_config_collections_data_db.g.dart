// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_mom_config_collections_data_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class PTPMOMConfigCollectionsDataDB extends _PTPMOMConfigCollectionsDataDB
    with RealmEntity, RealmObjectBase, RealmObject {
  PTPMOMConfigCollectionsDataDB(
    String id, {
    Iterable<ConfigurationsResponseListDataDB> configListData = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set<RealmList<ConfigurationsResponseListDataDB>>(
        this,
        'configListData',
        RealmList<ConfigurationsResponseListDataDB>(configListData));
  }

  PTPMOMConfigCollectionsDataDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  RealmList<ConfigurationsResponseListDataDB> get configListData =>
      RealmObjectBase.get<ConfigurationsResponseListDataDB>(
              this, 'configListData')
          as RealmList<ConfigurationsResponseListDataDB>;
  @override
  set configListData(
          covariant RealmList<ConfigurationsResponseListDataDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  Stream<RealmObjectChanges<PTPMOMConfigCollectionsDataDB>> get changes =>
      RealmObjectBase.getChanges<PTPMOMConfigCollectionsDataDB>(this);

  @override
  PTPMOMConfigCollectionsDataDB freeze() =>
      RealmObjectBase.freezeObject<PTPMOMConfigCollectionsDataDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(PTPMOMConfigCollectionsDataDB._);
    return const SchemaObject(ObjectType.realmObject,
        PTPMOMConfigCollectionsDataDB, 'PTPMOMConfigCollectionsDataDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('configListData', RealmPropertyType.object,
          linkTarget: 'ConfigurationsResponseListDataDB',
          collectionType: RealmCollectionType.list),
    ]);
  }
}

class ConfigurationsResponseListDataDB extends _ConfigurationsResponseListDataDB
    with RealmEntity, RealmObjectBase, RealmObject {
  ConfigurationsResponseListDataDB(
    String id,
    String configName, {
    Iterable<String> configValues = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'configName', configName);
    RealmObjectBase.set<RealmList<String>>(
        this, 'configValues', RealmList<String>(configValues));
  }

  ConfigurationsResponseListDataDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get configName =>
      RealmObjectBase.get<String>(this, 'configName') as String;
  @override
  set configName(String value) =>
      RealmObjectBase.set(this, 'configName', value);

  @override
  RealmList<String> get configValues =>
      RealmObjectBase.get<String>(this, 'configValues') as RealmList<String>;
  @override
  set configValues(covariant RealmList<String> value) =>
      throw RealmUnsupportedSetError();

  @override
  Stream<RealmObjectChanges<ConfigurationsResponseListDataDB>> get changes =>
      RealmObjectBase.getChanges<ConfigurationsResponseListDataDB>(this);

  @override
  ConfigurationsResponseListDataDB freeze() =>
      RealmObjectBase.freezeObject<ConfigurationsResponseListDataDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(ConfigurationsResponseListDataDB._);
    return const SchemaObject(ObjectType.realmObject,
        ConfigurationsResponseListDataDB, 'ConfigurationsResponseListDataDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('configName', RealmPropertyType.string),
      SchemaProperty('configValues', RealmPropertyType.string,
          collectionType: RealmCollectionType.list),
    ]);
  }
}

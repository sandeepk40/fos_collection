// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbound_sync_event_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class OutboundSyncEventDB extends _OutboundSyncEventDB
    with RealmEntity, RealmObjectBase, RealmObject {
  OutboundSyncEventDB(
    String id,
    String recordType,
    String syncStatus, {
    String? syncError,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'recordType', recordType);
    RealmObjectBase.set(this, 'syncStatus', syncStatus);
    RealmObjectBase.set(this, 'syncError', syncError);
  }

  OutboundSyncEventDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get recordType =>
      RealmObjectBase.get<String>(this, 'recordType') as String;
  @override
  set recordType(String value) =>
      RealmObjectBase.set(this, 'recordType', value);

  @override
  String get syncStatus =>
      RealmObjectBase.get<String>(this, 'syncStatus') as String;
  @override
  set syncStatus(String value) =>
      RealmObjectBase.set(this, 'syncStatus', value);

  @override
  String? get syncError =>
      RealmObjectBase.get<String>(this, 'syncError') as String?;
  @override
  set syncError(String? value) => RealmObjectBase.set(this, 'syncError', value);

  @override
  Stream<RealmObjectChanges<OutboundSyncEventDB>> get changes =>
      RealmObjectBase.getChanges<OutboundSyncEventDB>(this);

  @override
  OutboundSyncEventDB freeze() =>
      RealmObjectBase.freezeObject<OutboundSyncEventDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(OutboundSyncEventDB._);
    return const SchemaObject(
        ObjectType.realmObject, OutboundSyncEventDB, 'OutboundSyncEventDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('recordType', RealmPropertyType.string),
      SchemaProperty('syncStatus', RealmPropertyType.string),
      SchemaProperty('syncError', RealmPropertyType.string, optional: true),
    ]);
  }
}

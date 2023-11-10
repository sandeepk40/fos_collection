// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_mom_vehicle_with_data_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class vehicleWithDataDB extends _vehicleWithDataDB
    with RealmEntity, RealmObjectBase, RealmObject {
  vehicleWithDataDB(
    String id,
    String name,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'name', name);
  }

  vehicleWithDataDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get name => RealmObjectBase.get<String>(this, 'name') as String;
  @override
  set name(String value) => RealmObjectBase.set(this, 'name', value);

  @override
  Stream<RealmObjectChanges<vehicleWithDataDB>> get changes =>
      RealmObjectBase.getChanges<vehicleWithDataDB>(this);

  @override
  vehicleWithDataDB freeze() =>
      RealmObjectBase.freezeObject<vehicleWithDataDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(vehicleWithDataDB._);
    return const SchemaObject(
        ObjectType.realmObject, vehicleWithDataDB, 'vehicleWithDataDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('name', RealmPropertyType.string),
    ]);
  }
}

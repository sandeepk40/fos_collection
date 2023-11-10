// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_mom_person_contact_data_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class PersonContactDataDB extends _PersonContactDataDB
    with RealmEntity, RealmObjectBase, RealmObject {
  PersonContactDataDB(
    String id,
    String name,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'name', name);
  }

  PersonContactDataDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get name => RealmObjectBase.get<String>(this, 'name') as String;
  @override
  set name(String value) => RealmObjectBase.set(this, 'name', value);

  @override
  Stream<RealmObjectChanges<PersonContactDataDB>> get changes =>
      RealmObjectBase.getChanges<PersonContactDataDB>(this);

  @override
  PersonContactDataDB freeze() =>
      RealmObjectBase.freezeObject<PersonContactDataDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(PersonContactDataDB._);
    return const SchemaObject(
        ObjectType.realmObject, PersonContactDataDB, 'PersonContactDataDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('name', RealmPropertyType.string),
    ]);
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_mom_proof_of_visit_data_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class ProofOfVisitDataDB extends _ProofOfVisitDataDB
    with RealmEntity, RealmObjectBase, RealmObject {
  ProofOfVisitDataDB(
    String id,
    String name,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'name', name);
  }

  ProofOfVisitDataDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get name => RealmObjectBase.get<String>(this, 'name') as String;
  @override
  set name(String value) => RealmObjectBase.set(this, 'name', value);

  @override
  Stream<RealmObjectChanges<ProofOfVisitDataDB>> get changes =>
      RealmObjectBase.getChanges<ProofOfVisitDataDB>(this);

  @override
  ProofOfVisitDataDB freeze() =>
      RealmObjectBase.freezeObject<ProofOfVisitDataDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(ProofOfVisitDataDB._);
    return const SchemaObject(
        ObjectType.realmObject, ProofOfVisitDataDB, 'ProofOfVisitDataDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('name', RealmPropertyType.string),
    ]);
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbound_sync_event_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class OutboundSyncEventDB extends _OutboundSyncEventDB
    with RealmEntity, RealmObjectBase, RealmObject {
  OutboundSyncEventDB(
    ObjectId id,
    String hpaNo, {
    Iterable<RecordPtpDB> ptpRecords = const [],
    Iterable<RecordPaymentDB> paymentRecords = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'hpaNo', hpaNo);
    RealmObjectBase.set<RealmList<RecordPtpDB>>(
        this, 'ptpRecords', RealmList<RecordPtpDB>(ptpRecords));
    RealmObjectBase.set<RealmList<RecordPaymentDB>>(
        this, 'paymentRecords', RealmList<RecordPaymentDB>(paymentRecords));
  }

  OutboundSyncEventDB._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get hpaNo => RealmObjectBase.get<String>(this, 'hpaNo') as String;
  @override
  set hpaNo(String value) => RealmObjectBase.set(this, 'hpaNo', value);

  @override
  RealmList<RecordPtpDB> get ptpRecords =>
      RealmObjectBase.get<RecordPtpDB>(this, 'ptpRecords')
          as RealmList<RecordPtpDB>;
  @override
  set ptpRecords(covariant RealmList<RecordPtpDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<RecordPaymentDB> get paymentRecords =>
      RealmObjectBase.get<RecordPaymentDB>(this, 'paymentRecords')
          as RealmList<RecordPaymentDB>;
  @override
  set paymentRecords(covariant RealmList<RecordPaymentDB> value) =>
      throw RealmUnsupportedSetError();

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
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('hpaNo', RealmPropertyType.string),
      SchemaProperty('ptpRecords', RealmPropertyType.object,
          linkTarget: 'RecordPtpDB', collectionType: RealmCollectionType.list),
      SchemaProperty('paymentRecords', RealmPropertyType.object,
          linkTarget: 'RecordPaymentDB',
          collectionType: RealmCollectionType.list),
    ]);
  }
}

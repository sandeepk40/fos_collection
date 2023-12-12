// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_payment_receipt_no_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class RecordPaymentReceiptNoDB extends _RecordPaymentReceiptNoDB
    with RealmEntity, RealmObjectBase, RealmObject {
  RecordPaymentReceiptNoDB(
    String receiptNo,
    String status,
  ) {
    RealmObjectBase.set(this, 'receiptNo', receiptNo);
    RealmObjectBase.set(this, 'status', status);
  }

  RecordPaymentReceiptNoDB._();

  @override
  String get receiptNo =>
      RealmObjectBase.get<String>(this, 'receiptNo') as String;
  @override
  set receiptNo(String value) => RealmObjectBase.set(this, 'receiptNo', value);

  @override
  String get status => RealmObjectBase.get<String>(this, 'status') as String;
  @override
  set status(String value) => RealmObjectBase.set(this, 'status', value);

  @override
  Stream<RealmObjectChanges<RecordPaymentReceiptNoDB>> get changes =>
      RealmObjectBase.getChanges<RecordPaymentReceiptNoDB>(this);

  @override
  RecordPaymentReceiptNoDB freeze() =>
      RealmObjectBase.freezeObject<RecordPaymentReceiptNoDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(RecordPaymentReceiptNoDB._);
    return const SchemaObject(ObjectType.realmObject, RecordPaymentReceiptNoDB,
        'RecordPaymentReceiptNoDB', [
      SchemaProperty('receiptNo', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('status', RealmPropertyType.string),
    ]);
  }
}

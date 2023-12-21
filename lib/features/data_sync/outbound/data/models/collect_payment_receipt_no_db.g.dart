// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collect_payment_receipt_no_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class CollectPaymentReceiptNoDB extends _CollectPaymentReceiptNoDB
    with RealmEntity, RealmObjectBase, RealmObject {
  CollectPaymentReceiptNoDB(
    String receiptNo,
    String accountType,
    String status,
  ) {
    RealmObjectBase.set(this, 'receiptNo', receiptNo);
    RealmObjectBase.set(this, 'accountType', accountType);
    RealmObjectBase.set(this, 'status', status);
  }

  CollectPaymentReceiptNoDB._();

  @override
  String get receiptNo =>
      RealmObjectBase.get<String>(this, 'receiptNo') as String;
  @override
  set receiptNo(String value) => RealmObjectBase.set(this, 'receiptNo', value);

  @override
  String get accountType =>
      RealmObjectBase.get<String>(this, 'accountType') as String;
  @override
  set accountType(String value) =>
      RealmObjectBase.set(this, 'accountType', value);

  @override
  String get status => RealmObjectBase.get<String>(this, 'status') as String;
  @override
  set status(String value) => RealmObjectBase.set(this, 'status', value);

  @override
  Stream<RealmObjectChanges<CollectPaymentReceiptNoDB>> get changes =>
      RealmObjectBase.getChanges<CollectPaymentReceiptNoDB>(this);

  @override
  CollectPaymentReceiptNoDB freeze() =>
      RealmObjectBase.freezeObject<CollectPaymentReceiptNoDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(CollectPaymentReceiptNoDB._);
    return const SchemaObject(ObjectType.realmObject, CollectPaymentReceiptNoDB,
        'CollectPaymentReceiptNoDB', [
      SchemaProperty('receiptNo', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('accountType', RealmPropertyType.string),
      SchemaProperty('status', RealmPropertyType.string),
    ]);
  }
}

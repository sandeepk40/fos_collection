// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_payment_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class RecordPaymentDB extends $RecordPaymentDB
    with RealmEntity, RealmObjectBase, RealmObject {
  RecordPaymentDB(
    ObjectId id,
    String hpaNo,
    String paymentMode,
    String mobileNo,
    String syncStatus,
    String syncError, {
    String? userId,
    String? clusterId,
    String? customerName,
    int? chequeNo,
    String? chequeDate,
    String? ifscCode,
    String? ddNumber,
    String? ddDate,
    String? receiptNo,
    String? receiptDate,
    int? totalAmount,
    String? batchStatus,
    String? createdDt,
    Iterable<RecordPaymentDenominationDB> denominations = const [],
    Iterable<RecordPaymentTransactionDB> transactions = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'hpaNo', hpaNo);
    RealmObjectBase.set(this, 'paymentMode', paymentMode);
    RealmObjectBase.set(this, 'mobileNo', mobileNo);
    RealmObjectBase.set(this, 'userId', userId);
    RealmObjectBase.set(this, 'clusterId', clusterId);
    RealmObjectBase.set(this, 'customerName', customerName);
    RealmObjectBase.set(this, 'chequeNo', chequeNo);
    RealmObjectBase.set(this, 'chequeDate', chequeDate);
    RealmObjectBase.set(this, 'ifscCode', ifscCode);
    RealmObjectBase.set(this, 'ddNumber', ddNumber);
    RealmObjectBase.set(this, 'ddDate', ddDate);
    RealmObjectBase.set(this, 'receiptNo', receiptNo);
    RealmObjectBase.set(this, 'receiptDate', receiptDate);
    RealmObjectBase.set(this, 'totalAmount', totalAmount);
    RealmObjectBase.set(this, 'batchStatus', batchStatus);
    RealmObjectBase.set(this, 'createdDt', createdDt);
    RealmObjectBase.set(this, 'syncStatus', syncStatus);
    RealmObjectBase.set(this, 'syncError', syncError);
    RealmObjectBase.set<RealmList<RecordPaymentDenominationDB>>(this,
        'denominations', RealmList<RecordPaymentDenominationDB>(denominations));
    RealmObjectBase.set<RealmList<RecordPaymentTransactionDB>>(this,
        'transactions', RealmList<RecordPaymentTransactionDB>(transactions));
  }

  RecordPaymentDB._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get hpaNo => RealmObjectBase.get<String>(this, 'hpaNo') as String;
  @override
  set hpaNo(String value) => RealmObjectBase.set(this, 'hpaNo', value);

  @override
  String get paymentMode =>
      RealmObjectBase.get<String>(this, 'paymentMode') as String;
  @override
  set paymentMode(String value) =>
      RealmObjectBase.set(this, 'paymentMode', value);

  @override
  String get mobileNo =>
      RealmObjectBase.get<String>(this, 'mobileNo') as String;
  @override
  set mobileNo(String value) => RealmObjectBase.set(this, 'mobileNo', value);

  @override
  String? get userId => RealmObjectBase.get<String>(this, 'userId') as String?;
  @override
  set userId(String? value) => RealmObjectBase.set(this, 'userId', value);

  @override
  String? get clusterId =>
      RealmObjectBase.get<String>(this, 'clusterId') as String?;
  @override
  set clusterId(String? value) => RealmObjectBase.set(this, 'clusterId', value);

  @override
  String? get customerName =>
      RealmObjectBase.get<String>(this, 'customerName') as String?;
  @override
  set customerName(String? value) =>
      RealmObjectBase.set(this, 'customerName', value);

  @override
  int? get chequeNo => RealmObjectBase.get<int>(this, 'chequeNo') as int?;
  @override
  set chequeNo(int? value) => RealmObjectBase.set(this, 'chequeNo', value);

  @override
  String? get chequeDate =>
      RealmObjectBase.get<String>(this, 'chequeDate') as String?;
  @override
  set chequeDate(String? value) =>
      RealmObjectBase.set(this, 'chequeDate', value);

  @override
  String? get ifscCode =>
      RealmObjectBase.get<String>(this, 'ifscCode') as String?;
  @override
  set ifscCode(String? value) => RealmObjectBase.set(this, 'ifscCode', value);

  @override
  String? get ddNumber =>
      RealmObjectBase.get<String>(this, 'ddNumber') as String?;
  @override
  set ddNumber(String? value) => RealmObjectBase.set(this, 'ddNumber', value);

  @override
  String? get ddDate => RealmObjectBase.get<String>(this, 'ddDate') as String?;
  @override
  set ddDate(String? value) => RealmObjectBase.set(this, 'ddDate', value);

  @override
  String? get receiptNo =>
      RealmObjectBase.get<String>(this, 'receiptNo') as String?;
  @override
  set receiptNo(String? value) => RealmObjectBase.set(this, 'receiptNo', value);

  @override
  String? get receiptDate =>
      RealmObjectBase.get<String>(this, 'receiptDate') as String?;
  @override
  set receiptDate(String? value) =>
      RealmObjectBase.set(this, 'receiptDate', value);

  @override
  int? get totalAmount => RealmObjectBase.get<int>(this, 'totalAmount') as int?;
  @override
  set totalAmount(int? value) =>
      RealmObjectBase.set(this, 'totalAmount', value);

  @override
  String? get batchStatus =>
      RealmObjectBase.get<String>(this, 'batchStatus') as String?;
  @override
  set batchStatus(String? value) =>
      RealmObjectBase.set(this, 'batchStatus', value);

  @override
  String? get createdDt =>
      RealmObjectBase.get<String>(this, 'createdDt') as String?;
  @override
  set createdDt(String? value) => RealmObjectBase.set(this, 'createdDt', value);

  @override
  RealmList<RecordPaymentDenominationDB> get denominations =>
      RealmObjectBase.get<RecordPaymentDenominationDB>(this, 'denominations')
          as RealmList<RecordPaymentDenominationDB>;
  @override
  set denominations(covariant RealmList<RecordPaymentDenominationDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<RecordPaymentTransactionDB> get transactions =>
      RealmObjectBase.get<RecordPaymentTransactionDB>(this, 'transactions')
          as RealmList<RecordPaymentTransactionDB>;
  @override
  set transactions(covariant RealmList<RecordPaymentTransactionDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  String get syncStatus =>
      RealmObjectBase.get<String>(this, 'syncStatus') as String;
  @override
  set syncStatus(String value) =>
      RealmObjectBase.set(this, 'syncStatus', value);

  @override
  String get syncError =>
      RealmObjectBase.get<String>(this, 'syncError') as String;
  @override
  set syncError(String value) => RealmObjectBase.set(this, 'syncError', value);

  @override
  Stream<RealmObjectChanges<RecordPaymentDB>> get changes =>
      RealmObjectBase.getChanges<RecordPaymentDB>(this);

  @override
  RecordPaymentDB freeze() =>
      RealmObjectBase.freezeObject<RecordPaymentDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(RecordPaymentDB._);
    return const SchemaObject(
        ObjectType.realmObject, RecordPaymentDB, 'RecordPaymentDB', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('hpaNo', RealmPropertyType.string),
      SchemaProperty('paymentMode', RealmPropertyType.string),
      SchemaProperty('mobileNo', RealmPropertyType.string),
      SchemaProperty('userId', RealmPropertyType.string, optional: true),
      SchemaProperty('clusterId', RealmPropertyType.string, optional: true),
      SchemaProperty('customerName', RealmPropertyType.string, optional: true),
      SchemaProperty('chequeNo', RealmPropertyType.int, optional: true),
      SchemaProperty('chequeDate', RealmPropertyType.string, optional: true),
      SchemaProperty('ifscCode', RealmPropertyType.string, optional: true),
      SchemaProperty('ddNumber', RealmPropertyType.string, optional: true),
      SchemaProperty('ddDate', RealmPropertyType.string, optional: true),
      SchemaProperty('receiptNo', RealmPropertyType.string, optional: true),
      SchemaProperty('receiptDate', RealmPropertyType.string, optional: true),
      SchemaProperty('totalAmount', RealmPropertyType.int, optional: true),
      SchemaProperty('batchStatus', RealmPropertyType.string, optional: true),
      SchemaProperty('createdDt', RealmPropertyType.string, optional: true),
      SchemaProperty('denominations', RealmPropertyType.object,
          linkTarget: 'RecordPaymentDenominationDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('transactions', RealmPropertyType.object,
          linkTarget: 'RecordPaymentTransactionDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('syncStatus', RealmPropertyType.string),
      SchemaProperty('syncError', RealmPropertyType.string),
    ]);
  }
}

class RecordPaymentDenominationDB extends _RecordPaymentDenominationDB
    with RealmEntity, RealmObjectBase, RealmObject {
  RecordPaymentDenominationDB(
    ObjectId id,
    int denominationValue,
    int quantity,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'denominationValue', denominationValue);
    RealmObjectBase.set(this, 'quantity', quantity);
  }

  RecordPaymentDenominationDB._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  int get denominationValue =>
      RealmObjectBase.get<int>(this, 'denominationValue') as int;
  @override
  set denominationValue(int value) =>
      RealmObjectBase.set(this, 'denominationValue', value);

  @override
  int get quantity => RealmObjectBase.get<int>(this, 'quantity') as int;
  @override
  set quantity(int value) => RealmObjectBase.set(this, 'quantity', value);

  @override
  Stream<RealmObjectChanges<RecordPaymentDenominationDB>> get changes =>
      RealmObjectBase.getChanges<RecordPaymentDenominationDB>(this);

  @override
  RecordPaymentDenominationDB freeze() =>
      RealmObjectBase.freezeObject<RecordPaymentDenominationDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(RecordPaymentDenominationDB._);
    return const SchemaObject(ObjectType.realmObject,
        RecordPaymentDenominationDB, 'RecordPaymentDenominationDB', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('denominationValue', RealmPropertyType.int),
      SchemaProperty('quantity', RealmPropertyType.int),
    ]);
  }
}

class RecordPaymentTransactionDB extends _RecordPaymentTransactionDB
    with RealmEntity, RealmObjectBase, RealmObject {
  RecordPaymentTransactionDB(
    ObjectId id,
    String transactionType,
    double transactionAmount,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'transactionType', transactionType);
    RealmObjectBase.set(this, 'transactionAmount', transactionAmount);
  }

  RecordPaymentTransactionDB._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get transactionType =>
      RealmObjectBase.get<String>(this, 'transactionType') as String;
  @override
  set transactionType(String value) =>
      RealmObjectBase.set(this, 'transactionType', value);

  @override
  double get transactionAmount =>
      RealmObjectBase.get<double>(this, 'transactionAmount') as double;
  @override
  set transactionAmount(double value) =>
      RealmObjectBase.set(this, 'transactionAmount', value);

  @override
  Stream<RealmObjectChanges<RecordPaymentTransactionDB>> get changes =>
      RealmObjectBase.getChanges<RecordPaymentTransactionDB>(this);

  @override
  RecordPaymentTransactionDB freeze() =>
      RealmObjectBase.freezeObject<RecordPaymentTransactionDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(RecordPaymentTransactionDB._);
    return const SchemaObject(ObjectType.realmObject,
        RecordPaymentTransactionDB, 'RecordPaymentTransactionDB', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('transactionType', RealmPropertyType.string),
      SchemaProperty('transactionAmount', RealmPropertyType.double),
    ]);
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_payment_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class RecordPaymentDB extends $RecordPaymentDB
    with RealmEntity, RealmObjectBase, RealmObject {
  RecordPaymentDB(
    ObjectId id,
    String hpaNumber,
    String contactMode,
    String disposition,
    String actionCode,
    String customerEmail,
    String clusterId,
    String customerName,
    String syncStatus, {
    String? personContacted,
    String? subDisposition,
    String? comments,
    bool? isVehicleSeen,
    String? vehicleIsWith,
    String? syncError,
    double? totalOverdueAmount,
    String? mobileNumber,
    int? totalNoOfCoinsAndNotes,
    double? totalReceivedAmount,
    double? amountToBeReturned,
    String? accountHolderName,
    String? accountNumber,
    int? chequeNumber,
    String? chequeDate,
    String? ifscCode,
    String? bankName,
    String? branchName,
    String? ddNumber,
    String? ddDate,
    double? totalTransactionAmount,
    Iterable<String> vehicleImages = const [],
    Iterable<RecordPaymentTransactionDB> transactions = const [],
    Iterable<RecordPaymentDenominationDB> denominations = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'hpaNumber', hpaNumber);
    RealmObjectBase.set(this, 'contactMode', contactMode);
    RealmObjectBase.set(this, 'disposition', disposition);
    RealmObjectBase.set(this, 'actionCode', actionCode);
    RealmObjectBase.set(this, 'customerEmail', customerEmail);
    RealmObjectBase.set(this, 'clusterId', clusterId);
    RealmObjectBase.set(this, 'customerName', customerName);
    RealmObjectBase.set(this, 'syncStatus', syncStatus);
    RealmObjectBase.set(this, 'personContacted', personContacted);
    RealmObjectBase.set(this, 'subDisposition', subDisposition);
    RealmObjectBase.set(this, 'comments', comments);
    RealmObjectBase.set(this, 'isVehicleSeen', isVehicleSeen);
    RealmObjectBase.set(this, 'vehicleIsWith', vehicleIsWith);
    RealmObjectBase.set(this, 'syncError', syncError);
    RealmObjectBase.set(this, 'totalOverdueAmount', totalOverdueAmount);
    RealmObjectBase.set(this, 'mobileNumber', mobileNumber);
    RealmObjectBase.set(this, 'totalNoOfCoinsAndNotes', totalNoOfCoinsAndNotes);
    RealmObjectBase.set(this, 'totalReceivedAmount', totalReceivedAmount);
    RealmObjectBase.set(this, 'amountToBeReturned', amountToBeReturned);
    RealmObjectBase.set(this, 'accountHolderName', accountHolderName);
    RealmObjectBase.set(this, 'accountNumber', accountNumber);
    RealmObjectBase.set(this, 'chequeNumber', chequeNumber);
    RealmObjectBase.set(this, 'chequeDate', chequeDate);
    RealmObjectBase.set(this, 'ifscCode', ifscCode);
    RealmObjectBase.set(this, 'bankName', bankName);
    RealmObjectBase.set(this, 'branchName', branchName);
    RealmObjectBase.set(this, 'ddNumber', ddNumber);
    RealmObjectBase.set(this, 'ddDate', ddDate);
    RealmObjectBase.set(this, 'totalTransactionAmount', totalTransactionAmount);
    RealmObjectBase.set<RealmList<String>>(
        this, 'vehicleImages', RealmList<String>(vehicleImages));
    RealmObjectBase.set<RealmList<RecordPaymentTransactionDB>>(this,
        'transactions', RealmList<RecordPaymentTransactionDB>(transactions));
    RealmObjectBase.set<RealmList<RecordPaymentDenominationDB>>(this,
        'denominations', RealmList<RecordPaymentDenominationDB>(denominations));
  }

  RecordPaymentDB._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get hpaNumber =>
      RealmObjectBase.get<String>(this, 'hpaNumber') as String;
  @override
  set hpaNumber(String value) => RealmObjectBase.set(this, 'hpaNumber', value);

  @override
  String get contactMode =>
      RealmObjectBase.get<String>(this, 'contactMode') as String;
  @override
  set contactMode(String value) =>
      RealmObjectBase.set(this, 'contactMode', value);

  @override
  String get disposition =>
      RealmObjectBase.get<String>(this, 'disposition') as String;
  @override
  set disposition(String value) =>
      RealmObjectBase.set(this, 'disposition', value);

  @override
  String get actionCode =>
      RealmObjectBase.get<String>(this, 'actionCode') as String;
  @override
  set actionCode(String value) =>
      RealmObjectBase.set(this, 'actionCode', value);

  @override
  String get customerEmail =>
      RealmObjectBase.get<String>(this, 'customerEmail') as String;
  @override
  set customerEmail(String value) =>
      RealmObjectBase.set(this, 'customerEmail', value);

  @override
  String get clusterId =>
      RealmObjectBase.get<String>(this, 'clusterId') as String;
  @override
  set clusterId(String value) => RealmObjectBase.set(this, 'clusterId', value);

  @override
  String get customerName =>
      RealmObjectBase.get<String>(this, 'customerName') as String;
  @override
  set customerName(String value) =>
      RealmObjectBase.set(this, 'customerName', value);

  @override
  String get syncStatus =>
      RealmObjectBase.get<String>(this, 'syncStatus') as String;
  @override
  set syncStatus(String value) =>
      RealmObjectBase.set(this, 'syncStatus', value);

  @override
  String? get personContacted =>
      RealmObjectBase.get<String>(this, 'personContacted') as String?;
  @override
  set personContacted(String? value) =>
      RealmObjectBase.set(this, 'personContacted', value);

  @override
  String? get subDisposition =>
      RealmObjectBase.get<String>(this, 'subDisposition') as String?;
  @override
  set subDisposition(String? value) =>
      RealmObjectBase.set(this, 'subDisposition', value);

  @override
  String? get comments =>
      RealmObjectBase.get<String>(this, 'comments') as String?;
  @override
  set comments(String? value) => RealmObjectBase.set(this, 'comments', value);

  @override
  bool? get isVehicleSeen =>
      RealmObjectBase.get<bool>(this, 'isVehicleSeen') as bool?;
  @override
  set isVehicleSeen(bool? value) =>
      RealmObjectBase.set(this, 'isVehicleSeen', value);

  @override
  String? get vehicleIsWith =>
      RealmObjectBase.get<String>(this, 'vehicleIsWith') as String?;
  @override
  set vehicleIsWith(String? value) =>
      RealmObjectBase.set(this, 'vehicleIsWith', value);

  @override
  RealmList<String> get vehicleImages =>
      RealmObjectBase.get<String>(this, 'vehicleImages') as RealmList<String>;
  @override
  set vehicleImages(covariant RealmList<String> value) =>
      throw RealmUnsupportedSetError();

  @override
  String? get syncError =>
      RealmObjectBase.get<String>(this, 'syncError') as String?;
  @override
  set syncError(String? value) => RealmObjectBase.set(this, 'syncError', value);

  @override
  double? get totalOverdueAmount =>
      RealmObjectBase.get<double>(this, 'totalOverdueAmount') as double?;
  @override
  set totalOverdueAmount(double? value) =>
      RealmObjectBase.set(this, 'totalOverdueAmount', value);

  @override
  String? get mobileNumber =>
      RealmObjectBase.get<String>(this, 'mobileNumber') as String?;
  @override
  set mobileNumber(String? value) =>
      RealmObjectBase.set(this, 'mobileNumber', value);

  @override
  RealmList<RecordPaymentTransactionDB> get transactions =>
      RealmObjectBase.get<RecordPaymentTransactionDB>(this, 'transactions')
          as RealmList<RecordPaymentTransactionDB>;
  @override
  set transactions(covariant RealmList<RecordPaymentTransactionDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<RecordPaymentDenominationDB> get denominations =>
      RealmObjectBase.get<RecordPaymentDenominationDB>(this, 'denominations')
          as RealmList<RecordPaymentDenominationDB>;
  @override
  set denominations(covariant RealmList<RecordPaymentDenominationDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  int? get totalNoOfCoinsAndNotes =>
      RealmObjectBase.get<int>(this, 'totalNoOfCoinsAndNotes') as int?;
  @override
  set totalNoOfCoinsAndNotes(int? value) =>
      RealmObjectBase.set(this, 'totalNoOfCoinsAndNotes', value);

  @override
  double? get totalReceivedAmount =>
      RealmObjectBase.get<double>(this, 'totalReceivedAmount') as double?;
  @override
  set totalReceivedAmount(double? value) =>
      RealmObjectBase.set(this, 'totalReceivedAmount', value);

  @override
  double? get amountToBeReturned =>
      RealmObjectBase.get<double>(this, 'amountToBeReturned') as double?;
  @override
  set amountToBeReturned(double? value) =>
      RealmObjectBase.set(this, 'amountToBeReturned', value);

  @override
  String? get accountHolderName =>
      RealmObjectBase.get<String>(this, 'accountHolderName') as String?;
  @override
  set accountHolderName(String? value) =>
      RealmObjectBase.set(this, 'accountHolderName', value);

  @override
  String? get accountNumber =>
      RealmObjectBase.get<String>(this, 'accountNumber') as String?;
  @override
  set accountNumber(String? value) =>
      RealmObjectBase.set(this, 'accountNumber', value);

  @override
  int? get chequeNumber =>
      RealmObjectBase.get<int>(this, 'chequeNumber') as int?;
  @override
  set chequeNumber(int? value) =>
      RealmObjectBase.set(this, 'chequeNumber', value);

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
  String? get bankName =>
      RealmObjectBase.get<String>(this, 'bankName') as String?;
  @override
  set bankName(String? value) => RealmObjectBase.set(this, 'bankName', value);

  @override
  String? get branchName =>
      RealmObjectBase.get<String>(this, 'branchName') as String?;
  @override
  set branchName(String? value) =>
      RealmObjectBase.set(this, 'branchName', value);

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
  double? get totalTransactionAmount =>
      RealmObjectBase.get<double>(this, 'totalTransactionAmount') as double?;
  @override
  set totalTransactionAmount(double? value) =>
      RealmObjectBase.set(this, 'totalTransactionAmount', value);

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
      SchemaProperty('hpaNumber', RealmPropertyType.string),
      SchemaProperty('contactMode', RealmPropertyType.string),
      SchemaProperty('disposition', RealmPropertyType.string),
      SchemaProperty('actionCode', RealmPropertyType.string),
      SchemaProperty('customerEmail', RealmPropertyType.string),
      SchemaProperty('clusterId', RealmPropertyType.string),
      SchemaProperty('customerName', RealmPropertyType.string),
      SchemaProperty('syncStatus', RealmPropertyType.string),
      SchemaProperty('personContacted', RealmPropertyType.string,
          optional: true),
      SchemaProperty('subDisposition', RealmPropertyType.string,
          optional: true),
      SchemaProperty('comments', RealmPropertyType.string, optional: true),
      SchemaProperty('isVehicleSeen', RealmPropertyType.bool, optional: true),
      SchemaProperty('vehicleIsWith', RealmPropertyType.string, optional: true),
      SchemaProperty('vehicleImages', RealmPropertyType.string,
          collectionType: RealmCollectionType.list),
      SchemaProperty('syncError', RealmPropertyType.string, optional: true),
      SchemaProperty('totalOverdueAmount', RealmPropertyType.double,
          optional: true),
      SchemaProperty('mobileNumber', RealmPropertyType.string, optional: true),
      SchemaProperty('transactions', RealmPropertyType.object,
          linkTarget: 'RecordPaymentTransactionDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('denominations', RealmPropertyType.object,
          linkTarget: 'RecordPaymentDenominationDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('totalNoOfCoinsAndNotes', RealmPropertyType.int,
          optional: true),
      SchemaProperty('totalReceivedAmount', RealmPropertyType.double,
          optional: true),
      SchemaProperty('amountToBeReturned', RealmPropertyType.double,
          optional: true),
      SchemaProperty('accountHolderName', RealmPropertyType.string,
          optional: true),
      SchemaProperty('accountNumber', RealmPropertyType.string, optional: true),
      SchemaProperty('chequeNumber', RealmPropertyType.int, optional: true),
      SchemaProperty('chequeDate', RealmPropertyType.string, optional: true),
      SchemaProperty('ifscCode', RealmPropertyType.string, optional: true),
      SchemaProperty('bankName', RealmPropertyType.string, optional: true),
      SchemaProperty('branchName', RealmPropertyType.string, optional: true),
      SchemaProperty('ddNumber', RealmPropertyType.string, optional: true),
      SchemaProperty('ddDate', RealmPropertyType.string, optional: true),
      SchemaProperty('totalTransactionAmount', RealmPropertyType.double,
          optional: true),
    ]);
  }
}

class RecordPaymentTransactionDB extends _RecordPaymentTransactionDB
    with RealmEntity, RealmObjectBase, RealmObject {
  RecordPaymentTransactionDB(
    ObjectId id,
    String transactionType,
    double transactionAmount, {
    String? insuranceType,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'transactionType', transactionType);
    RealmObjectBase.set(this, 'transactionAmount', transactionAmount);
    RealmObjectBase.set(this, 'insuranceType', insuranceType);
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
  String? get insuranceType =>
      RealmObjectBase.get<String>(this, 'insuranceType') as String?;
  @override
  set insuranceType(String? value) =>
      RealmObjectBase.set(this, 'insuranceType', value);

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
      SchemaProperty('insuranceType', RealmPropertyType.string, optional: true),
    ]);
  }
}

class RecordPaymentDenominationDB extends _RecordPaymentDenominationDB
    with RealmEntity, RealmObjectBase, RealmObject {
  RecordPaymentDenominationDB(
    ObjectId id,
    int denominationValue,
    int quantity,
    double amount,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'denominationValue', denominationValue);
    RealmObjectBase.set(this, 'quantity', quantity);
    RealmObjectBase.set(this, 'amount', amount);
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
  double get amount => RealmObjectBase.get<double>(this, 'amount') as double;
  @override
  set amount(double value) => RealmObjectBase.set(this, 'amount', value);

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
      SchemaProperty('amount', RealmPropertyType.double),
    ]);
  }
}

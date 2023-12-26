// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_ptp_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class RecordPtpDB extends $RecordPtpDB
    with RealmEntity, RealmObjectBase, RealmObject {
  RecordPtpDB(
    String id,
    String hpaNumber,
    String contactMode,
    String disposition,
    String actionCode,
    String customerEmail,
    String clusterId,
    String customerName, {
    double? ptpAmount,
    String? ptpDate,
    String? time,
    String? address,
    String? comments,
    String? followUpDate,
    String? contactNumber,
    bool? isVehicleSeen,
    String? vehicleIsWith,
    String? personContacted,
    String? subDisposition,
    bool? isInsuranceClaimSeen,
    bool? isFIRSeen,
    String? visitTypeProof,
    String? mentionText,
    String? latitude,
    String? longitude,
    Iterable<RecordPtpFileDB> vehicleImages = const [],
    Iterable<RecordPtpFileDB> insuranceClaimFormImages = const [],
    Iterable<RecordPtpFileDB> firImages = const [],
    Iterable<RecordPtpFileDB> deathCertificateImages = const [],
    Iterable<RecordPtpFileDB> visitProofImages = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'hpaNumber', hpaNumber);
    RealmObjectBase.set(this, 'contactMode', contactMode);
    RealmObjectBase.set(this, 'disposition', disposition);
    RealmObjectBase.set(this, 'actionCode', actionCode);
    RealmObjectBase.set(this, 'customerEmail', customerEmail);
    RealmObjectBase.set(this, 'clusterId', clusterId);
    RealmObjectBase.set(this, 'customerName', customerName);
    RealmObjectBase.set(this, 'ptpAmount', ptpAmount);
    RealmObjectBase.set(this, 'ptpDate', ptpDate);
    RealmObjectBase.set(this, 'time', time);
    RealmObjectBase.set(this, 'address', address);
    RealmObjectBase.set(this, 'comments', comments);
    RealmObjectBase.set(this, 'followUpDate', followUpDate);
    RealmObjectBase.set(this, 'contactNumber', contactNumber);
    RealmObjectBase.set(this, 'isVehicleSeen', isVehicleSeen);
    RealmObjectBase.set(this, 'vehicleIsWith', vehicleIsWith);
    RealmObjectBase.set(this, 'personContacted', personContacted);
    RealmObjectBase.set(this, 'subDisposition', subDisposition);
    RealmObjectBase.set(this, 'isInsuranceClaimSeen', isInsuranceClaimSeen);
    RealmObjectBase.set(this, 'isFIRSeen', isFIRSeen);
    RealmObjectBase.set(this, 'visitTypeProof', visitTypeProof);
    RealmObjectBase.set(this, 'mentionText', mentionText);
    RealmObjectBase.set(this, 'latitude', latitude);
    RealmObjectBase.set(this, 'longitude', longitude);
    RealmObjectBase.set<RealmList<RecordPtpFileDB>>(
        this, 'vehicleImages', RealmList<RecordPtpFileDB>(vehicleImages));
    RealmObjectBase.set<RealmList<RecordPtpFileDB>>(
        this,
        'insuranceClaimFormImages',
        RealmList<RecordPtpFileDB>(insuranceClaimFormImages));
    RealmObjectBase.set<RealmList<RecordPtpFileDB>>(
        this, 'firImages', RealmList<RecordPtpFileDB>(firImages));
    RealmObjectBase.set<RealmList<RecordPtpFileDB>>(
        this,
        'deathCertificateImages',
        RealmList<RecordPtpFileDB>(deathCertificateImages));
    RealmObjectBase.set<RealmList<RecordPtpFileDB>>(
        this, 'visitProofImages', RealmList<RecordPtpFileDB>(visitProofImages));
  }

  RecordPtpDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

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
  double? get ptpAmount =>
      RealmObjectBase.get<double>(this, 'ptpAmount') as double?;
  @override
  set ptpAmount(double? value) => RealmObjectBase.set(this, 'ptpAmount', value);

  @override
  String? get ptpDate =>
      RealmObjectBase.get<String>(this, 'ptpDate') as String?;
  @override
  set ptpDate(String? value) => RealmObjectBase.set(this, 'ptpDate', value);

  @override
  String? get time => RealmObjectBase.get<String>(this, 'time') as String?;
  @override
  set time(String? value) => RealmObjectBase.set(this, 'time', value);

  @override
  String? get address =>
      RealmObjectBase.get<String>(this, 'address') as String?;
  @override
  set address(String? value) => RealmObjectBase.set(this, 'address', value);

  @override
  String? get comments =>
      RealmObjectBase.get<String>(this, 'comments') as String?;
  @override
  set comments(String? value) => RealmObjectBase.set(this, 'comments', value);

  @override
  String? get followUpDate =>
      RealmObjectBase.get<String>(this, 'followUpDate') as String?;
  @override
  set followUpDate(String? value) =>
      RealmObjectBase.set(this, 'followUpDate', value);

  @override
  String? get contactNumber =>
      RealmObjectBase.get<String>(this, 'contactNumber') as String?;
  @override
  set contactNumber(String? value) =>
      RealmObjectBase.set(this, 'contactNumber', value);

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
  RealmList<RecordPtpFileDB> get vehicleImages =>
      RealmObjectBase.get<RecordPtpFileDB>(this, 'vehicleImages')
          as RealmList<RecordPtpFileDB>;
  @override
  set vehicleImages(covariant RealmList<RecordPtpFileDB> value) =>
      throw RealmUnsupportedSetError();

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
  bool? get isInsuranceClaimSeen =>
      RealmObjectBase.get<bool>(this, 'isInsuranceClaimSeen') as bool?;
  @override
  set isInsuranceClaimSeen(bool? value) =>
      RealmObjectBase.set(this, 'isInsuranceClaimSeen', value);

  @override
  RealmList<RecordPtpFileDB> get insuranceClaimFormImages =>
      RealmObjectBase.get<RecordPtpFileDB>(this, 'insuranceClaimFormImages')
          as RealmList<RecordPtpFileDB>;
  @override
  set insuranceClaimFormImages(covariant RealmList<RecordPtpFileDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  bool? get isFIRSeen => RealmObjectBase.get<bool>(this, 'isFIRSeen') as bool?;
  @override
  set isFIRSeen(bool? value) => RealmObjectBase.set(this, 'isFIRSeen', value);

  @override
  RealmList<RecordPtpFileDB> get firImages =>
      RealmObjectBase.get<RecordPtpFileDB>(this, 'firImages')
          as RealmList<RecordPtpFileDB>;
  @override
  set firImages(covariant RealmList<RecordPtpFileDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<RecordPtpFileDB> get deathCertificateImages =>
      RealmObjectBase.get<RecordPtpFileDB>(this, 'deathCertificateImages')
          as RealmList<RecordPtpFileDB>;
  @override
  set deathCertificateImages(covariant RealmList<RecordPtpFileDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  String? get visitTypeProof =>
      RealmObjectBase.get<String>(this, 'visitTypeProof') as String?;
  @override
  set visitTypeProof(String? value) =>
      RealmObjectBase.set(this, 'visitTypeProof', value);

  @override
  RealmList<RecordPtpFileDB> get visitProofImages =>
      RealmObjectBase.get<RecordPtpFileDB>(this, 'visitProofImages')
          as RealmList<RecordPtpFileDB>;
  @override
  set visitProofImages(covariant RealmList<RecordPtpFileDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  String? get mentionText =>
      RealmObjectBase.get<String>(this, 'mentionText') as String?;
  @override
  set mentionText(String? value) =>
      RealmObjectBase.set(this, 'mentionText', value);

  @override
  String? get latitude =>
      RealmObjectBase.get<String>(this, 'latitude') as String?;
  @override
  set latitude(String? value) => RealmObjectBase.set(this, 'latitude', value);

  @override
  String? get longitude =>
      RealmObjectBase.get<String>(this, 'longitude') as String?;
  @override
  set longitude(String? value) => RealmObjectBase.set(this, 'longitude', value);

  @override
  Stream<RealmObjectChanges<RecordPtpDB>> get changes =>
      RealmObjectBase.getChanges<RecordPtpDB>(this);

  @override
  RecordPtpDB freeze() => RealmObjectBase.freezeObject<RecordPtpDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(RecordPtpDB._);
    return const SchemaObject(
        ObjectType.realmObject, RecordPtpDB, 'RecordPtpDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('hpaNumber', RealmPropertyType.string),
      SchemaProperty('contactMode', RealmPropertyType.string),
      SchemaProperty('disposition', RealmPropertyType.string),
      SchemaProperty('actionCode', RealmPropertyType.string),
      SchemaProperty('customerEmail', RealmPropertyType.string),
      SchemaProperty('clusterId', RealmPropertyType.string),
      SchemaProperty('customerName', RealmPropertyType.string),
      SchemaProperty('ptpAmount', RealmPropertyType.double, optional: true),
      SchemaProperty('ptpDate', RealmPropertyType.string, optional: true),
      SchemaProperty('time', RealmPropertyType.string, optional: true),
      SchemaProperty('address', RealmPropertyType.string, optional: true),
      SchemaProperty('comments', RealmPropertyType.string, optional: true),
      SchemaProperty('followUpDate', RealmPropertyType.string, optional: true),
      SchemaProperty('contactNumber', RealmPropertyType.string, optional: true),
      SchemaProperty('isVehicleSeen', RealmPropertyType.bool, optional: true),
      SchemaProperty('vehicleIsWith', RealmPropertyType.string, optional: true),
      SchemaProperty('vehicleImages', RealmPropertyType.object,
          linkTarget: 'RecordPtpFileDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('personContacted', RealmPropertyType.string,
          optional: true),
      SchemaProperty('subDisposition', RealmPropertyType.string,
          optional: true),
      SchemaProperty('isInsuranceClaimSeen', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('insuranceClaimFormImages', RealmPropertyType.object,
          linkTarget: 'RecordPtpFileDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('isFIRSeen', RealmPropertyType.bool, optional: true),
      SchemaProperty('firImages', RealmPropertyType.object,
          linkTarget: 'RecordPtpFileDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('deathCertificateImages', RealmPropertyType.object,
          linkTarget: 'RecordPtpFileDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('visitTypeProof', RealmPropertyType.string,
          optional: true),
      SchemaProperty('visitProofImages', RealmPropertyType.object,
          linkTarget: 'RecordPtpFileDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('mentionText', RealmPropertyType.string, optional: true),
      SchemaProperty('latitude', RealmPropertyType.string, optional: true),
      SchemaProperty('longitude', RealmPropertyType.string, optional: true),
    ]);
  }
}

class RecordPtpFileDB extends _RecordPtpFileDB
    with RealmEntity, RealmObjectBase, RealmObject {
  RecordPtpFileDB(
    String filePath,
    String fileName, {
    String? fileUrl,
  }) {
    RealmObjectBase.set(this, 'filePath', filePath);
    RealmObjectBase.set(this, 'fileName', fileName);
    RealmObjectBase.set(this, 'fileUrl', fileUrl);
  }

  RecordPtpFileDB._();

  @override
  String get filePath =>
      RealmObjectBase.get<String>(this, 'filePath') as String;
  @override
  set filePath(String value) => RealmObjectBase.set(this, 'filePath', value);

  @override
  String get fileName =>
      RealmObjectBase.get<String>(this, 'fileName') as String;
  @override
  set fileName(String value) => RealmObjectBase.set(this, 'fileName', value);

  @override
  String? get fileUrl =>
      RealmObjectBase.get<String>(this, 'fileUrl') as String?;
  @override
  set fileUrl(String? value) => RealmObjectBase.set(this, 'fileUrl', value);

  @override
  Stream<RealmObjectChanges<RecordPtpFileDB>> get changes =>
      RealmObjectBase.getChanges<RecordPtpFileDB>(this);

  @override
  RecordPtpFileDB freeze() =>
      RealmObjectBase.freezeObject<RecordPtpFileDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(RecordPtpFileDB._);
    return const SchemaObject(
        ObjectType.realmObject, RecordPtpFileDB, 'RecordPtpFileDB', [
      SchemaProperty('filePath', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('fileName', RealmPropertyType.string),
      SchemaProperty('fileUrl', RealmPropertyType.string, optional: true),
    ]);
  }
}

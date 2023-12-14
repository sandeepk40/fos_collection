// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocated_account_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class AllocatedAccountDB extends _AllocatedAccountDB
    with RealmEntity, RealmObjectBase, RealmObject {
  AllocatedAccountDB(
    String firstName,
    String lastName,
    double amount,
    String riskRating,
    DateTime syncDate,
    String accountStatus,
    String hpaNumber, {
    double? aic,
    String? middleName,
    double? currentDemand,
    DateTime? dDate,
    int? openingDpd,
    int? currentDpd,
    bool? ccReferred,
    DateTime? lastEmiDate,
    bool? rollBack,
    String? vehicleRegNumber,
    String? contractStatus,
    String? repoStatus,
    bool? brokenPTP,
    bool? newAllocation,
    bool? followUp,
    bool? nbd,
    bool? fullyPaid,
    bool? forwardFlow,
    bool? unpaidThisMonth,
    bool? normalised,
    String? lineOfBusiness,
    bool? preApprovedSettlementOffer,
    String? clusterId,
    String? customerName,
    double? totalOverdue,
    bool? nonStarter,
    bool? stabilised,
    bool? partiallyPaid,
    bool? lastTwoMonthNoMovement,
    String? frequency,
    bool? lastThreeMonthNoMovement,
    String? customerEmail,
    bool? supervisorVisitNeeded,
    int? ageing,
    bool? approvedSettlement,
    int? dDay,
    bool? legalInitiated,
    bool? nachActive,
    bool? openPTP,
    bool? monthOnBook36,
    Iterable<ContactNumberListDB> contactNumberDBList = const [],
    Iterable<ContactAddressListDB> contactAddressDBList = const [],
  }) {
    RealmObjectBase.set(this, 'aic', aic);
    RealmObjectBase.set(this, 'firstName', firstName);
    RealmObjectBase.set(this, 'middleName', middleName);
    RealmObjectBase.set(this, 'lastName', lastName);
    RealmObjectBase.set(this, 'amount', amount);
    RealmObjectBase.set(this, 'currentDemand', currentDemand);
    RealmObjectBase.set(this, 'riskRating', riskRating);
    RealmObjectBase.set(this, 'dDate', dDate);
    RealmObjectBase.set(this, 'openingDpd', openingDpd);
    RealmObjectBase.set(this, 'currentDpd', currentDpd);
    RealmObjectBase.set(this, 'ccReferred', ccReferred);
    RealmObjectBase.set(this, 'lastEmiDate', lastEmiDate);
    RealmObjectBase.set(this, 'rollBack', rollBack);
    RealmObjectBase.set(this, 'vehicleRegNumber', vehicleRegNumber);
    RealmObjectBase.set(this, 'contractStatus', contractStatus);
    RealmObjectBase.set(this, 'repoStatus', repoStatus);
    RealmObjectBase.set(this, 'brokenPTP', brokenPTP);
    RealmObjectBase.set(this, 'newAllocation', newAllocation);
    RealmObjectBase.set(this, 'followUp', followUp);
    RealmObjectBase.set(this, 'nbd', nbd);
    RealmObjectBase.set(this, 'fullyPaid', fullyPaid);
    RealmObjectBase.set(this, 'forwardFlow', forwardFlow);
    RealmObjectBase.set(this, 'unpaidThisMonth', unpaidThisMonth);
    RealmObjectBase.set(this, 'normalised', normalised);
    RealmObjectBase.set(this, 'syncDate', syncDate);
    RealmObjectBase.set(this, 'lineOfBusiness', lineOfBusiness);
    RealmObjectBase.set(
        this, 'preApprovedSettlementOffer', preApprovedSettlementOffer);
    RealmObjectBase.set(this, 'clusterId', clusterId);
    RealmObjectBase.set(this, 'customerName', customerName);
    RealmObjectBase.set(this, 'totalOverdue', totalOverdue);
    RealmObjectBase.set(this, 'nonStarter', nonStarter);
    RealmObjectBase.set(this, 'stabilised', stabilised);
    RealmObjectBase.set(this, 'partiallyPaid', partiallyPaid);
    RealmObjectBase.set(this, 'accountStatus', accountStatus);
    RealmObjectBase.set(this, 'lastTwoMonthNoMovement', lastTwoMonthNoMovement);
    RealmObjectBase.set(this, 'frequency', frequency);
    RealmObjectBase.set(
        this, 'lastThreeMonthNoMovement', lastThreeMonthNoMovement);
    RealmObjectBase.set(this, 'customerEmail', customerEmail);
    RealmObjectBase.set(this, 'supervisorVisitNeeded', supervisorVisitNeeded);
    RealmObjectBase.set(this, 'ageing', ageing);
    RealmObjectBase.set(this, 'approvedSettlement', approvedSettlement);
    RealmObjectBase.set(this, 'dDay', dDay);
    RealmObjectBase.set(this, 'legalInitiated', legalInitiated);
    RealmObjectBase.set(this, 'hpaNumber', hpaNumber);
    RealmObjectBase.set(this, 'nachActive', nachActive);
    RealmObjectBase.set(this, 'openPTP', openPTP);
    RealmObjectBase.set(this, 'monthOnBook36', monthOnBook36);
    RealmObjectBase.set<RealmList<ContactNumberListDB>>(
        this,
        'contactNumberDBList',
        RealmList<ContactNumberListDB>(contactNumberDBList));
    RealmObjectBase.set<RealmList<ContactAddressListDB>>(
        this,
        'contactAddressDBList',
        RealmList<ContactAddressListDB>(contactAddressDBList));
  }

  AllocatedAccountDB._();

  @override
  double? get aic => RealmObjectBase.get<double>(this, 'aic') as double?;
  @override
  set aic(double? value) => RealmObjectBase.set(this, 'aic', value);

  @override
  String get firstName =>
      RealmObjectBase.get<String>(this, 'firstName') as String;
  @override
  set firstName(String value) => RealmObjectBase.set(this, 'firstName', value);

  @override
  String? get middleName =>
      RealmObjectBase.get<String>(this, 'middleName') as String?;
  @override
  set middleName(String? value) =>
      RealmObjectBase.set(this, 'middleName', value);

  @override
  String get lastName =>
      RealmObjectBase.get<String>(this, 'lastName') as String;
  @override
  set lastName(String value) => RealmObjectBase.set(this, 'lastName', value);

  @override
  double get amount => RealmObjectBase.get<double>(this, 'amount') as double;
  @override
  set amount(double value) => RealmObjectBase.set(this, 'amount', value);

  @override
  double? get currentDemand =>
      RealmObjectBase.get<double>(this, 'currentDemand') as double?;
  @override
  set currentDemand(double? value) =>
      RealmObjectBase.set(this, 'currentDemand', value);

  @override
  String get riskRating =>
      RealmObjectBase.get<String>(this, 'riskRating') as String;
  @override
  set riskRating(String value) =>
      RealmObjectBase.set(this, 'riskRating', value);

  @override
  DateTime? get dDate =>
      RealmObjectBase.get<DateTime>(this, 'dDate') as DateTime?;
  @override
  set dDate(DateTime? value) => RealmObjectBase.set(this, 'dDate', value);

  @override
  int? get openingDpd => RealmObjectBase.get<int>(this, 'openingDpd') as int?;
  @override
  set openingDpd(int? value) => RealmObjectBase.set(this, 'openingDpd', value);

  @override
  int? get currentDpd => RealmObjectBase.get<int>(this, 'currentDpd') as int?;
  @override
  set currentDpd(int? value) => RealmObjectBase.set(this, 'currentDpd', value);

  @override
  bool? get ccReferred =>
      RealmObjectBase.get<bool>(this, 'ccReferred') as bool?;
  @override
  set ccReferred(bool? value) => RealmObjectBase.set(this, 'ccReferred', value);

  @override
  DateTime? get lastEmiDate =>
      RealmObjectBase.get<DateTime>(this, 'lastEmiDate') as DateTime?;
  @override
  set lastEmiDate(DateTime? value) =>
      RealmObjectBase.set(this, 'lastEmiDate', value);

  @override
  bool? get rollBack => RealmObjectBase.get<bool>(this, 'rollBack') as bool?;
  @override
  set rollBack(bool? value) => RealmObjectBase.set(this, 'rollBack', value);

  @override
  String? get vehicleRegNumber =>
      RealmObjectBase.get<String>(this, 'vehicleRegNumber') as String?;
  @override
  set vehicleRegNumber(String? value) =>
      RealmObjectBase.set(this, 'vehicleRegNumber', value);

  @override
  String? get contractStatus =>
      RealmObjectBase.get<String>(this, 'contractStatus') as String?;
  @override
  set contractStatus(String? value) =>
      RealmObjectBase.set(this, 'contractStatus', value);

  @override
  String? get repoStatus =>
      RealmObjectBase.get<String>(this, 'repoStatus') as String?;
  @override
  set repoStatus(String? value) =>
      RealmObjectBase.set(this, 'repoStatus', value);

  @override
  RealmList<ContactNumberListDB> get contactNumberDBList =>
      RealmObjectBase.get<ContactNumberListDB>(this, 'contactNumberDBList')
          as RealmList<ContactNumberListDB>;
  @override
  set contactNumberDBList(covariant RealmList<ContactNumberListDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  bool? get brokenPTP => RealmObjectBase.get<bool>(this, 'brokenPTP') as bool?;
  @override
  set brokenPTP(bool? value) => RealmObjectBase.set(this, 'brokenPTP', value);

  @override
  bool? get newAllocation =>
      RealmObjectBase.get<bool>(this, 'newAllocation') as bool?;
  @override
  set newAllocation(bool? value) =>
      RealmObjectBase.set(this, 'newAllocation', value);

  @override
  bool? get followUp => RealmObjectBase.get<bool>(this, 'followUp') as bool?;
  @override
  set followUp(bool? value) => RealmObjectBase.set(this, 'followUp', value);

  @override
  bool? get nbd => RealmObjectBase.get<bool>(this, 'nbd') as bool?;
  @override
  set nbd(bool? value) => RealmObjectBase.set(this, 'nbd', value);

  @override
  bool? get fullyPaid => RealmObjectBase.get<bool>(this, 'fullyPaid') as bool?;
  @override
  set fullyPaid(bool? value) => RealmObjectBase.set(this, 'fullyPaid', value);

  @override
  bool? get forwardFlow =>
      RealmObjectBase.get<bool>(this, 'forwardFlow') as bool?;
  @override
  set forwardFlow(bool? value) =>
      RealmObjectBase.set(this, 'forwardFlow', value);

  @override
  bool? get unpaidThisMonth =>
      RealmObjectBase.get<bool>(this, 'unpaidThisMonth') as bool?;
  @override
  set unpaidThisMonth(bool? value) =>
      RealmObjectBase.set(this, 'unpaidThisMonth', value);

  @override
  bool? get normalised =>
      RealmObjectBase.get<bool>(this, 'normalised') as bool?;
  @override
  set normalised(bool? value) => RealmObjectBase.set(this, 'normalised', value);

  @override
  DateTime get syncDate =>
      RealmObjectBase.get<DateTime>(this, 'syncDate') as DateTime;
  @override
  set syncDate(DateTime value) => RealmObjectBase.set(this, 'syncDate', value);

  @override
  String? get lineOfBusiness =>
      RealmObjectBase.get<String>(this, 'lineOfBusiness') as String?;
  @override
  set lineOfBusiness(String? value) =>
      RealmObjectBase.set(this, 'lineOfBusiness', value);

  @override
  bool? get preApprovedSettlementOffer =>
      RealmObjectBase.get<bool>(this, 'preApprovedSettlementOffer') as bool?;
  @override
  set preApprovedSettlementOffer(bool? value) =>
      RealmObjectBase.set(this, 'preApprovedSettlementOffer', value);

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
  double? get totalOverdue =>
      RealmObjectBase.get<double>(this, 'totalOverdue') as double?;
  @override
  set totalOverdue(double? value) =>
      RealmObjectBase.set(this, 'totalOverdue', value);

  @override
  bool? get nonStarter =>
      RealmObjectBase.get<bool>(this, 'nonStarter') as bool?;
  @override
  set nonStarter(bool? value) => RealmObjectBase.set(this, 'nonStarter', value);

  @override
  RealmList<ContactAddressListDB> get contactAddressDBList =>
      RealmObjectBase.get<ContactAddressListDB>(this, 'contactAddressDBList')
          as RealmList<ContactAddressListDB>;
  @override
  set contactAddressDBList(covariant RealmList<ContactAddressListDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  bool? get stabilised =>
      RealmObjectBase.get<bool>(this, 'stabilised') as bool?;
  @override
  set stabilised(bool? value) => RealmObjectBase.set(this, 'stabilised', value);

  @override
  bool? get partiallyPaid =>
      RealmObjectBase.get<bool>(this, 'partiallyPaid') as bool?;
  @override
  set partiallyPaid(bool? value) =>
      RealmObjectBase.set(this, 'partiallyPaid', value);

  @override
  String get accountStatus =>
      RealmObjectBase.get<String>(this, 'accountStatus') as String;
  @override
  set accountStatus(String value) =>
      RealmObjectBase.set(this, 'accountStatus', value);

  @override
  bool? get lastTwoMonthNoMovement =>
      RealmObjectBase.get<bool>(this, 'lastTwoMonthNoMovement') as bool?;
  @override
  set lastTwoMonthNoMovement(bool? value) =>
      RealmObjectBase.set(this, 'lastTwoMonthNoMovement', value);

  @override
  String? get frequency =>
      RealmObjectBase.get<String>(this, 'frequency') as String?;
  @override
  set frequency(String? value) => RealmObjectBase.set(this, 'frequency', value);

  @override
  bool? get lastThreeMonthNoMovement =>
      RealmObjectBase.get<bool>(this, 'lastThreeMonthNoMovement') as bool?;
  @override
  set lastThreeMonthNoMovement(bool? value) =>
      RealmObjectBase.set(this, 'lastThreeMonthNoMovement', value);

  @override
  String? get customerEmail =>
      RealmObjectBase.get<String>(this, 'customerEmail') as String?;
  @override
  set customerEmail(String? value) =>
      RealmObjectBase.set(this, 'customerEmail', value);

  @override
  bool? get supervisorVisitNeeded =>
      RealmObjectBase.get<bool>(this, 'supervisorVisitNeeded') as bool?;
  @override
  set supervisorVisitNeeded(bool? value) =>
      RealmObjectBase.set(this, 'supervisorVisitNeeded', value);

  @override
  int? get ageing => RealmObjectBase.get<int>(this, 'ageing') as int?;
  @override
  set ageing(int? value) => RealmObjectBase.set(this, 'ageing', value);

  @override
  bool? get approvedSettlement =>
      RealmObjectBase.get<bool>(this, 'approvedSettlement') as bool?;
  @override
  set approvedSettlement(bool? value) =>
      RealmObjectBase.set(this, 'approvedSettlement', value);

  @override
  int? get dDay => RealmObjectBase.get<int>(this, 'dDay') as int?;
  @override
  set dDay(int? value) => RealmObjectBase.set(this, 'dDay', value);

  @override
  bool? get legalInitiated =>
      RealmObjectBase.get<bool>(this, 'legalInitiated') as bool?;
  @override
  set legalInitiated(bool? value) =>
      RealmObjectBase.set(this, 'legalInitiated', value);

  @override
  String get hpaNumber =>
      RealmObjectBase.get<String>(this, 'hpaNumber') as String;
  @override
  set hpaNumber(String value) => RealmObjectBase.set(this, 'hpaNumber', value);

  @override
  bool? get nachActive =>
      RealmObjectBase.get<bool>(this, 'nachActive') as bool?;
  @override
  set nachActive(bool? value) => RealmObjectBase.set(this, 'nachActive', value);

  @override
  bool? get openPTP => RealmObjectBase.get<bool>(this, 'openPTP') as bool?;
  @override
  set openPTP(bool? value) => RealmObjectBase.set(this, 'openPTP', value);

  @override
  bool? get monthOnBook36 =>
      RealmObjectBase.get<bool>(this, 'monthOnBook36') as bool?;
  @override
  set monthOnBook36(bool? value) =>
      RealmObjectBase.set(this, 'monthOnBook36', value);

  @override
  Stream<RealmObjectChanges<AllocatedAccountDB>> get changes =>
      RealmObjectBase.getChanges<AllocatedAccountDB>(this);

  @override
  AllocatedAccountDB freeze() =>
      RealmObjectBase.freezeObject<AllocatedAccountDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(AllocatedAccountDB._);
    return const SchemaObject(
        ObjectType.realmObject, AllocatedAccountDB, 'AllocatedAccountDB', [
      SchemaProperty('aic', RealmPropertyType.double, optional: true),
      SchemaProperty('firstName', RealmPropertyType.string),
      SchemaProperty('middleName', RealmPropertyType.string, optional: true),
      SchemaProperty('lastName', RealmPropertyType.string),
      SchemaProperty('amount', RealmPropertyType.double),
      SchemaProperty('currentDemand', RealmPropertyType.double, optional: true),
      SchemaProperty('riskRating', RealmPropertyType.string),
      SchemaProperty('dDate', RealmPropertyType.timestamp, optional: true),
      SchemaProperty('openingDpd', RealmPropertyType.int, optional: true),
      SchemaProperty('currentDpd', RealmPropertyType.int, optional: true),
      SchemaProperty('ccReferred', RealmPropertyType.bool, optional: true),
      SchemaProperty('lastEmiDate', RealmPropertyType.timestamp,
          optional: true),
      SchemaProperty('rollBack', RealmPropertyType.bool, optional: true),
      SchemaProperty('vehicleRegNumber', RealmPropertyType.string,
          optional: true),
      SchemaProperty('contractStatus', RealmPropertyType.string,
          optional: true),
      SchemaProperty('repoStatus', RealmPropertyType.string, optional: true),
      SchemaProperty('contactNumberDBList', RealmPropertyType.object,
          linkTarget: 'ContactNumberListDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('brokenPTP', RealmPropertyType.bool, optional: true),
      SchemaProperty('newAllocation', RealmPropertyType.bool, optional: true),
      SchemaProperty('followUp', RealmPropertyType.bool, optional: true),
      SchemaProperty('nbd', RealmPropertyType.bool, optional: true),
      SchemaProperty('fullyPaid', RealmPropertyType.bool, optional: true),
      SchemaProperty('forwardFlow', RealmPropertyType.bool, optional: true),
      SchemaProperty('unpaidThisMonth', RealmPropertyType.bool, optional: true),
      SchemaProperty('normalised', RealmPropertyType.bool, optional: true),
      SchemaProperty('syncDate', RealmPropertyType.timestamp),
      SchemaProperty('lineOfBusiness', RealmPropertyType.string,
          optional: true),
      SchemaProperty('preApprovedSettlementOffer', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('clusterId', RealmPropertyType.string, optional: true),
      SchemaProperty('customerName', RealmPropertyType.string, optional: true),
      SchemaProperty('totalOverdue', RealmPropertyType.double, optional: true),
      SchemaProperty('nonStarter', RealmPropertyType.bool, optional: true),
      SchemaProperty('contactAddressDBList', RealmPropertyType.object,
          linkTarget: 'ContactAddressListDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('stabilised', RealmPropertyType.bool, optional: true),
      SchemaProperty('partiallyPaid', RealmPropertyType.bool, optional: true),
      SchemaProperty('accountStatus', RealmPropertyType.string),
      SchemaProperty('lastTwoMonthNoMovement', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('frequency', RealmPropertyType.string, optional: true),
      SchemaProperty('lastThreeMonthNoMovement', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('customerEmail', RealmPropertyType.string, optional: true),
      SchemaProperty('supervisorVisitNeeded', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('ageing', RealmPropertyType.int, optional: true),
      SchemaProperty('approvedSettlement', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('dDay', RealmPropertyType.int, optional: true),
      SchemaProperty('legalInitiated', RealmPropertyType.bool, optional: true),
      SchemaProperty('hpaNumber', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('nachActive', RealmPropertyType.bool, optional: true),
      SchemaProperty('openPTP', RealmPropertyType.bool, optional: true),
      SchemaProperty('monthOnBook36', RealmPropertyType.bool, optional: true),
    ]);
  }
}

class ContactNumberListDB extends _ContactNumberListDB
    with RealmEntity, RealmObjectBase, RealmObject {
  ContactNumberListDB(
    int? primaryBorrowerContactNumberId, {
    String? primaryBorrowerContactNumberType,
    String? contactNumber,
    bool? invalidContactNumber,
  }) {
    RealmObjectBase.set(
        this, 'primaryBorrowerContactNumberId', primaryBorrowerContactNumberId);
    RealmObjectBase.set(this, 'primaryBorrowerContactNumberType',
        primaryBorrowerContactNumberType);
    RealmObjectBase.set(this, 'contactNumber', contactNumber);
    RealmObjectBase.set(this, 'invalidContactNumber', invalidContactNumber);
  }

  ContactNumberListDB._();

  @override
  int? get primaryBorrowerContactNumberId =>
      RealmObjectBase.get<int>(this, 'primaryBorrowerContactNumberId') as int?;
  @override
  set primaryBorrowerContactNumberId(int? value) =>
      RealmObjectBase.set(this, 'primaryBorrowerContactNumberId', value);

  @override
  String? get primaryBorrowerContactNumberType =>
      RealmObjectBase.get<String>(this, 'primaryBorrowerContactNumberType')
          as String?;
  @override
  set primaryBorrowerContactNumberType(String? value) =>
      RealmObjectBase.set(this, 'primaryBorrowerContactNumberType', value);

  @override
  String? get contactNumber =>
      RealmObjectBase.get<String>(this, 'contactNumber') as String?;
  @override
  set contactNumber(String? value) =>
      RealmObjectBase.set(this, 'contactNumber', value);

  @override
  bool? get invalidContactNumber =>
      RealmObjectBase.get<bool>(this, 'invalidContactNumber') as bool?;
  @override
  set invalidContactNumber(bool? value) =>
      RealmObjectBase.set(this, 'invalidContactNumber', value);

  @override
  Stream<RealmObjectChanges<ContactNumberListDB>> get changes =>
      RealmObjectBase.getChanges<ContactNumberListDB>(this);

  @override
  ContactNumberListDB freeze() =>
      RealmObjectBase.freezeObject<ContactNumberListDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(ContactNumberListDB._);
    return const SchemaObject(
        ObjectType.realmObject, ContactNumberListDB, 'ContactNumberListDB', [
      SchemaProperty('primaryBorrowerContactNumberId', RealmPropertyType.int,
          optional: true, primaryKey: true),
      SchemaProperty(
          'primaryBorrowerContactNumberType', RealmPropertyType.string,
          optional: true),
      SchemaProperty('contactNumber', RealmPropertyType.string, optional: true),
      SchemaProperty('invalidContactNumber', RealmPropertyType.bool,
          optional: true),
    ]);
  }
}

class ContactAddressListDB extends _ContactAddressListDB
    with RealmEntity, RealmObjectBase, RealmObject {
  ContactAddressListDB(
    int? primaryBorrowerAddressId, {
    String? primaryBorrowerAddressType,
    String? addressLine1,
    String? addressLine2,
    String? addressLine3,
    String? city,
    String? state,
  }) {
    RealmObjectBase.set(
        this, 'primaryBorrowerAddressId', primaryBorrowerAddressId);
    RealmObjectBase.set(
        this, 'primaryBorrowerAddressType', primaryBorrowerAddressType);
    RealmObjectBase.set(this, 'addressLine1', addressLine1);
    RealmObjectBase.set(this, 'addressLine2', addressLine2);
    RealmObjectBase.set(this, 'addressLine3', addressLine3);
    RealmObjectBase.set(this, 'city', city);
    RealmObjectBase.set(this, 'state', state);
  }

  ContactAddressListDB._();

  @override
  int? get primaryBorrowerAddressId =>
      RealmObjectBase.get<int>(this, 'primaryBorrowerAddressId') as int?;
  @override
  set primaryBorrowerAddressId(int? value) =>
      RealmObjectBase.set(this, 'primaryBorrowerAddressId', value);

  @override
  String? get primaryBorrowerAddressType =>
      RealmObjectBase.get<String>(this, 'primaryBorrowerAddressType')
          as String?;
  @override
  set primaryBorrowerAddressType(String? value) =>
      RealmObjectBase.set(this, 'primaryBorrowerAddressType', value);

  @override
  String? get addressLine1 =>
      RealmObjectBase.get<String>(this, 'addressLine1') as String?;
  @override
  set addressLine1(String? value) =>
      RealmObjectBase.set(this, 'addressLine1', value);

  @override
  String? get addressLine2 =>
      RealmObjectBase.get<String>(this, 'addressLine2') as String?;
  @override
  set addressLine2(String? value) =>
      RealmObjectBase.set(this, 'addressLine2', value);

  @override
  String? get addressLine3 =>
      RealmObjectBase.get<String>(this, 'addressLine3') as String?;
  @override
  set addressLine3(String? value) =>
      RealmObjectBase.set(this, 'addressLine3', value);

  @override
  String? get city => RealmObjectBase.get<String>(this, 'city') as String?;
  @override
  set city(String? value) => RealmObjectBase.set(this, 'city', value);

  @override
  String? get state => RealmObjectBase.get<String>(this, 'state') as String?;
  @override
  set state(String? value) => RealmObjectBase.set(this, 'state', value);

  @override
  Stream<RealmObjectChanges<ContactAddressListDB>> get changes =>
      RealmObjectBase.getChanges<ContactAddressListDB>(this);

  @override
  ContactAddressListDB freeze() =>
      RealmObjectBase.freezeObject<ContactAddressListDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(ContactAddressListDB._);
    return const SchemaObject(
        ObjectType.realmObject, ContactAddressListDB, 'ContactAddressListDB', [
      SchemaProperty('primaryBorrowerAddressId', RealmPropertyType.int,
          optional: true, primaryKey: true),
      SchemaProperty('primaryBorrowerAddressType', RealmPropertyType.string,
          optional: true),
      SchemaProperty('addressLine1', RealmPropertyType.string, optional: true),
      SchemaProperty('addressLine2', RealmPropertyType.string, optional: true),
      SchemaProperty('addressLine3', RealmPropertyType.string, optional: true),
      SchemaProperty('city', RealmPropertyType.string, optional: true),
      SchemaProperty('state', RealmPropertyType.string, optional: true),
    ]);
  }
}

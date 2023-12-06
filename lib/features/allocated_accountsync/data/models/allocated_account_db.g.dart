// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocated_account_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class AllocatedAccountDB extends _AllocatedAccountDB
    with RealmEntity, RealmObjectBase, RealmObject {
  AllocatedAccountDB(
    String? firstName,
    String? lastName,
    double? amount,
    String? riskRating,
    DateTime? syncDate,
    String? hpaNumber,
    String? accountStatus, {
    bool? monthOnBook36,
    String? middleName,
    double? currentDemand,
    DateTime? dDate,
    int? openingDpd,
    int? currentDpd,
    bool? ccReferred,
    bool? forwardFlow,
    int? ageing,
    int? dDay,
    bool? openPTP,
    bool? brokenPTP,
    bool? newAllocation,
    bool? followUp,
    bool? nbd,
    double? aic,
    bool? partiallyPaid,
    bool? rollBack,
    bool? stabilised,
    String? vehicleRegNumber,
    bool? supervisorVisitNeeded,
    bool? preApprovedSettlementOffer,
    bool? approvedSettlement,
    bool? legalInitiated,
    bool? nachActive,
    bool? nonStarter,
    bool? normalised,
    bool? fullyPaid,
    DateTime? lastEmiDate,
    bool? unpaidThisMonth,
    bool? lastTwoMonthNoMovement,
    String? frequency,
    bool? lastThreeMonthNoMovement,
  }) {
    RealmObjectBase.set(this, 'monthOnBook36', monthOnBook36);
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
    RealmObjectBase.set(this, 'forwardFlow', forwardFlow);
    RealmObjectBase.set(this, 'syncDate', syncDate);
    RealmObjectBase.set(this, 'hpaNumber', hpaNumber);
    RealmObjectBase.set(this, 'ageing', ageing);
    RealmObjectBase.set(this, 'dDay', dDay);
    RealmObjectBase.set(this, 'openPTP', openPTP);
    RealmObjectBase.set(this, 'brokenPTP', brokenPTP);
    RealmObjectBase.set(this, 'newAllocation', newAllocation);
    RealmObjectBase.set(this, 'followUp', followUp);
    RealmObjectBase.set(this, 'nbd', nbd);
    RealmObjectBase.set(this, 'aic', aic);
    RealmObjectBase.set(this, 'partiallyPaid', partiallyPaid);
    RealmObjectBase.set(this, 'rollBack', rollBack);
    RealmObjectBase.set(this, 'stabilised', stabilised);
    RealmObjectBase.set(this, 'vehicleRegNumber', vehicleRegNumber);
    RealmObjectBase.set(this, 'supervisorVisitNeeded', supervisorVisitNeeded);
    RealmObjectBase.set(
        this, 'preApprovedSettlementOffer', preApprovedSettlementOffer);
    RealmObjectBase.set(this, 'approvedSettlement', approvedSettlement);
    RealmObjectBase.set(this, 'legalInitiated', legalInitiated);
    RealmObjectBase.set(this, 'nachActive', nachActive);
    RealmObjectBase.set(this, 'nonStarter', nonStarter);
    RealmObjectBase.set(this, 'normalised', normalised);
    RealmObjectBase.set(this, 'fullyPaid', fullyPaid);
    RealmObjectBase.set(this, 'lastEmiDate', lastEmiDate);
    RealmObjectBase.set(this, 'unpaidThisMonth', unpaidThisMonth);
    RealmObjectBase.set(this, 'accountStatus', accountStatus);
    RealmObjectBase.set(this, 'lastTwoMonthNoMovement', lastTwoMonthNoMovement);
    RealmObjectBase.set(this, 'frequency', frequency);
    RealmObjectBase.set(
        this, 'lastThreeMonthNoMovement', lastThreeMonthNoMovement);
  }

  AllocatedAccountDB._();

  @override
  bool? get monthOnBook36 =>
      RealmObjectBase.get<bool>(this, 'monthOnBook36') as bool?;
  @override
  set monthOnBook36(bool? value) =>
      RealmObjectBase.set(this, 'monthOnBook36', value);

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
  bool? get forwardFlow =>
      RealmObjectBase.get<bool>(this, 'forwardFlow') as bool?;
  @override
  set forwardFlow(bool? value) =>
      RealmObjectBase.set(this, 'forwardFlow', value);

  @override
  DateTime get syncDate =>
      RealmObjectBase.get<DateTime>(this, 'syncDate') as DateTime;
  @override
  set syncDate(DateTime value) => RealmObjectBase.set(this, 'syncDate', value);

  @override
  String get hpaNumber =>
      RealmObjectBase.get<String>(this, 'hpaNumber') as String;
  @override
  set hpaNumber(String value) => RealmObjectBase.set(this, 'hpaNumber', value);

  @override
  int? get ageing => RealmObjectBase.get<int>(this, 'ageing') as int?;
  @override
  set ageing(int? value) => RealmObjectBase.set(this, 'ageing', value);

  @override
  int? get dDay => RealmObjectBase.get<int>(this, 'dDay') as int?;
  @override
  set dDay(int? value) => RealmObjectBase.set(this, 'dDay', value);

  @override
  bool? get openPTP => RealmObjectBase.get<bool>(this, 'openPTP') as bool?;
  @override
  set openPTP(bool? value) => RealmObjectBase.set(this, 'openPTP', value);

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
  double? get aic => RealmObjectBase.get<double>(this, 'aic') as double?;
  @override
  set aic(double? value) => RealmObjectBase.set(this, 'aic', value);

  @override
  bool? get partiallyPaid =>
      RealmObjectBase.get<bool>(this, 'partiallyPaid') as bool?;
  @override
  set partiallyPaid(bool? value) =>
      RealmObjectBase.set(this, 'partiallyPaid', value);

  @override
  bool? get rollBack => RealmObjectBase.get<bool>(this, 'rollBack') as bool?;
  @override
  set rollBack(bool? value) => RealmObjectBase.set(this, 'rollBack', value);

  @override
  bool? get stabilised =>
      RealmObjectBase.get<bool>(this, 'stabilised') as bool?;
  @override
  set stabilised(bool? value) => RealmObjectBase.set(this, 'stabilised', value);

  @override
  String? get vehicleRegNumber =>
      RealmObjectBase.get<String>(this, 'vehicleRegNumber') as String?;
  @override
  set vehicleRegNumber(String? value) =>
      RealmObjectBase.set(this, 'vehicleRegNumber', value);

  @override
  bool? get supervisorVisitNeeded =>
      RealmObjectBase.get<bool>(this, 'supervisorVisitNeeded') as bool?;
  @override
  set supervisorVisitNeeded(bool? value) =>
      RealmObjectBase.set(this, 'supervisorVisitNeeded', value);

  @override
  bool? get preApprovedSettlementOffer =>
      RealmObjectBase.get<bool>(this, 'preApprovedSettlementOffer') as bool?;
  @override
  set preApprovedSettlementOffer(bool? value) =>
      RealmObjectBase.set(this, 'preApprovedSettlementOffer', value);

  @override
  bool? get approvedSettlement =>
      RealmObjectBase.get<bool>(this, 'approvedSettlement') as bool?;
  @override
  set approvedSettlement(bool? value) =>
      RealmObjectBase.set(this, 'approvedSettlement', value);

  @override
  bool? get legalInitiated =>
      RealmObjectBase.get<bool>(this, 'legalInitiated') as bool?;
  @override
  set legalInitiated(bool? value) =>
      RealmObjectBase.set(this, 'legalInitiated', value);

  @override
  bool? get nachActive =>
      RealmObjectBase.get<bool>(this, 'nachActive') as bool?;
  @override
  set nachActive(bool? value) => RealmObjectBase.set(this, 'nachActive', value);

  @override
  bool? get nonStarter =>
      RealmObjectBase.get<bool>(this, 'nonStarter') as bool?;
  @override
  set nonStarter(bool? value) => RealmObjectBase.set(this, 'nonStarter', value);

  @override
  bool? get normalised =>
      RealmObjectBase.get<bool>(this, 'normalised') as bool?;
  @override
  set normalised(bool? value) => RealmObjectBase.set(this, 'normalised', value);

  @override
  bool? get fullyPaid => RealmObjectBase.get<bool>(this, 'fullyPaid') as bool?;
  @override
  set fullyPaid(bool? value) => RealmObjectBase.set(this, 'fullyPaid', value);

  @override
  DateTime? get lastEmiDate =>
      RealmObjectBase.get<DateTime>(this, 'lastEmiDate') as DateTime?;
  @override
  set lastEmiDate(DateTime? value) =>
      RealmObjectBase.set(this, 'lastEmiDate', value);

  @override
  bool? get unpaidThisMonth =>
      RealmObjectBase.get<bool>(this, 'unpaidThisMonth') as bool?;
  @override
  set unpaidThisMonth(bool? value) =>
      RealmObjectBase.set(this, 'unpaidThisMonth', value);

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
      SchemaProperty('monthOnBook36', RealmPropertyType.bool, optional: true),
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
      SchemaProperty('forwardFlow', RealmPropertyType.bool, optional: true),
      SchemaProperty('syncDate', RealmPropertyType.timestamp),
      SchemaProperty('hpaNumber', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('ageing', RealmPropertyType.int, optional: true),
      SchemaProperty('dDay', RealmPropertyType.int, optional: true),
      SchemaProperty('openPTP', RealmPropertyType.bool, optional: true),
      SchemaProperty('brokenPTP', RealmPropertyType.bool, optional: true),
      SchemaProperty('newAllocation', RealmPropertyType.bool, optional: true),
      SchemaProperty('followUp', RealmPropertyType.bool, optional: true),
      SchemaProperty('nbd', RealmPropertyType.bool, optional: true),
      SchemaProperty('aic', RealmPropertyType.double, optional: true),
      SchemaProperty('partiallyPaid', RealmPropertyType.bool, optional: true),
      SchemaProperty('rollBack', RealmPropertyType.bool, optional: true),
      SchemaProperty('stabilised', RealmPropertyType.bool, optional: true),
      SchemaProperty('vehicleRegNumber', RealmPropertyType.string,
          optional: true),
      SchemaProperty('supervisorVisitNeeded', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('preApprovedSettlementOffer', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('approvedSettlement', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('legalInitiated', RealmPropertyType.bool, optional: true),
      SchemaProperty('nachActive', RealmPropertyType.bool, optional: true),
      SchemaProperty('nonStarter', RealmPropertyType.bool, optional: true),
      SchemaProperty('normalised', RealmPropertyType.bool, optional: true),
      SchemaProperty('fullyPaid', RealmPropertyType.bool, optional: true),
      SchemaProperty('lastEmiDate', RealmPropertyType.timestamp,
          optional: true),
      SchemaProperty('unpaidThisMonth', RealmPropertyType.bool, optional: true),
      SchemaProperty('accountStatus', RealmPropertyType.string),
      SchemaProperty('lastTwoMonthNoMovement', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('frequency', RealmPropertyType.string, optional: true),
      SchemaProperty('lastThreeMonthNoMovement', RealmPropertyType.bool,
          optional: true),
    ]);
  }
}

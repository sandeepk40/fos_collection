// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_data_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class UserInfoDataDB extends _UserInfoDataDB
    with RealmEntity, RealmObjectBase, RealmObject {
  UserInfoDataDB(
    String empCode,
    String name,
    String designationCode,
    String branchCode,
    String mailId,
    String mobileNo,
    String reportingTo,
    String verticalCode,
  ) {
    RealmObjectBase.set(this, 'empCode', empCode);
    RealmObjectBase.set(this, 'name', name);
    RealmObjectBase.set(this, 'designationCode', designationCode);
    RealmObjectBase.set(this, 'branchCode', branchCode);
    RealmObjectBase.set(this, 'mailId', mailId);
    RealmObjectBase.set(this, 'mobileNo', mobileNo);
    RealmObjectBase.set(this, 'reportingTo', reportingTo);
    RealmObjectBase.set(this, 'verticalCode', verticalCode);
  }

  UserInfoDataDB._();

  @override
  String get empCode => RealmObjectBase.get<String>(this, 'empCode') as String;
  @override
  set empCode(String value) => RealmObjectBase.set(this, 'empCode', value);

  @override
  String get name => RealmObjectBase.get<String>(this, 'name') as String;
  @override
  set name(String value) => RealmObjectBase.set(this, 'name', value);

  @override
  String get designationCode =>
      RealmObjectBase.get<String>(this, 'designationCode') as String;
  @override
  set designationCode(String value) =>
      RealmObjectBase.set(this, 'designationCode', value);

  @override
  String get branchCode =>
      RealmObjectBase.get<String>(this, 'branchCode') as String;
  @override
  set branchCode(String value) =>
      RealmObjectBase.set(this, 'branchCode', value);

  @override
  String get mailId => RealmObjectBase.get<String>(this, 'mailId') as String;
  @override
  set mailId(String value) => RealmObjectBase.set(this, 'mailId', value);

  @override
  String get mobileNo =>
      RealmObjectBase.get<String>(this, 'mobileNo') as String;
  @override
  set mobileNo(String value) => RealmObjectBase.set(this, 'mobileNo', value);

  @override
  String get reportingTo =>
      RealmObjectBase.get<String>(this, 'reportingTo') as String;
  @override
  set reportingTo(String value) =>
      RealmObjectBase.set(this, 'reportingTo', value);

  @override
  String get verticalCode =>
      RealmObjectBase.get<String>(this, 'verticalCode') as String;
  @override
  set verticalCode(String value) =>
      RealmObjectBase.set(this, 'verticalCode', value);

  @override
  Stream<RealmObjectChanges<UserInfoDataDB>> get changes =>
      RealmObjectBase.getChanges<UserInfoDataDB>(this);

  @override
  UserInfoDataDB freeze() => RealmObjectBase.freezeObject<UserInfoDataDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(UserInfoDataDB._);
    return const SchemaObject(
        ObjectType.realmObject, UserInfoDataDB, 'UserInfoDataDB', [
      SchemaProperty('empCode', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('name', RealmPropertyType.string),
      SchemaProperty('designationCode', RealmPropertyType.string),
      SchemaProperty('branchCode', RealmPropertyType.string),
      SchemaProperty('mailId', RealmPropertyType.string),
      SchemaProperty('mobileNo', RealmPropertyType.string),
      SchemaProperty('reportingTo', RealmPropertyType.string),
      SchemaProperty('verticalCode', RealmPropertyType.string),
    ]);
  }
}

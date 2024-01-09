// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_data.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class UserInfoData extends _UserInfoData
    with RealmEntity, RealmObjectBase, RealmObject {
  UserInfoData(
    String empCode,
    String name,
    String designationCode,
    String branchCode,
    String emailId,
    String mobileNo,
    String reportingTo,
    String userRole,
  ) {
    RealmObjectBase.set(this, 'empCode', empCode);
    RealmObjectBase.set(this, 'name', name);
    RealmObjectBase.set(this, 'designationCode', designationCode);
    RealmObjectBase.set(this, 'branchCode', branchCode);
    RealmObjectBase.set(this, 'emailId', emailId);
    RealmObjectBase.set(this, 'mobileNo', mobileNo);
    RealmObjectBase.set(this, 'reportingTo', reportingTo);
    RealmObjectBase.set(this, 'userRole', userRole);
  }

  UserInfoData._();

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
  String get emailId => RealmObjectBase.get<String>(this, 'emailId') as String;
  @override
  set emailId(String value) => RealmObjectBase.set(this, 'emailId', value);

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
  String get userRole =>
      RealmObjectBase.get<String>(this, 'userRole') as String;
  @override
  set userRole(String value) => RealmObjectBase.set(this, 'userRole', value);

  @override
  Stream<RealmObjectChanges<UserInfoData>> get changes =>
      RealmObjectBase.getChanges<UserInfoData>(this);

  @override
  UserInfoData freeze() => RealmObjectBase.freezeObject<UserInfoData>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(UserInfoData._);
    return const SchemaObject(
        ObjectType.realmObject, UserInfoData, 'UserInfoData', [
      SchemaProperty('empCode', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('name', RealmPropertyType.string),
      SchemaProperty('designationCode', RealmPropertyType.string),
      SchemaProperty('branchCode', RealmPropertyType.string),
      SchemaProperty('emailId', RealmPropertyType.string),
      SchemaProperty('mobileNo', RealmPropertyType.string),
      SchemaProperty('reportingTo', RealmPropertyType.string),
      SchemaProperty('userRole', RealmPropertyType.string),
    ]);
  }
}

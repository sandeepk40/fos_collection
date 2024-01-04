// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class NotificationsDB extends _NotificationsDB
    with RealmEntity, RealmObjectBase, RealmObject {
  NotificationsDB(
    int notificationId, {
    String? notificationType,
    String? accountNumber,
    DateTime? notificationTime,
    bool? isNotificationRead,
    String? notificationGroup,
  }) {
    RealmObjectBase.set(this, 'notificationId', notificationId);
    RealmObjectBase.set(this, 'notificationType', notificationType);
    RealmObjectBase.set(this, 'accountNumber', accountNumber);
    RealmObjectBase.set(this, 'notificationTime', notificationTime);
    RealmObjectBase.set(this, 'isNotificationRead', isNotificationRead);
    RealmObjectBase.set(this, 'notificationGroup', notificationGroup);
  }

  NotificationsDB._();

  @override
  int get notificationId =>
      RealmObjectBase.get<int>(this, 'notificationId') as int;
  @override
  set notificationId(int value) =>
      RealmObjectBase.set(this, 'notificationId', value);

  @override
  String? get notificationType =>
      RealmObjectBase.get<String>(this, 'notificationType') as String?;
  @override
  set notificationType(String? value) =>
      RealmObjectBase.set(this, 'notificationType', value);

  @override
  String? get accountNumber =>
      RealmObjectBase.get<String>(this, 'accountNumber') as String?;
  @override
  set accountNumber(String? value) =>
      RealmObjectBase.set(this, 'accountNumber', value);

  @override
  DateTime? get notificationTime =>
      RealmObjectBase.get<DateTime>(this, 'notificationTime') as DateTime?;
  @override
  set notificationTime(DateTime? value) =>
      RealmObjectBase.set(this, 'notificationTime', value);

  @override
  bool? get isNotificationRead =>
      RealmObjectBase.get<bool>(this, 'isNotificationRead') as bool?;
  @override
  set isNotificationRead(bool? value) =>
      RealmObjectBase.set(this, 'isNotificationRead', value);

  @override
  String? get notificationGroup =>
      RealmObjectBase.get<String>(this, 'notificationGroup') as String?;
  @override
  set notificationGroup(String? value) =>
      RealmObjectBase.set(this, 'notificationGroup', value);

  @override
  Stream<RealmObjectChanges<NotificationsDB>> get changes =>
      RealmObjectBase.getChanges<NotificationsDB>(this);

  @override
  NotificationsDB freeze() =>
      RealmObjectBase.freezeObject<NotificationsDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(NotificationsDB._);
    return const SchemaObject(
        ObjectType.realmObject, NotificationsDB, 'NotificationsDB', [
      SchemaProperty('notificationId', RealmPropertyType.int, primaryKey: true),
      SchemaProperty('notificationType', RealmPropertyType.string,
          optional: true),
      SchemaProperty('accountNumber', RealmPropertyType.string, optional: true),
      SchemaProperty('notificationTime', RealmPropertyType.timestamp,
          optional: true),
      SchemaProperty('isNotificationRead', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('notificationGroup', RealmPropertyType.string,
          optional: true),
    ]);
  }
}

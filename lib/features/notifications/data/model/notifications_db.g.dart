// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class NotificationsDB extends _NotificationsDB
    with RealmEntity, RealmObjectBase, RealmObject {
  NotificationsDB(
    String id, {
    String? notificationType,
    int? notificationTime,
    bool? isNotificationRead,
    Iterable<NotificationDetailDB> notifications = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'notificationType', notificationType);
    RealmObjectBase.set(this, 'notificationTime', notificationTime);
    RealmObjectBase.set(this, 'isNotificationRead', isNotificationRead);
    RealmObjectBase.set<RealmList<NotificationDetailDB>>(
        this, 'notifications', RealmList<NotificationDetailDB>(notifications));
  }

  NotificationsDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String? get notificationType =>
      RealmObjectBase.get<String>(this, 'notificationType') as String?;
  @override
  set notificationType(String? value) =>
      RealmObjectBase.set(this, 'notificationType', value);

  @override
  RealmList<NotificationDetailDB> get notifications =>
      RealmObjectBase.get<NotificationDetailDB>(this, 'notifications')
          as RealmList<NotificationDetailDB>;
  @override
  set notifications(covariant RealmList<NotificationDetailDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  int? get notificationTime =>
      RealmObjectBase.get<int>(this, 'notificationTime') as int?;
  @override
  set notificationTime(int? value) =>
      RealmObjectBase.set(this, 'notificationTime', value);

  @override
  bool? get isNotificationRead =>
      RealmObjectBase.get<bool>(this, 'isNotificationRead') as bool?;
  @override
  set isNotificationRead(bool? value) =>
      RealmObjectBase.set(this, 'isNotificationRead', value);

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
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('notificationType', RealmPropertyType.string,
          optional: true),
      SchemaProperty('notifications', RealmPropertyType.object,
          linkTarget: 'NotificationDetailDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('notificationTime', RealmPropertyType.int, optional: true),
      SchemaProperty('isNotificationRead', RealmPropertyType.bool,
          optional: true),
    ]);
  }
}

class NotificationDetailDB extends _NotificationDetailDB
    with RealmEntity, RealmObjectBase, RealmObject {
  NotificationDetailDB(
    int notificationId,
    String loanAccountNumber, {
    int? notificationTime,
  }) {
    RealmObjectBase.set(this, 'notificationId', notificationId);
    RealmObjectBase.set(this, 'loanAccountNumber', loanAccountNumber);
    RealmObjectBase.set(this, 'notificationTime', notificationTime);
  }

  NotificationDetailDB._();

  @override
  int get notificationId =>
      RealmObjectBase.get<int>(this, 'notificationId') as int;
  @override
  set notificationId(int value) =>
      RealmObjectBase.set(this, 'notificationId', value);

  @override
  String get loanAccountNumber =>
      RealmObjectBase.get<String>(this, 'loanAccountNumber') as String;
  @override
  set loanAccountNumber(String value) =>
      RealmObjectBase.set(this, 'loanAccountNumber', value);

  @override
  int? get notificationTime =>
      RealmObjectBase.get<int>(this, 'notificationTime') as int?;
  @override
  set notificationTime(int? value) =>
      RealmObjectBase.set(this, 'notificationTime', value);

  @override
  Stream<RealmObjectChanges<NotificationDetailDB>> get changes =>
      RealmObjectBase.getChanges<NotificationDetailDB>(this);

  @override
  NotificationDetailDB freeze() =>
      RealmObjectBase.freezeObject<NotificationDetailDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(NotificationDetailDB._);
    return const SchemaObject(
        ObjectType.realmObject, NotificationDetailDB, 'NotificationDetailDB', [
      SchemaProperty('notificationId', RealmPropertyType.int, primaryKey: true),
      SchemaProperty('loanAccountNumber', RealmPropertyType.string),
      SchemaProperty('notificationTime', RealmPropertyType.int, optional: true),
    ]);
  }
}
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class NotificationsDB extends _NotificationsDB
    with RealmEntity, RealmObjectBase, RealmObject {
  NotificationsDB(
    String id, {
    String? notificationType,
    int? notificationTime,
    bool? isNotificationRead,
    Iterable<NotificationDetailDB> notifications = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'notificationType', notificationType);
    RealmObjectBase.set(this, 'notificationTime', notificationTime);
    RealmObjectBase.set(this, 'isNotificationRead', isNotificationRead);
    RealmObjectBase.set<RealmList<NotificationDetailDB>>(
        this, 'notifications', RealmList<NotificationDetailDB>(notifications));
  }

  NotificationsDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String? get notificationType =>
      RealmObjectBase.get<String>(this, 'notificationType') as String?;
  @override
  set notificationType(String? value) =>
      RealmObjectBase.set(this, 'notificationType', value);

  @override
  RealmList<NotificationDetailDB> get notifications =>
      RealmObjectBase.get<NotificationDetailDB>(this, 'notifications')
          as RealmList<NotificationDetailDB>;
  @override
  set notifications(covariant RealmList<NotificationDetailDB> value) =>
      throw RealmUnsupportedSetError();

  @override
  int? get notificationTime =>
      RealmObjectBase.get<int>(this, 'notificationTime') as int?;
  @override
  set notificationTime(int? value) =>
      RealmObjectBase.set(this, 'notificationTime', value);

  @override
  bool? get isNotificationRead =>
      RealmObjectBase.get<bool>(this, 'isNotificationRead') as bool?;
  @override
  set isNotificationRead(bool? value) =>
      RealmObjectBase.set(this, 'isNotificationRead', value);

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
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('notificationType', RealmPropertyType.string,
          optional: true),
      SchemaProperty('notifications', RealmPropertyType.object,
          linkTarget: 'NotificationDetailDB',
          collectionType: RealmCollectionType.list),
      SchemaProperty('notificationTime', RealmPropertyType.int, optional: true),
      SchemaProperty('isNotificationRead', RealmPropertyType.bool,
          optional: true),
    ]);
  }
}

class NotificationDetailDB extends _NotificationDetailDB
    with RealmEntity, RealmObjectBase, RealmObject {
  NotificationDetailDB(
    int notificationId,
    String loanAccountNumber, {
    int? notificationTime,
  }) {
    RealmObjectBase.set(this, 'notificationId', notificationId);
    RealmObjectBase.set(this, 'loanAccountNumber', loanAccountNumber);
    RealmObjectBase.set(this, 'notificationTime', notificationTime);
  }

  NotificationDetailDB._();

  @override
  int get notificationId =>
      RealmObjectBase.get<int>(this, 'notificationId') as int;
  @override
  set notificationId(int value) =>
      RealmObjectBase.set(this, 'notificationId', value);

  @override
  String get loanAccountNumber =>
      RealmObjectBase.get<String>(this, 'loanAccountNumber') as String;
  @override
  set loanAccountNumber(String value) =>
      RealmObjectBase.set(this, 'loanAccountNumber', value);

  @override
  int? get notificationTime =>
      RealmObjectBase.get<int>(this, 'notificationTime') as int?;
  @override
  set notificationTime(int? value) =>
      RealmObjectBase.set(this, 'notificationTime', value);

  @override
  Stream<RealmObjectChanges<NotificationDetailDB>> get changes =>
      RealmObjectBase.getChanges<NotificationDetailDB>(this);

  @override
  NotificationDetailDB freeze() =>
      RealmObjectBase.freezeObject<NotificationDetailDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(NotificationDetailDB._);
    return const SchemaObject(
        ObjectType.realmObject, NotificationDetailDB, 'NotificationDetailDB', [
      SchemaProperty('notificationId', RealmPropertyType.int, primaryKey: true),
      SchemaProperty('loanAccountNumber', RealmPropertyType.string),
      SchemaProperty('notificationTime', RealmPropertyType.int, optional: true),
    ]);
  }
}

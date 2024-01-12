// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collections_notifications_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

class CollectionsNotificationsDB extends _CollectionsNotificationsDB
    with RealmEntity, RealmObjectBase, RealmObject {
  CollectionsNotificationsDB(
    String id, {
    String? notificationType,
    DateTime? notificationTime,
    bool? isNotificationRead,
    Iterable<String?> loanAccounts = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'notificationType', notificationType);
    RealmObjectBase.set(this, 'notificationTime', notificationTime);
    RealmObjectBase.set(this, 'isNotificationRead', isNotificationRead);
    RealmObjectBase.set<RealmList<String?>>(
        this, 'loanAccounts', RealmList<String?>(loanAccounts));
  }

  CollectionsNotificationsDB._();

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
  RealmList<String?> get loanAccounts =>
      RealmObjectBase.get<String?>(this, 'loanAccounts') as RealmList<String?>;
  @override
  set loanAccounts(covariant RealmList<String?> value) =>
      throw RealmUnsupportedSetError();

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
  Stream<RealmObjectChanges<CollectionsNotificationsDB>> get changes =>
      RealmObjectBase.getChanges<CollectionsNotificationsDB>(this);

  @override
  CollectionsNotificationsDB freeze() =>
      RealmObjectBase.freezeObject<CollectionsNotificationsDB>(this);

  static SchemaObject get schema => _schema ??= _initSchema();
  static SchemaObject? _schema;
  static SchemaObject _initSchema() {
    RealmObjectBase.registerFactory(CollectionsNotificationsDB._);
    return const SchemaObject(ObjectType.realmObject,
        CollectionsNotificationsDB, 'CollectionsNotificationsDB', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('notificationType', RealmPropertyType.string,
          optional: true),
      SchemaProperty('loanAccounts', RealmPropertyType.string,
          optional: true, collectionType: RealmCollectionType.list),
      SchemaProperty('notificationTime', RealmPropertyType.timestamp,
          optional: true),
      SchemaProperty('isNotificationRead', RealmPropertyType.bool,
          optional: true),
    ]);
  }
}

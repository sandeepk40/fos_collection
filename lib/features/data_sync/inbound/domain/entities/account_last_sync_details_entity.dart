import "package:equatable/equatable.dart";

class AccountLastSyncDetailsEntity with EquatableMixin {
  String lastSyncTime;

  AccountLastSyncDetailsEntity({required this.lastSyncTime});

  @override
  List<Object?> get props => [lastSyncTime];
}

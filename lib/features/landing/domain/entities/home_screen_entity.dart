class HomeScreenEntity {
  bool? isOffline;
  int? roleCount;

  HomeScreenEntity({this.isOffline, this.roleCount});

  HomeScreenEntity copyWith({bool? isOffline,int? roleCount}) {
    return HomeScreenEntity(isOffline: isOffline ?? this.isOffline, roleCount: roleCount ?? this.roleCount);
  }
}

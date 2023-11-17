class HomeScreenEntity {
  bool? isOffline;
  int? roleCount;
  String? title;

  HomeScreenEntity({this.isOffline, this.roleCount, this.title});

  HomeScreenEntity copyWith({bool? isOffline, int? roleCount,String? title}) {
    return HomeScreenEntity(
        isOffline: isOffline ?? this.isOffline,
        title: title ?? this.title,
        roleCount: roleCount ?? this.roleCount);
  }
}

import "package:equatable/equatable.dart";

class RemoteConfigEntity with EquatableMixin {
  final String? forceUpdateTitle;
  final String? fosAppVersion;
  final String? maintanceTitle;
  final bool? refreshCollectionData;
  final bool? offlineMode;
  final bool? forceUpdate;
  final bool? fosAppMaintanceMode;
  final bool? enableRootDetection;

  RemoteConfigEntity(
      {this.forceUpdateTitle,
      this.fosAppVersion,
      this.maintanceTitle,
      this.refreshCollectionData,
      this.offlineMode,
      this.forceUpdate,
      this.fosAppMaintanceMode,
      this.enableRootDetection});

  RemoteConfigEntity copyWith(
      {String? forceUpdateTitle,
      String? fosAppVersion,
      String? maintanceTitle,
      bool? refreshCollectionData,
      bool? offlineMode,
      bool? forceUpdate,
      bool? fosAppMaintanceMode,
      bool? enableRootDetection}) {
    return RemoteConfigEntity(
      forceUpdateTitle: forceUpdateTitle ?? this.forceUpdateTitle,
      fosAppVersion: fosAppVersion ?? this.fosAppVersion,
      maintanceTitle: maintanceTitle ?? this.maintanceTitle,
      refreshCollectionData:
          refreshCollectionData ?? this.refreshCollectionData,
      offlineMode: offlineMode ?? this.offlineMode,
      forceUpdate: forceUpdate ?? this.forceUpdate,
      fosAppMaintanceMode: fosAppMaintanceMode ?? this.fosAppMaintanceMode,
      enableRootDetection: enableRootDetection ?? this.enableRootDetection,
    );
  }

  @override
  List<Object?> get props => [
        forceUpdateTitle,
        fosAppVersion,
        maintanceTitle,
        refreshCollectionData,
        offlineMode,
        forceUpdate,
        fosAppMaintanceMode,
        enableRootDetection,
      ];
}

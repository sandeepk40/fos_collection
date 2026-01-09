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
  final bool? enableDaemonApp;
  final String? clientId;
  final String? clientSecret;
  final String? smsNumber;
  final int? demonAppVersion;
  final int? cashDueDayMaxLimit;
  final int? chequeDdDueDayMaxLimit;
  final bool? isAppInaccessible;
  final int? sourceOfFundAmountCash;
  final int? sourceOfFundAmountCheque;
  final int? sourceOfFundAmountDD;
  final int? sourceOfFundAmountDynamicQR;
  final String? pddUrl;
  final bool? shouldEnableLockUser;
  final bool? enableSsoOTPLoginFlow;
  final bool? isBroadCastEnable;
  final String? broadCastMessage;
  final int? broadCastVersion;
  final int? resignedDays;

  RemoteConfigEntity(
      {this.forceUpdateTitle,
      this.fosAppVersion,
      this.maintanceTitle,
      this.refreshCollectionData,
      this.offlineMode,
      this.forceUpdate,
      this.fosAppMaintanceMode,
      this.enableRootDetection,
      this.clientId,
      this.clientSecret,
      this.smsNumber,
      this.enableDaemonApp,
      this.demonAppVersion,
      this.cashDueDayMaxLimit,
      this.chequeDdDueDayMaxLimit,
      this.isAppInaccessible,
      this.sourceOfFundAmountCash,
      this.sourceOfFundAmountCheque,
      this.sourceOfFundAmountDD,
      this.sourceOfFundAmountDynamicQR,
      this.pddUrl,
      this.shouldEnableLockUser,
      this.isBroadCastEnable,
      this.enableSsoOTPLoginFlow,
      this.broadCastMessage,
      this.broadCastVersion,
      this.resignedDays});

  RemoteConfigEntity copyWith(
      {String? forceUpdateTitle,
      String? fosAppVersion,
      String? maintanceTitle,
      bool? refreshCollectionData,
      bool? offlineMode,
      bool? forceUpdate,
      bool? fosAppMaintanceMode,
      bool? enableRootDetection,
      bool? enableDaemonApp,
      String? clientId,
      String? clientSecret,
      String? smsNumber,
      int? demonAppVersion,
      int? cashDueDayMaxLimit,
      int? chequeDdDueDayMaxLimit,
      bool? isAppInaccessible,
      int? sourceOfFundAmountCash,
      int? sourceOfFundAmountCheque,
      int? sourceOfFundAmountDD,
      int? sourceOfFundAmountDynamicQR,
      String? pddUrl,
      bool? shouldEnableLockUser,
      bool? isBroadCastEnable,
      bool? enableSsoOTPLoginFlow,
      String? broadCastMessage,
      int? broadCastVersion,
      int? resignedDays}) {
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
      clientId: clientId ?? this.clientId,
      clientSecret: clientSecret ?? this.clientSecret,
      smsNumber: smsNumber ?? this.smsNumber,
      enableDaemonApp: enableDaemonApp ?? this.enableDaemonApp,
      demonAppVersion: demonAppVersion ?? this.demonAppVersion,
      cashDueDayMaxLimit: cashDueDayMaxLimit ?? this.cashDueDayMaxLimit,
      chequeDdDueDayMaxLimit:
          chequeDdDueDayMaxLimit ?? this.chequeDdDueDayMaxLimit,
      isAppInaccessible: isAppInaccessible ?? this.isAppInaccessible,
      sourceOfFundAmountCash:
          sourceOfFundAmountCash ?? this.sourceOfFundAmountCash,
      sourceOfFundAmountCheque:
          sourceOfFundAmountCheque ?? this.sourceOfFundAmountCheque,
      sourceOfFundAmountDD: sourceOfFundAmountDD ?? this.sourceOfFundAmountDD,
      sourceOfFundAmountDynamicQR:
          sourceOfFundAmountDynamicQR ?? this.sourceOfFundAmountDynamicQR,
      pddUrl: pddUrl ?? this.pddUrl,
      shouldEnableLockUser: shouldEnableLockUser ?? this.shouldEnableLockUser,
      broadCastMessage: broadCastMessage ?? this.broadCastMessage,
      isBroadCastEnable: isBroadCastEnable ?? this.isBroadCastEnable,
      broadCastVersion: broadCastVersion ?? this.broadCastVersion,
      resignedDays: resignedDays ?? this.resignedDays,
      enableSsoOTPLoginFlow:
          enableSsoOTPLoginFlow ?? this.enableSsoOTPLoginFlow,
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
        clientId,
        clientSecret,
        smsNumber,
        enableDaemonApp,
        demonAppVersion,
        cashDueDayMaxLimit,
        chequeDdDueDayMaxLimit,
        isAppInaccessible,
        sourceOfFundAmountCash,
        sourceOfFundAmountCheque,
        sourceOfFundAmountDD,
        sourceOfFundAmountDynamicQR,
        pddUrl,
        shouldEnableLockUser,
        broadCastMessage,
        isBroadCastEnable,
        broadCastVersion,
        resignedDays,
        enableSsoOTPLoginFlow
      ];
}

import "dart:convert";
import "dart:developer" as developer;
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/list_extensions.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/master_config.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../domain/repository/config_master_data_repository.dart";
import "../datasource/config_api.dart";
import "../models/config_response_model.dart";
import "package:database/collection/data_sync/config_master_data_db_source_impl.dart";
import "../../../../../core/extensions/string_extensions.dart";

class ConfigMasterDataRepositoryImpl implements ConfigMasterDataRepository {
  final ConfigApi _configApi;
  final ConfigMasterDataDBSource _masterDataDBSource;
  final NetworkConnectivityInfo _connectivityInfo;

  ConfigMasterDataRepositoryImpl({
    NetworkConnectivityInfo? connectivityInfo,
    ConfigApi? configApi,
    ConfigMasterDataDBSource? configMasterDataDBSource,
  })  : _connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo(),
        _configApi = configApi ?? ConfigApi(CollectionNetworkClient().dio),
        _masterDataDBSource = configMasterDataDBSource ??
            ConfigMasterDataDBSourceImpl(buildNumber: databaseSchemaVersion);

  @override
  Future<bool> fetchMasterConfigData() async {
    var responseData = _masterDataDBSource.fetchConfigData();
    try {
      String? jsonString = responseData?.rawJson;
      if (jsonString != null && jsonString.isNotEmpty) {
        Map<String, dynamic> valueMap = json.decode(jsonString);
        ConfigResponseModel model = ConfigResponseModel.fromJson(valueMap);

        updateServerModelToMasterConfig(model);
      }
    } catch (_) {
      developer.log("Master config parsing error");
    }

    try {
      if (MasterConfig.isConfigUpdated &&
          responseData?.syncDate?.toLocal() == DateTimeHelper.dayOfToday()) {
        return true;
      }
      if (!await _connectivityInfo.isInternetAvailable()) {
        return false;
      }
      ConfigResponseModel response = await _configApi.fetchConfigData();
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          bool isUpdated = updateServerModelToMasterConfig(response);
          if (isUpdated) {
            String rawJson = json.encode(response.toJson());
            await _masterDataDBSource.updateConfigData(
                jsonString: rawJson,
                syncDate: DateTimeHelper.dayOfDate(DateTime.now()));
            return true;
          }
          break;
        case APIStatus.failure:
          break;
      }
    } catch (_) {
      developer.log("Master config api error");
    }
    return false;
  }

  bool updateServerModelToMasterConfig(ConfigResponseModel model) {
    var data = (model.data ?? []);
    if (data.isNotEmpty) {
      MasterConfig.isConfigUpdated = true;
    } else {
      return false;
    }
    MasterConfig.dataConfig.dashboardDataEntities = [];
    for (var item in data) {
      switch (item.configName) {
        case "AutoFin transactions codes":
          Map<String, int> autoFinDataMap =
              convertCodeToMap(item.configValues ?? []);
          MasterConfig.dataConfig.autoFinTransactionsCodes = autoFinDataMap;
          break;

        case "FinOne transactions codes":
          Map<String, int> finOneCodeMap =
              convertCodeToMap(item.configValues ?? []);
          MasterConfig.dataConfig.finOneTransactionsCodes = finOneCodeMap;
          break;

        case "kDailyCashCollectionLimit":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.kDailyCashCollectionLimit = value;
          }
          break;

        case "kFEsOfflineAmountCollectionLimit":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.kFEsOfflineAmountCollectionLimit = value;
          }
          break;

        case "kFEsOfflineNoOfRecipeCollectionLimit":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.kFEsOfflineNoOfRecipeCollectionLimit =
                value;
          }
          break;

        case "viewSOASuccessFileName":
          var value = getFirstValue<String>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.viewSOASuccessFileName = value;
          }
          break;

        case "viewSOAContractNotExist":
          var value = getFirstValue<String>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.viewSOAContractNotExist = value;
          }
          break;

        // case "viewSOAUnderMaintenance":
        //   var value = getFirstValue<String>(item.configValues);
        //   if (value != null) {
        //     MasterConfig.dataConfig.viewSOAUnderMaintenance = value;
        //   }
        //   break;

        case "offlineUsageLockDays":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.offlineUsageLockDays = value;
          }
          break;
        case "PersonContacted":
          MasterConfig.dispositionDropdown.personContactedList =
              getValueList(item.configValues);
          break;

        case "ProofOfVisit":
          MasterConfig.dispositionDropdown.proofOfVisitList =
              getValueList(item.configValues);
          break;

        case "VehicleWith":
          MasterConfig.dispositionDropdown.vehicleWithList =
              getValueList(item.configValues);
          break;

        case "CollateralWith":
          MasterConfig.dispositionDropdown.collateralWithList =
              getValueList(item.configValues);
          break;

        case "denomination":
          MasterConfig.paymentDropdown.denominationsList =
              getValueListString(item.configValues);
          break;

        case "Helpdesk issue Types":
          MasterConfig.helpdeskIssueTypesDropDropdownList =
              getNestDropdownValueList(item.configValues);
          break;

        case "Helpdesk issue Types - Business":
          MasterConfig.businessHelpdeskIssueTypesDropDropdownList =
              getNestDropdownValueList(item.configValues);
          break;

        case "supportedFormat":
          break;

        case "kAddCommentsMaxLength":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.kAddCommentsMaxLength = value;
          }
          break;

        case "AddressMaxLength":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.kAddressMaxLength = value;
          }
          break;

        case "PhoneNumberMaxLength":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.kPhoneNumberMaxLength = value;
          }
          break;

        case "nextPTPFollowDaysValue":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.kNextPTPFollowDaysValue = value;
          }
          break;

        case "kMaxFileLengthForAttactment":
          break;

        case "Autofin transactions types":
          MasterConfig.paymentDropdown.autoFinTransactionList =
              getNestDropdownValueList(item.configValues);
          break;

        case "finOne transactions types":
          MasterConfig.paymentDropdown.finOneTransactionList =
              getNestDropdownValueList(item.configValues);
          break;

        case "Autofin transactions types - BD":
          for (var item in item.configValues ?? []) {
            if ((item.value).toLowerCase() == kCashLowerCase &&
                item.isChildPresent) {
              MasterConfig.paymentDropdown.autoFinCashBadDebtTransactioList =
                  getNestDropdownValueList(item.children);
            } else if ((item.value).toLowerCase() == kChequeLowerCase &&
                item.isChildPresent) {
              MasterConfig.paymentDropdown.autoFinChequeBadDebtTransactioList =
                  getNestDropdownValueList(item.children);
            } else if ((item.value).toLowerCase() == kDDLowerCase &&
                item.isChildPresent) {
              MasterConfig.paymentDropdown.autoFinDDBadDebtTransactioList =
                  getNestDropdownValueList(item.children);
            } else if ((item.value).toLowerCase() == kDymamicQRLowerCase &&
                item.isChildPresent) {
              MasterConfig
                      .paymentDropdown.autoFinDynamicQRBadDebtTransactioList =
                  getNestDropdownValueList(item.children);
            }
          }
          break;

        case "Autofin transactions types - v2":
          for (var item in item.configValues ?? []) {
            if (item.value == kAutofinCashLowerCase && item.isChildPresent) {
              MasterConfig.paymentDropdown.autoFinCashTransactionList =
                  getNestDropdownValueList(item.children);
            } else if (item.value == kAutofinChequeLowerCase &&
                item.isChildPresent) {
              MasterConfig.paymentDropdown.autoFinChequeTransactionList =
                  getNestDropdownValueList(item.children);
            } else if (item.value == kAutofinDDLowerCase &&
                item.isChildPresent) {
              MasterConfig.paymentDropdown.autoFinDDTransactionList =
                  getNestDropdownValueList(item.children);
            } else if (item.value == kAutofinDynamicQRLowerCase &&
                item.isChildPresent) {
              MasterConfig.paymentDropdown.autoFinDynamicQRTransactionList =
                  getNestDropdownValueList(item.children);
            }
          }
          break;

        case "finOne transactions types - v2":
          for (var item in item.configValues ?? []) {
            if (item.value == kfinOneCashLowerCase && item.isChildPresent) {
              for (var subItems in item.children) {
                if (subItems.value == kfinOneNonDueCash &&
                    subItems.isChildPresent) {
                  MasterConfig.paymentDropdown.finOneNonDueCashTransactionList =
                      getNestDropdownValueList(subItems.children);
                }
                if (subItems.value == kfinOneDueCash &&
                    subItems.isChildPresent) {
                  MasterConfig.paymentDropdown.finOneCashTransactionList =
                      getNestDropdownValueList(subItems.children);
                }
              }
            } else if (item.value == kfinOneChequeLowerCase &&
                item.isChildPresent) {
              for (var subItems in item.children) {
                if (subItems.value == kfinOneNonDueCheque &&
                    subItems.isChildPresent) {
                  MasterConfig
                          .paymentDropdown.finOneNonDueChequeTransactionList =
                      getNestDropdownValueList(subItems.children);
                }
                if (subItems.value == kfinOneDueCheque &&
                    subItems.isChildPresent) {
                  MasterConfig.paymentDropdown.finOneChequeTransactionList =
                      getNestDropdownValueList(subItems.children);
                }
              }
            } else if (item.value == kfinOneDDLowerCase &&
                item.isChildPresent) {
              for (var subItems in item.children) {
                if (subItems.value == kfinOneNonDueDD &&
                    subItems.isChildPresent) {
                  MasterConfig.paymentDropdown.finOneNonDueDDTransactionList =
                      getNestDropdownValueList(subItems.children);
                }
                if (subItems.value == kfinOneDueDD && subItems.isChildPresent) {
                  MasterConfig.paymentDropdown.finOneDDTransactionList =
                      getNestDropdownValueList(subItems.children);
                }
              }
            } else if (item.value == kfinOneDynamicQRLowerCase &&
                item.isChildPresent) {
              for (var subItems in item.children) {
                if (subItems.value == kfinOneNonDueDynamicQR &&
                    subItems.isChildPresent) {
                  MasterConfig.paymentDropdown
                          .finOneNonDueDynamicQRTransactionList =
                      getNestDropdownValueList(subItems.children);
                }
                if (subItems.value == kfinOneDueDynamicQR &&
                    subItems.isChildPresent) {
                  MasterConfig.paymentDropdown.finOneDynamicQRTransactionList =
                      getNestDropdownValueList(subItems.children);
                }
              }
            }
          }
          break;

        case "Autofin transactions types - DL":
          for (var item in item.configValues ?? []) {
            if ((item.value).toLowerCase() == kCashDisposalLossLowerCase &&
                item.isChildPresent) {
              MasterConfig
                      .paymentDropdown.autoFinCashDisposalLossTransactionList =
                  getNestDropdownValueList(item.children);
            } else if ((item.value).toLowerCase() ==
                    kChequeDisposalLossLowerCase &&
                item.isChildPresent) {
              MasterConfig.paymentDropdown
                      .autoFinChequeDisposalLossTransactionList =
                  getNestDropdownValueList(item.children);
            } else if ((item.value).toLowerCase() == kDDDisposalLossLowerCase &&
                item.isChildPresent) {
              MasterConfig
                      .paymentDropdown.autoFinDDDisposalLossTransactionList =
                  getNestDropdownValueList(item.children);
            } else if ((item.value).toLowerCase() ==
                    kDynamicQRDisposalLossLowerCase &&
                item.isChildPresent) {
              MasterConfig.paymentDropdown
                      .autoFinDynamicQRDisposalLossTransactionList =
                  getNestDropdownValueList(item.children);
            }
          }
          break;

        case "kTravelDebtExceedLimit":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.kTravelDebtExceedLimit = value;
          }
          break;

        case "Performance-field-BFE":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.bfe,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BFE-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bfe,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BFE-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bfe,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BLM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.blm,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BLM-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.blm,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BLM-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.blm,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;

        case "Performance-field-CNP":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.cnp,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CNP-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.cnp,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CNP-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.cnp,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CBD":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.cbd,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CBD-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.cbd,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CBD-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.cbd,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;

        case "Performance-field-BRE":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.bre,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BRE-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bre,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BRE-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bre,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BCV":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.bcv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BCV-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bcv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BCV-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bcv,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BAU":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.bau,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BAU-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bau,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BAU-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bau,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CHB":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.chb,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CHB-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.chb,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CHB-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.chb,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CSB":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.csb,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CSB-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.csb,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-CSB-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.csb,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BSO":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.bso,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BSO-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bso,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-BSO-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.bso,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-RPV":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.rpv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-RCV":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.rcv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-RTL":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.rtl,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-RPV-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              userMode: UserAccessType.abmOrACM,
              usertype: UserType.rpv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-RPV-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.rpv,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-RCV-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.rcv,
              userMode: UserAccessType.abmOrACM,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-RCV-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.rcv,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-RTL-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.rtl,
              userMode: UserAccessType.abmOrACM,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-RTL-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.rtl,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-LDL":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.ldl,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-LDL-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.ldl,
              userMode: UserAccessType.abmOrACM,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-LDL-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.ldl,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;

        case "Performance-field-LGL":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.lgl,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-LGL-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.performance,
              usertype: UserType.lgl,
              userMode: UserAccessType.abmOrACM,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Performance-field-LGL-ABM-Dashboard":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.performance,
              usertype: UserType.lgl,
              screenType: ScreenType.dashboard,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BSO":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.bso,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BSO-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.bso,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BAU":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.bau,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BAU-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.bso,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;

        case "MyTasks-field-CHB":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.chb,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-CHB-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.chb,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BRE":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.bre,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BRE-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.bre,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BCV":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.bcv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BCV-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.bcv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BFE":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.bfe,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BFE-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.bfe,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;

        case "MyTasks-field-CNP":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.cnp,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-CNP-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.cnp,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;

        case "MyTasks-field-CBD":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.cbd,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-CBD-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.cbd,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BLM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.blm,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-BLM-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.blm,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-CSB":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.csb,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-CSB-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.csb,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-RPV":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.rpv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-RCV":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.rcv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-RTL":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.rtl,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-RPV-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              userMode: UserAccessType.abmOrACM,
              usertype: UserType.rpv,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-RCV-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.rcv,
              userMode: UserAccessType.abmOrACM,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-RTL-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.rtl,
              userMode: UserAccessType.abmOrACM,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-LDL":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.ldl,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-LDL-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.ldl,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-LGL":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              item: DashboardItem.myTask,
              usertype: UserType.lgl,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "MyTasks-field-LGL-ABM":
          MasterConfig.dataConfig.dashboardDataEntities.add(DashboardDataEntity(
              userMode: UserAccessType.abmOrACM,
              item: DashboardItem.myTask,
              usertype: UserType.lgl,
              values: getValues<DashboardDataValueEntity>(item.configValues)));
          break;
        case "Penny Drop Name Percentage":
          MasterConfig.dataConfig.pennyDropNameMatchingEntities =
              getPennyDropNameMatchingValues(item.configValues);
          break;
        case "Nach-Rectifiable-reject-reasons":
          MasterConfig.dataConfig.nachRectifiableRejectReasonList =
              getValueListString(item.configValues);
          break;
        case "Nach-Non-rectifiable-reject-reasons":
          MasterConfig.dataConfig.nachNonRectifiableRejectReasonList =
              getValueListString(item.configValues);
          break;
        case "UPI-Nach-installment-amount":
          var value = getFirstValue<double>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.nachUpiInstallmentAmountLimit = value;
          }
          break;
        case "Source-of-Fund":
          MasterConfig.dataConfig.souceOfFund =
              getNestDropdownValueWithCodeList(item.configValues);
          break;
        case "NonCustomerVisitType":
          MasterConfig.dataConfig.nonCustomerVisitType =
              getValueListString(item.configValues);
          break;
        default:
          break;
      }
    }

    return true;
  }

  List<T> getValues<T>(List<ConfigResponseDataValue>? configValues) {
    return (configValues?.map((e) {
              if (T == DashboardDataValueEntity) {
                List<String> values = (e.value?.splitWithTrim("~") ?? []);
                return DashboardDataValueEntity(
                    key: values.safe(0),
                    value: values.safe(1),
                    format: getEnumForFormat(values.safe(2)));
              } else {
                return null;
              }
            }).toList() ??
            [])
        .cast<T>();
  }

  List<PennyDropAndNameMatchingEntity> getPennyDropNameMatchingValues<T>(
      List<ConfigResponseDataValue>? configValues) {
    return (configValues?.map((e) {
          List<String> values = (e.value?.splitWithTrim("~") ?? []);
          return PennyDropAndNameMatchingEntity(
              lowerLimit: int.tryParse(values.safe(0) ?? "") ?? 0,
              higherLimit: int.tryParse(values.safe(1) ?? "") ?? 0,
              nameMatchRange: values.safe(2));
        }).toList() ??
        []);
  }

  DashboardItemFormat getEnumForFormat(String? value) {
    switch (value) {
      case "percent":
        return DashboardItemFormat.percentage;
      case "amount":
        return DashboardItemFormat.amount;
      case "yesOrNo":
        return DashboardItemFormat.yesOrNo;
      default:
        return DashboardItemFormat.none;
    }
  }

  T? getFirstValue<T>(List<ConfigResponseDataValue>? configValues) {
    if (configValues == null) {
      return null;
    }
    if (configValues.isNotEmpty) {
      var value = configValues.first.value;
      if (value == null) {
        return null;
      }
      if (T == int) {
        return int.tryParse(value.trim()) as T?;
      } else {
        return value as T?;
      }
    }
    return null;
  }

  List<String> getValueListString(List<ConfigResponseDataValue>? configValues) {
    return (configValues?.map((e) => e.value?.trim()).toList() ?? [])
        .cast<String>();
  }

  List<ConfigurationsDataCommonEntity> getValueList(
      List<ConfigResponseDataValue>? configValues) {
    return (configValues
            ?.map((e) => ConfigurationsDataCommonEntity(e.value?.trim() ?? ""))
            .toList() ??
        []);
  }

  List<NestedConfigDropdown> getNestDropdownValueList(
      List<ConfigResponseDataValue>? configValues) {
    return configValues?.map((e1) {
          List<String> values = e1.value?.splitWithTrim("~") ?? [];
          return NestedConfigDropdown(
              value: values.safe(1)?.trim() ?? (e1.value?.trim() ?? ""),
              children: (e1.children
                  ?.map((e2) =>
                      NestedConfigDropdown(value: e2.value?.trim() ?? ""))
                  .toList()));
        }).toList() ??
        [];
  }

  List<NestedConfigDropdown> getNestDropdownValueWithCodeList(
      List<ConfigResponseDataValue>? configValues) {
    return configValues?.map((e1) {
          List<String> values =
              e1.value?.split("~").map((e) => e.trim()).toList() ?? [];

          String beforeTilde = values.safe(0) ?? "";
          String afterTilde = values.safe(1) ?? "";

          return NestedConfigDropdown(
            value: beforeTilde,
            children: (e1.children
                ?.map(
                    (e2) => NestedConfigDropdown(value: e2.value?.trim() ?? ""))
                .toList()),
            code: afterTilde,
          );
        }).toList() ??
        [];
  }

  Map<String, int> convertCodeToMap(
      List<ConfigResponseDataValue> configDataList) {
    Map<String, int> resultMap = {};
    for (var configData in configDataList) {
      String? value = configData.value;
      if (value != null) {
        if (configData.isChildPresent ?? false) {
          var childrenList = configData.children ?? [];
          for (var child in childrenList) {
            String? value2 = child.value;
            if (value2 != null) {
              List<String> parts = value2.split("~");
              if (parts.length == 2) {
                String name = parts[0].trim();
                int code = int.tryParse(parts[1].trim()) ?? 0;
                resultMap[name] = code;
              }
            }
          }
        } else {
          List<String> parts = value.split("~");
          if (parts.length == 2) {
            String name = parts[0].trim();
            int code = int.tryParse(parts[1].trim()) ?? 0;
            resultMap[name] = code;
          }
        }
      }
    }
    return resultMap;
  }
}

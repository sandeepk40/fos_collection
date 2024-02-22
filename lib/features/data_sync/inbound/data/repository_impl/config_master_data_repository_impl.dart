import "dart:convert";
import "dart:developer" as developer;
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/master_config.dart";
import "../../domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../domain/repository/config_master_data_repository.dart";
import "../datasource/config_api.dart";
import "../models/config_response_model.dart";
import "package:database/collection/data_sync/config_master_data_db_source_impl.dart";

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
      if (!await _connectivityInfo.isConnected()) {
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

        case "viewSOAUnderMaintenance":
          var value = getFirstValue<String>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.viewSOAUnderMaintenance = value;
          }
          break;

        case "cashDueDayMaxLimit":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.cashDueDayMaxLimit = value;
          }
          break;

        case "chequeDdDueDayMaxLimit":
          var value = getFirstValue<int>(item.configValues);
          if (value != null) {
            MasterConfig.dataConfig.chequeDdDueDayMaxLimit = value;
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

        case "denomination":
          MasterConfig.paymentDropdown.denominationsList =
              getValueListString(item.configValues);
          break;

        case "Helpdesk issue Types":
          MasterConfig.helpdeskIssueTypesDropDropdownList =
              getNestDropdownValueList(item.configValues);
          break;
        case "Autofin transaction types":
          MasterConfig.paymentDropdown.autoFinTransactionList =
              getNestDropdownValueList(item.configValues);
          break;
        case "FinOne transaction types":
          MasterConfig.paymentDropdown.finOneTransactionList =
              getNestDropdownValueList(item.configValues);
          break;
      }
    }

    return true;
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
    return (configValues?.map((e) => e.value?.trim()).toList() ?? []).cast<String>();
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
          return NestedConfigDropdown(
              value: e1.value?.trim() ?? "",
              children: (e1.children
                  ?.map((e2) => NestedConfigDropdown(value: e2.value?.trim() ?? ""))
                  .toList()));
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

import "dart:convert";
import "dart:developer" as developer;
import "package:database/collection/data_sync/claims_config_master_data_db_source_impl.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/list_extensions.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/master_config.dart";
import "../../domain/repository/claims_config_master_data_repository.dart";
import "../datasource/claims_config_data_api.dart";
import "../models/claims_config_data_resp.dart";

class ClaimsConfigMasterDataRepositoryImpl
    implements ClaimsConfigMasterDataRepository {
  final ClaimsConfigDataApi _claimsConfigDataApi;
  final ClaimsConfigMasterDataDBSource _claimsConfigMasterDataDBSource;
  final NetworkConnectivityInfo _connectivityInfo;

  ClaimsConfigMasterDataRepositoryImpl({
    NetworkConnectivityInfo? connectivityInfo,
    ClaimsConfigDataApi? claimsConfigDataApi,
    ClaimsConfigMasterDataDBSource? claimsConfigMasterDataDBSource,
  })  : _connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo(),
        _claimsConfigDataApi = claimsConfigDataApi ??
            ClaimsConfigDataApi(CollectionNetworkClient().dio),
        _claimsConfigMasterDataDBSource = claimsConfigMasterDataDBSource ??
            ClaimsConfigMasterDataDBSourceImpl(
                buildNumber: databaseSchemaVersion);

  @override
  Future<bool> fetchClaimsConfigMasterData() async {
    var responseData = _claimsConfigMasterDataDBSource.fetchClaimsConfigData();
    try {
      MasterConfig.masterClaimsDropdown.purpose = [];
      MasterConfig.masterClaimsDropdown.modeOfTravel = [];
      MasterConfig.masterClaimsDropdown.visitPurpose = [];
      String? jsonString = responseData?.rawJson;
      if (jsonString != null && jsonString.isNotEmpty) {
        Map<String, dynamic> valueMap = json.decode(jsonString);
        ClaimsConfigDataResp model = ClaimsConfigDataResp.fromJson(valueMap);

        updateServerModelToMasterConfig(model);
      }
    } catch (e) {
      developer.log(e.toString());
    }

    try {
      if (MasterConfig.isClaimsConfigUpdated) {
        return true;
      }
      if (!await _connectivityInfo.isConnected()) {
        return false;
      }

      ClaimsConfigDataResp response =
          await _claimsConfigDataApi.fetchClaimsConfigData();
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          bool isUpdated = updateServerModelToMasterConfig(response);
          if (isUpdated) {
            String rawJson = json.encode(response.toJson());
            await _claimsConfigMasterDataDBSource.updateClaimsConfigData(
                jsonString: rawJson,
                syncDate: DateTimeHelper.dayOfDate(DateTime.now()));
            return true;
          }
          break;
        case APIStatus.failure:
          break;
      }
    } catch (_) {
      developer.log("Master claims config api error");
    }
    return false;
  }

  bool updateServerModelToMasterConfig(ClaimsConfigDataResp model) {
    var data = (model.data?.first.configValues ?? []);
    if (data.isNotEmpty) {
      MasterConfig.isClaimsConfigUpdated = true;
    } else {
      return false;
    }
    for (var item in data) {
      var dropdownLabel = item.value?.split("~").first ?? "";
      switch (dropdownLabel) {
        case "purpose":
          NestedConfigDropdown subPurposeDropdown = getNestDropdownValue(item);
          MasterConfig.masterClaimsDropdown.purpose.add(subPurposeDropdown);
          break;

        case "modeOfTravel":
          String claimsDropdownValue = getClaimsDropdownValue(item);
          MasterConfig.masterClaimsDropdown.modeOfTravel
              .add(claimsDropdownValue);
          break;

        case "visitPurpose":
          String claimsDropdownValue = getClaimsDropdownValue(item);
          MasterConfig.masterClaimsDropdown.visitPurpose
              .add(claimsDropdownValue);
          break;
        default:
          break;
      }
    }
    return true;
  }

  NestedConfigDropdown getNestDropdownValue(var item) {
    List<String> values = item.value?.split("~") ?? [];
    return NestedConfigDropdown(
      value: values.safe(1)?.trim() ?? (item.value?.trim() ?? ""),
      code: values.safe(2)?.trim(),
      children: item.children?.map<NestedConfigDropdown>(
        (e2) {
          List<String> nestedValues = e2.value?.split("~") ?? [];

          return NestedConfigDropdown(
            value: nestedValues.safe(1)?.trim() ?? (e2.value?.trim() ?? ""),
            code: nestedValues.safe(2)?.trim(),
          );
        },
      ).toList(),
    );
  }

  String getClaimsDropdownValue(var item) {
    List<String> values = item.value?.split("~") ?? [];
    return values.safe(1)?.trim() ?? (item.value?.trim() ?? "");
  }
}

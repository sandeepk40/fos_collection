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
      // String? jsonString = responseData?.rawJson;
      String? jsonString =
          '{"status":"success","data":[{"configName":"claim-config","configValues":[{"children":[{"value":"subPurpose~DMT EMPLOYEE~108","isChildPresent":false},{"value":"subPurpose~DMT SPARSH~107","isChildPresent":false},{"value":"subPurpose~DMT SHIKAR SAMMELLAN~106","isChildPresent":false},{"value":"subPurpose~DMT MANDI DIVAS~105","isChildPresent":false},{"value":"subPurpose~DMT GO DIRECT~104","isChildPresent":false},{"value":"subPurpose~DMT Loan Mela~112","isChildPresent":false},{"value":"subPurpose~DMT GRAMSABHA~103","isChildPresent":false},{"value":"subPurpose~DMT Advertisement~111","isChildPresent":false},{"value":"subPurpose~DMT Customer meets~110","isChildPresent":false},{"value":"subPurpose~DMT OTHERS~109","isChildPresent":false}],"value":"purpose~Enquiry about mutual fund SIP~20","isChildPresent":true},{"children":[{"value":"subPurpose~DMT SHIKAR SAMMELLAN~116","isChildPresent":false},{"value":"subPurpose~DMT MANDI DIVAS~115","isChildPresent":false},{"value":"subPurpose~DMT GO DIRECT~114","isChildPresent":false},{"value":"subPurpose~DMT Loan Mela~122","isChildPresent":false},{"value":"subPurpose~DMT GRAMSABHA~113","isChildPresent":false},{"value":"subPurpose~DMT Advertisement~121","isChildPresent":false},{"value":"subPurpose~DMT Customer meets~120","isChildPresent":false},{"value":"subPurpose~DMT OTHERS~119","isChildPresent":false},{"value":"subPurpose~DMT EMPLOYEE~118","isChildPresent":false},{"value":"subPurpose~DMT SPARSH~117","isChildPresent":false}],"value":"purpose~Enquiry about Insurance Renewal~21","isChildPresent":true},{"value":"modeOfTravel~2Wheeler","isChildPresent":false},{"value":"modeOfTravel~4Wheeler","isChildPresent":false},{"value":"visitPurpose~Customer","isChildPresent":false},{"value":"visitPurpose~Others","isChildPresent":false},{"children":[{"value":"subPurpose~subPurpose1","isChildPresent":false}],"value":"purpose~purpose1","isChildPresent":true},{"children":[{"value":"subPurpose~subPurpose2","isChildPresent":false}],"value":"purpose~purpose2","isChildPresent":true},{"children":[{"value":"subPurpose~\\\\N~\\\\N","isChildPresent":false}],"value":"purpose~Ins – Demise / Death~22","isChildPresent":true},{"value":"modeOfTravel~2Wheeler","isChildPresent":false},{"value":"modeOfTravel~4Wheeler","isChildPresent":false},{"value":"visitPurpose~Customer","isChildPresent":false},{"value":"visitPurpose~Others","isChildPresent":false},{"children":[{"value":"subPurpose~RC~137","isChildPresent":false},{"value":"subPurpose~Insurance~136","isChildPresent":false},{"value":"subPurpose~Invoice~135","isChildPresent":false},{"value":"subPurpose~RC ins~141","isChildPresent":false},{"value":"subPurpose~RC, inv~140","isChildPresent":false},{"value":"subPurpose~ins,inv~139","isChildPresent":false},{"value":"subPurpose~All~138","isChildPresent":false}],"value":"purpose~PDD Collection~1","isChildPresent":true},{"children":[{"value":"subPurpose~2  sub-purpose of pdd colln~4","isChildPresent":false},{"value":"subPurpose~1  sub-purpose of pdc colln~3","isChildPresent":false}],"value":"purpose~PDC Collection~2","isChildPresent":true},{"children":[{"value":"subPurpose~Legal doc colln~134","isChildPresent":false}],"value":"purpose~Legal Document Collection~3","isChildPresent":true},{"children":[{"value":"subPurpose~FI - Co-Applicant~131","isChildPresent":false},{"value":"subPurpose~FI - Applicant~130","isChildPresent":false},{"value":"subPurpose~FI - Reference Check~133","isChildPresent":false},{"value":"subPurpose~FI - Guarator~132","isChildPresent":false}],"value":"purpose~Field Investigation~4","isChildPresent":true},{"children":[{"value":"subPurpose~2  sub-purpose of ENQ~10","isChildPresent":false},{"value":"subPurpose~1  sub-purpose of ENQ~9","isChildPresent":false}],"value":"purpose~Enquiry~5","isChildPresent":true},{"children":[{"value":"subPurpose~Plesant~18","isChildPresent":false},{"value":"subPurpose~Snow fall~17","isChildPresent":false},{"value":"subPurpose~Rains Fear of~16","isChildPresent":false},{"value":"subPurpose~Excess Rains Fear of  Floods~15","isChildPresent":false},{"value":"subPurpose~Low Rains fear of drought~14","isChildPresent":false},{"value":"subPurpose~Rains delayed crop postponed~13","isChildPresent":false},{"value":"subPurpose~Rain in time good for sowing~12","isChildPresent":false},{"value":"subPurpose~Humid~20","isChildPresent":false},{"value":"subPurpose~No Rains Drought ~11","isChildPresent":false},{"value":"subPurpose~Stormy~19","isChildPresent":false}],"value":"purpose~MONSOON UPDATE~6","isChildPresent":true},{"children":[{"value":"subPurpose~Return to Home~22","isChildPresent":false},{"value":"subPurpose~Return to office~21","isChildPresent":false}],"value":"purpose~Return to base~7","isChildPresent":true},{"children":[{"value":"subPurpose~VIST TO BANK~26","isChildPresent":false}],"value":"purpose~VISIT TO BANK~8","isChildPresent":true},{"children":[{"value":"subPurpose~VISIT TO STOCKYARD~24","isChildPresent":false}],"value":"purpose~VISIT TO STOCKYARD~9","isChildPresent":true},{"children":[{"value":"subPurpose~DEALER MEET~25","isChildPresent":false}],"value":"purpose~DEALER MEET~10","isChildPresent":true},{"children":[{"value":"subPurpose~Vehicles with 3rd party~45","isChildPresent":false},{"value":"subPurpose~Vehicles Seized by police~44","isChildPresent":false},{"value":"subPurpose~Vehicles accident~43","isChildPresent":false},{"value":"subPurpose~Vehicle to Repo~42","isChildPresent":false},{"value":"subPurpose~Vehicle Theft~41","isChildPresent":false},{"value":"subPurpose~Cus Veh Absconding~40","isChildPresent":false},{"value":"subPurpose~Vehicle not delivered~39","isChildPresent":false},{"value":"subPurpose~To Proceed Legally~38","isChildPresent":false}],"value":"purpose~Followup~13","isChildPresent":true},{"children":[{"value":"subPurpose~DMT Customer meets~60","isChildPresent":false},{"value":"subPurpose~DMT OTHERS~59","isChildPresent":false},{"value":"subPurpose~DMT EMPLOYEE~58","isChildPresent":false},{"value":"subPurpose~DMT SPARSH~57","isChildPresent":false},{"value":"subPurpose~DMT SHIKAR SAMMELLAN~56","isChildPresent":false},{"value":"subPurpose~DMT MANDI DIVAS~55","isChildPresent":false},{"value":"subPurpose~DMT GO DIRECT~54","isChildPresent":false},{"value":"subPurpose~DMT Loan Mela~62","isChildPresent":false},{"value":"subPurpose~DMT GRAMSABHA~53","isChildPresent":false},{"value":"subPurpose~DMT Advertisement~61","isChildPresent":false}],"value":"purpose~Enquiry for New Asset~15","isChildPresent":true},{"children":[{"value":"subPurpose~DMT EMPLOYEE~68","isChildPresent":false},{"value":"subPurpose~DMT SPARSH~67","isChildPresent":false},{"value":"subPurpose~DMT SHIKAR SAMMELLAN~66","isChildPresent":false},{"value":"subPurpose~DMT MANDI DIVAS~65","isChildPresent":false},{"value":"subPurpose~DMT DMT GO DIRECT~64","isChildPresent":false},{"value":"subPurpose~DMT Loan Mela~72","isChildPresent":false},{"value":"subPurpose~DMT GRAMSABHA~63","isChildPresent":false},{"value":"subPurpose~DMT Advertisement~71","isChildPresent":false},{"value":"subPurpose~DMT Customer meets~70","isChildPresent":false},{"value":"subPurpose~DMT OTHERS~69","isChildPresent":false}],"value":"purpose~Enquiry for Used Asset~16","isChildPresent":true},{"children":[{"value":"subPurpose~DMT SHIKAR SAMMELLAN~76","isChildPresent":false},{"value":"subPurpose~DMT MANDI DIVAS~75","isChildPresent":false},{"value":"subPurpose~DMT GO DIRECT~74","isChildPresent":false},{"value":"subPurpose~DMT Loan Mela~82","isChildPresent":false},{"value":"subPurpose~DMT GRAMSABHA~73","isChildPresent":false},{"value":"subPurpose~DMT Advertisement~81","isChildPresent":false},{"value":"subPurpose~DMT Customer meets~80","isChildPresent":false},{"value":"subPurpose~DMT OTHERSE~79","isChildPresent":false},{"value":"subPurpose~DMT EMPLOYEE~78","isChildPresent":false},{"value":"subPurpose~DMT SPARSH~77","isChildPresent":false}],"value":"purpose~Enquiry for Top-up Loan~17","isChildPresent":true},{"children":[{"value":"subPurpose~DMT GO DIRECT~84","isChildPresent":false},{"value":"subPurpose~DMT Loan Mela~92","isChildPresent":false},{"value":"subPurpose~DMT GRAMSABHA~83","isChildPresent":false},{"value":"subPurpose~DMT Advertisement~91","isChildPresent":false},{"value":"subPurpose~DMT Customer meets~90","isChildPresent":false},{"value":"subPurpose~DMT OTHERS~89","isChildPresent":false},{"value":"subPurpose~DMT EMPLOYEE~88","isChildPresent":false},{"value":"subPurpose~DMT SPARSH~87","isChildPresent":false},{"value":"subPurpose~DMT SHIKAR SAMMELLAN~86","isChildPresent":false},{"value":"subPurpose~DMT MANDI DIVAS~85","isChildPresent":false}],"value":"purpose~Enquiry about Housing Finance~18","isChildPresent":true},{"children":[{"value":"subPurpose~DMT OTHERS~99","isChildPresent":false},{"value":"subPurpose~DMT EMPLOYEE~98","isChildPresent":false},{"value":"subPurpose~DMT SPARSH~97","isChildPresent":false},{"value":"subPurpose~DMT SHIKAR SAMMELLAN~96","isChildPresent":false},{"value":"subPurpose~DMT MANDI DIVAS~95","isChildPresent":false},{"value":"subPurpose~DMT GO DIRECT~94","isChildPresent":false},{"value":"subPurpose~DMT Loan Mela~102","isChildPresent":false},{"value":"subPurpose~DMT GRAMSABHA~93","isChildPresent":false},{"value":"subPurpose~DMT Advertisement~101","isChildPresent":false},{"value":"subPurpose~DMT Customer meets~100","isChildPresent":false}],"value":"purpose~Enquiry about FD~19","isChildPresent":true},{"children":[{"value":"subPurpose~LT Gen Ins Co Ltd~150","isChildPresent":false},{"value":"subPurpose~Cholamandalam Gen Ins Co Ltd~145","isChildPresent":false},{"value":"subPurpose~Max Bupa Health Ins Co Ltd~153","isChildPresent":false},{"value":"subPurpose~Shriram Gen Ins Co Ltd~161","isChildPresent":false},{"value":"subPurpose~Bharti AXA Gen Ins Co Ltd~144","isChildPresent":false},{"value":"subPurpose~Magma HDI Gen Ins Co Ltd~152","isChildPresent":false},{"value":"subPurpose~SBI Gen Ins Co Ltd~160","isChildPresent":false},{"value":"subPurpose~Bajaj Allianz Gen Ins Co Ltd~143","isChildPresent":false},{"value":"subPurpose~Liberty Videocon Gen Ins Co Ltd~151","isChildPresent":false},{"value":"subPurpose~Royal Sundaram Alliance Ins Co Ltd~159","isChildPresent":false},{"value":"subPurpose~Apollo DKV Ins Co Ltd~142","isChildPresent":false},{"value":"subPurpose~L&T Gen Ins Co Ltd~150","isChildPresent":false},{"value":"subPurpose~Religare Health Ins Co Ltd~158","isChildPresent":false},{"value":"subPurpose~Universal Sompo Gen Ins Co Ltd~166","isChildPresent":false},{"value":"subPurpose~IFFCO-Tokio Gen Ins Co Ltd~149","isChildPresent":false},{"value":"subPurpose~Reliance Gen Ins Co Ltd~157","isChildPresent":false},{"value":"subPurpose~United India Ins Co Ltd~165","isChildPresent":false},{"value":"subPurpose~ICICI Lombard Gen Ins Co Ltd~148","isChildPresent":false},{"value":"subPurpose~Raheja QBE Gen Ins Co Ltd~156","isChildPresent":false},{"value":"subPurpose~The Oriental Ins Co Ltd~164","isChildPresent":false},{"value":"subPurpose~HDFC ERGO Gen Ins Co Ltd~147","isChildPresent":false},{"value":"subPurpose~New India Assurance Co Ltd~155","isChildPresent":false},{"value":"subPurpose~TATA AIG Gen Ins Co Ltd~163","isChildPresent":false},{"value":"subPurpose~Future Geni India Ins Co Ltd~146","isChildPresent":false},{"value":"subPurpose~National Ins Co Ltd~154","isChildPresent":false},{"value":"subPurpose~Star Health Allied Ins Co Ltd~162","isChildPresent":false}],"value":"purpose~Ins – Vehicle Accident~24","isChildPresent":true},{"children":[{"value":"subPurpose~Bharti AXA Gen Ins Co Ltd~144","isChildPresent":false},{"value":"subPurpose~Magma HDI Gen Ins Co Ltd~152","isChildPresent":false},{"value":"subPurpose~SBI Gen Ins Co Ltd~160","isChildPresent":false},{"value":"subPurpose~Bajaj Allianz Gen Ins Co Ltd~143","isChildPresent":false},{"value":"subPurpose~Liberty Videocon Gen Ins Co Ltd~151","isChildPresent":false},{"value":"subPurpose~Royal Sundaram Alliance Ins Co Ltd~159","isChildPresent":false},{"value":"subPurpose~Apollo DKV Ins Co Ltd~142","isChildPresent":false},{"value":"subPurpose~L&T Gen Ins Co Ltd~150","isChildPresent":false},{"value":"subPurpose~Religare Health Ins Co Ltd~158","isChildPresent":false},{"value":"subPurpose~Universal Sompo Gen Ins Co Ltd~166","isChildPresent":false},{"value":"subPurpose~IFFCO-Tokio Gen Ins Co Ltd~149","isChildPresent":false},{"value":"subPurpose~Reliance Gen Ins Co Ltd~157","isChildPresent":false},{"value":"subPurpose~United India Ins Co Ltd~165","isChildPresent":false},{"value":"subPurpose~ICICI Lombard Gen Ins Co Ltd~148","isChildPresent":false},{"value":"subPurpose~Raheja QBE Gen Ins Co Ltd~156","isChildPresent":false},{"value":"subPurpose~The Oriental Ins Co Ltd~164","isChildPresent":false},{"value":"subPurpose~HDFC ERGO Gen Ins Co Ltd~147","isChildPresent":false},{"value":"subPurpose~New India Assurance Co Ltd~155","isChildPresent":false},{"value":"subPurpose~TATA AIG Gen Ins Co Ltd~163","isChildPresent":false},{"value":"subPurpose~Future Geni India Ins Co Ltd~146","isChildPresent":false},{"value":"subPurpose~National Ins Co Ltd~154","isChildPresent":false},{"value":"subPurpose~Star Health Allied Ins Co Ltd~162","isChildPresent":false},{"value":"subPurpose~LT Gen Ins Co Ltd~150","isChildPresent":false},{"value":"subPurpose~Cholamandalam Gen Ins Co Ltd~145","isChildPresent":false},{"value":"subPurpose~Max Bupa Health Ins Co Ltd~153","isChildPresent":false},{"value":"subPurpose~Shriram Gen Ins Co Ltd~161","isChildPresent":false}],"value":"purpose~Ins – Vehicle Theft~25","isChildPresent":true}]}]}';
      if (jsonString != null && jsonString.isNotEmpty) {
        Map<String, dynamic> valueMap = json.decode(jsonString);
        ClaimsConfigDataResp model = ClaimsConfigDataResp.fromJson(valueMap);

        updateServerModelToMasterConfig(model);
      }
    } catch (e) {
      developer.log(e.toString());
    }

    try {
      if (MasterConfig.isClaimsConfigUpdated &&
          responseData?.syncDate?.toLocal() == DateTimeHelper.dayOfToday()) {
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
      developer.log("Master config api error");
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
    developer.log(MasterConfig.masterClaimsDropdown.purpose.toString());
    developer.log(MasterConfig.masterClaimsDropdown.modeOfTravel.toString());
    developer.log(MasterConfig.masterClaimsDropdown.visitPurpose.toString());

    return true;
  }

  NestedConfigDropdown getNestDropdownValue(var item) {
    List<String> values = item.value?.split("~") ?? [];
    NestedConfigDropdown test1 = NestedConfigDropdown(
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
    return test1;
  }

  String getClaimsDropdownValue(var item) {
    List<String> values = item.value?.split("~") ?? [];
    // return values.safe(1)?.trim() ?? (item.value?.trim() ?? "");
    var test1 = values.safe(1)?.trim() ?? (item.value?.trim() ?? "");
    return test1;
  }
}

import "dart:convert";

import "package:database/collection/data_sync/tables/ptp_mom_config_collections_data_db.dart";
import "package:database/collection/data_sync/tables/ptp_mom_disposition_data_db.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/ptp_mom_config_collections_data_response.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/ptp_mom_master_data_offline_resp.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/record_ptp_master_data_entity_mapper.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";

void main() {
  String masterDataString = """{
  "status": "success",
  "errorCode": "",
  "errorMessages": {
    "code": "",
    "messages": []
  },
  "data": [
    {
      "name": "Promise to Pay",
      "actionCode": "",
      "subDisposition": []
    },
    {
      "name": "Promise to Pay - Walk-in to branch",
      "actionCode": "",
      "subDisposition": []
    },
    {
      "name": "Follow up",
      "actionCode": "FOLLOW_UP",
      "subDisposition": []
    },
    {
      "name": "Customer Non Contactable",
      "actionCode": "",
      "subDisposition": [
        {
          "name": "Customer not answering call",
          "actionCode": "CNC_NT_ANS_CALL",
          "contactMode": "Call"
        },
        {
          "name": "Mobile switched off",
          "actionCode": "CNC_MOB_SW_OFF",
          "contactMode": "Call"
        },
        {
          "name": "Wrong number",
          "actionCode": "CNC_WRONG_NUMBER",
          "contactMode": "Call"
        },
        {
          "name": "Address not found",
          "actionCode": "CNC_ADDR_NT_FND",
          "contactMode": "Visit"
        },
        {
          "name": "Customer and Vehicle not traceable",
          "actionCode": "CNC_CNT_VNT",
          "contactMode": "Visit"
        },
        {
          "name": "Customer is not available at address",
          "actionCode": "CNC_NOT_AVL_ADDR",
          "contactMode": "Visit"
        },
        {
          "name": "Customer is out of station",
          "actionCode": "CNC_OUT_STN",
          "contactMode": "Visit"
        },
        {
          "name": "Customer not trackable and vehicle traceable",
          "actionCode": "CNC_CNT_VEH_AVL",
          "contactMode": "Visit"
        },
        {
          "name": "Customer shifted",
          "actionCode": "CNC_CUST_SHIFTED",
          "contactMode": "Visit"
        },
        {
          "name": "Door locked",
          "actionCode": "CNC_DOOR_LOCKED",
          "contactMode": "Visit"
        }
      ]
    },
    {
      "name": "Will not pay",
      "actionCode": "",
      "subDisposition": [
        {
          "name": "Awaiting payment from principal",
          "actionCode": "WNP_AWAITINGPAY",
          "contactMode": "Call"
        },
        {
          "name": "Awaiting payment from principal",
          "actionCode": "WNP_AWAITINGPAY",
          "contactMode": "Visit"
        },
        {
          "name": "Crop loss/Harvest loss",
          "actionCode": "WNP_CROPLOSS",
          "contactMode": "Call"
        },
        {
          "name": "Crop loss/Harvest loss",
          "actionCode": "WNP_CROPLOSS",
          "contactMode": "Visit"
        },
        {
          "name": "Customer critically ill",
          "actionCode": "WNP_ILLNESS",
          "contactMode": "Call"
        },
        {
          "name": "Customer critically ill",
          "actionCode": "WNP_ILLNESS",
          "contactMode": "Visit"
        },
        {
          "name": "Customer has sub leased the vehicle",
          "actionCode": "WNP_SUBLEASE",
          "contactMode": "Call"
        },
        {
          "name": "Customer has sub leased the vehicle",
          "actionCode": "WNP_SUBLEASE",
          "contactMode": "Visit"
        },
        {
          "name": "Customer in Jail",
          "actionCode": "WNP_JAILED",
          "contactMode": "Call"
        },
        {
          "name": "Customer in Jail",
          "actionCode": "WNP_JAILED",
          "contactMode": "Visit"
        },
        {
          "name": "Customer wants to settle",
          "actionCode": "WNP_SETTLEMENT",
          "contactMode": "Call"
        },
        {
          "name": "Customer wants to settle",
          "actionCode": "WNP_SETTLEMENT",
          "contactMode": "Visit"
        },
        {
          "name": "Dispute with Dealer/OEM",
          "actionCode": "WNP_DEALERDISP",
          "contactMode": "Call"
        },
        {
          "name": "Dispute with Dealer/OEM",
          "actionCode": "WNP_DEALERDISP",
          "contactMode": "Visit"
        },
        {
          "name": "Dispute with MMFSL",
          "actionCode": "WNP_DEALERMMFSL",
          "contactMode": "Call"
        },
        {
          "name": "Dispute with MMFSL",
          "actionCode": "WNP_DEALERMMFSL",
          "contactMode": "Visit"
        },
        {
          "name": "Insurance claim pending",
          "actionCode": "WNP_INSPEND",
          "contactMode": "Call"
        },
        {
          "name": "Insurance claim pending",
          "actionCode": "WNP_INSPEND",
          "contactMode": "Visit"
        },
        {
          "name": "Insurance claim rejected",
          "actionCode": "WNP_INSREJ",
          "contactMode": "Call"
        },
        {
          "name": "Insurance claim rejected",
          "actionCode": "WNP_INSREJ",
          "contactMode": "Visit"
        },
        {
          "name": "Job loss/Drop in Income/Business loss",
          "actionCode": "WNP_FINANISS",
          "contactMode": "Call"
        },
        {
          "name": "Job loss/Drop in Income/Business loss",
          "actionCode": "WNP_FINANISS",
          "contactMode": "Visit"
        },
        {
          "name": "Politically exposed profiles",
          "actionCode": "WNP_POLITICAL",
          "contactMode": "Call"
        },
        {
          "name": "Politically exposed profiles",
          "actionCode": "WNP_POLITICAL",
          "contactMode": "Visit"
        },
        {
          "name": "Start early repossession",
          "actionCode": "WNP_INIREPO",
          "contactMode": "Call"
        },
        {
          "name": "Start early repossession",
          "actionCode": "WNP_INIREPO",
          "contactMode": "Visit"
        },
        {
          "name": "Take legal action",
          "actionCode": "WNP_INILEGAL",
          "contactMode": "Call"
        },
        {
          "name": "Take legal action",
          "actionCode": "WNP_INILEGAL",
          "contactMode": "Visit"
        },
        {
          "name": "Vehicle accident",
          "actionCode": "WNP_ACCIDENT",
          "contactMode": "Call"
        },
        {
          "name": "Vehicle accident",
          "actionCode": "WNP_ACCIDENT",
          "contactMode": "Visit"
        },
        {
          "name": "Vehicle seized by government authority",
          "actionCode": "WNP_SEIZED",
          "contactMode": "Call"
        },
        {
          "name": "Vehicle seized by government authority",
          "actionCode": "WNP_SEIZED",
          "contactMode": "Visit"
        },
        {
          "name": "Vehicle theft/Stolen",
          "actionCode": "WNP_THEFT",
          "contactMode": "Call"
        },
        {
          "name": "Vehicle theft/Stolen",
          "actionCode": "WNP_THEFT",
          "contactMode": "Visit"
        },
        {
          "name": "Working capital issue",
          "actionCode": "WNP_WCISSUE",
          "contactMode": "Call"
        },
        {
          "name": "Working capital issue",
          "actionCode": "WNP_WCISSUE",
          "contactMode": "Visit"
        }
      ]
    },
    {
      "name": "Cannot pay",
      "actionCode": "",
      "subDisposition": [
        {
          "name": "Awaiting payment from others",
          "actionCode": "CP_AWAITINGPAYO",
          "contactMode": "Call"
        },
        {
          "name": "Awaiting payment from others",
          "actionCode": "CP_AWAITINGPAYO",
          "contactMode": "Visit"
        },
        {
          "name": "Awaiting payment from principal",
          "actionCode": "CP_AWAITINGPAY",
          "contactMode": "Call"
        },
        {
          "name": "Awaiting payment from principal",
          "actionCode": "CP_AWAITINGPAY",
          "contactMode": "Visit"
        },
        {
          "name": "Crop loss/Harvest loss",
          "actionCode": "CP_CROPLOSS",
          "contactMode": "Call"
        },
        {
          "name": "Crop loss/Harvest loss",
          "actionCode": "CP_CROPLOSS",
          "contactMode": "Visit"
        },
        {
          "name": "Customer critically ill",
          "actionCode": "CP_ILLNESS",
          "contactMode": "Call"
        },
        {
          "name": "Customer critically ill",
          "actionCode": "CP_ILLNESS",
          "contactMode": "Visit"
        },
        {
          "name": "Customer expired",
          "actionCode": "CP_EXPIRED",
          "contactMode": "Call"
        },
        {
          "name": "Customer expired",
          "actionCode": "CP_EXPIRED",
          "contactMode": "Visit"
        },
        {
          "name": "Customer has sub leased the vehicle",
          "actionCode": "",
          "contactMode": "Call"
        },
        {
          "name": "Customer has sub leased the vehicle",
          "actionCode": "",
          "contactMode": "Visit"
        },
        {
          "name": "Customer in jail",
          "actionCode": "CP_JAILED",
          "contactMode": "Call"
        },
        {
          "name": "Customer in jail",
          "actionCode": "CP_JAILED",
          "contactMode": "Visit"
        },
        {
          "name": "Customer wants to settle",
          "actionCode": "CP_SETTLEMENT",
          "contactMode": "Call"
        },
        {
          "name": "Customer wants to settle",
          "actionCode": "CP_SETTLEMENT",
          "contactMode": "Visit"
        },
        {
          "name": "Insurance claim pending",
          "actionCode": "CP_INSPEND",
          "contactMode": "Call"
        },
        {
          "name": "Insurance claim pending",
          "actionCode": "CP_INSPEND",
          "contactMode": "Visit"
        },
        {
          "name": "Insurance claim rejected",
          "actionCode": "CP_INSREJ",
          "contactMode": "Call"
        },
        {
          "name": "Insurance claim rejected",
          "actionCode": "CP_INSREJ",
          "contactMode": "Visit"
        },
        {
          "name": "Job loss/Drop in Income/Business loss",
          "actionCode": "CP_FINANISS",
          "contactMode": "Call"
        },
        {
          "name": "Job loss/Drop in Income/Business loss",
          "actionCode": "CP_FINANISS",
          "contactMode": "Visit"
        },
        {
          "name": "Medical emergency in family",
          "actionCode": "CP_MEDEMER",
          "contactMode": "Call"
        },
        {
          "name": "Medical emergency in family",
          "actionCode": "CP_MEDEMER",
          "contactMode": "Visit"
        },
        {
          "name": "Vehicle accident",
          "actionCode": "CP_ACCIDENT",
          "contactMode": "Call"
        },
        {
          "name": "Vehicle accident",
          "actionCode": "CP_ACCIDENT",
          "contactMode": "Visit"
        },
        {
          "name": "Vehicle seized by government agency",
          "actionCode": "CP_SEIZED",
          "contactMode": "Call"
        },
        {
          "name": "Vehicle seized by government agency",
          "actionCode": "CP_SEIZED",
          "contactMode": "Visit"
        },
        {
          "name": "Vehicle theft/Stolen",
          "actionCode": "CP_THEFT",
          "contactMode": "Call"
        },
        {
          "name": "Vehicle theft/Stolen",
          "actionCode": "CP_THEFT",
          "contactMode": "Visit"
        },
        {
          "name": "Working capital issue",
          "actionCode": "CP_WCISSUE",
          "contactMode": "Call"
        },
        {
          "name": "Working capital issue",
          "actionCode": "CP_WCISSUE",
          "contactMode": "Visit"
        }
      ]
    },
    {
      "name": "Send payment link",
      "actionCode": "",
      "subDisposition": [
        {
          "name": "Quick pay",
          "actionCode": "PAYLINK_QUICKPAY",
          "contactMode": "Call"
        },
        {
          "name": "Quick pay",
          "actionCode": "PAYLINK_QUICKPAY",
          "contactMode": "Visit"
        }
      ]
    },
    {
      "name": "Collect payment",
      "actionCode": "",
      "subDisposition": [
        {
          "name": "Cash",
          "actionCode": "PAY_Cash",
          "contactMode": "Visit"
        },
        {
          "name": "Cheque",
          "actionCode": "PAY_Cheque",
          "contactMode": "Visit"
        },
        {
          "name": "DD",
          "actionCode": "PAY_DD",
          "contactMode": "Visit"
        },
        {
          "name": "Dynamic QR",
          "actionCode": "",
          "contactMode": "Visit"
        }
      ]
    },
    {
      "name": "Payment done by customer",
      "actionCode": "",
      "subDisposition": [
        {
          "name": "Branch",
          "actionCode": "",
          "contactMode": "Call"
        },
        {
          "name": "Branch",
          "actionCode": "",
          "contactMode": "Visit"
        },
        {
          "name": "Third party aggregator",
          "actionCode": "",
          "contactMode": "Call"
        },
        {
          "name": "Third party aggregator",
          "actionCode": "",
          "contactMode": "Visit"
        },
        {
          "name": "Quick pay",
          "actionCode": "",
          "contactMode": "Call"
        },
        {
          "name": "Quick pay",
          "actionCode": "",
          "contactMode": "Visit"
        }
      ]
    }
  ]
}""";

  String configCollectionsString = """
  {
  "status": "success",
  "errorCode": "",
  "errorMessages": {
    "code": "",
    "messages": []
  },
  "data": {
    "configs": [
      {
        "configName": "ProofOfVisit",
        "configValues": [
          "Factory photo",
          "House photo",
          "Shop photo",
          "Warehouse photo",
          "Other"
        ]
      },
      {
        "configName": "VehicleWith",
        "configValues": [
          "Customer",
          "Customer Family/ Relative/ Friend/Other",
          "RTO/ Police",
          "Forest Department",
          "Dealership/ Workshop",
          "Co borrower",
          "Guarantor",
          "Abandon/ Road Side"
        ]
      },
      {
        "configName": "PersonContacted",
        "configValues": [
          "Customer",
          "Customer Relative / Friend/ Other",
          "Office Staff",
          "Neighbour",
          "Co- Borrower",
          "No Contact"
        ]
      }
    ]
  }
}
  """;

  test("PTPMOMMaster Data models mapping", () {
    Map<String, dynamic> jsonMap = json.decode(masterDataString);
    PTPMOMMasterDataOfflineResp response =
        PTPMOMMasterDataOfflineResp.fromJson(jsonMap);

    List<DispositionDataOfflineModelResp> dispositionDataResponse =
        response.dispositionData ?? [];

    List<DispositionDataOfflineModelEntity> dispositionDataEntities =
        PTPMOMMasterDataEntityMapper.mapToDispositionEntity(
            dispositionDataResponse);

    List<PTPMOMDispositionDataDB> dispositionDataDb =
        PTPMOMMasterDataEntityMapper.mapToDispositionDbModel(
            dispositionDataEntities);

    expect(dispositionDataResponse.length, dispositionDataEntities.length);
    expect(dispositionDataResponse.length, dispositionDataDb.length);

    expect(response.toJson()["status"], "success");
    expect(response.dispositionData?.first.toJson()["name"], "Promise to Pay");
    expect(response.dispositionData?.first.toJson()["actionCode"], "");
    expect(
        response.dispositionData?.last.subDispositionData?.first
            .toJson()["name"],
        "Branch");
    expect(
        response.dispositionData?.last.subDispositionData?.first
            .toJson()["actionCode"],
        "");
  });

  test("ConfigCollections Data models mapping", () {
    Map<String, dynamic> jsonMap = json.decode(configCollectionsString);
    PTPMOMConfigCollectionsDataResp response =
        PTPMOMConfigCollectionsDataResp.fromJson(jsonMap);

    List<ConfigurationsResponseList> configCollectionsDataResponse =
        response.data?.configList ?? [];

    List<ConfigurationsDataEntity> configCollectionsDataEntities =
        PTPMOMMasterDataEntityMapper.mapToConfigListEntity(
            configCollectionsDataResponse);

    PTPMOMConfigCollectionsDataEntity dataEntity =
        PTPMOMConfigCollectionsDataEntity(
            configDataEntity: configCollectionsDataEntities);
    List<PTPMOMConfigCollectionsDataDB> configCollectionsDataDb =
        PTPMOMMasterDataEntityMapper.mapToConfigListDbModel(dataEntity);

    expect(configCollectionsDataResponse.length,
        configCollectionsDataEntities.length);
    expect(configCollectionsDataResponse.length,
        configCollectionsDataDb.first.configListData.length);

    expect(response.toJson()["status"], "success");
    expect(response.data?.toJson().isNotEmpty, true);
    expect(response.data?.configList?.first.toJson()["configName"],
        "ProofOfVisit");
    expect(response.data?.configList?.first.toJson()["configValues"], [
      "Factory photo",
      "House photo",
      "Shop photo",
      "Warehouse photo",
      "Other"
    ]);
  });

  // String jsonStringFailure = """
  //   {
  // "status": "failure",
  // "errorMessages": {
  //    "code": "0",
  //    "messages": []
  //  }
  //   }
  //  """;

  //TODO - FIX the test cases
  // test("PTP MOM Master Data Model Mapping: failure", () {
  //   // json string to models
  //   Map<String, dynamic> jsonMap = json.decode(jsonStringFailure);
  //
  //   PTPMOMMasterDataOfflineResp response =
  //       PTPMOMMasterDataOfflineResp.fromJson(jsonMap);
  //
  //   expect(response.status, "failure");
  //   expect(response.errorResponse?.code, "0");
  //   expect(response.errorResponse?.messages.length, 0);
  // });

  //TODO FIX
  // test("Config Collections Models Mapping: failure", () {
  //   // json string to models
  //   Map<String, dynamic> jsonMap = json.decode(jsonStringFailure);
  //
  //   PTPMOMConfigCollectionsDataResp response =
  //       PTPMOMConfigCollectionsDataResp.fromJson(jsonMap);
  //
  //   expect(response.status, "failure");
  //   expect(response.errorResponse?.code, "0");
  //   expect(response.errorResponse?.messages.length, 0);
  // });
}

import "dart:convert";

import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_master_data_offline_resp.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_person_contact_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_proof_of_visit_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_vehicle_with_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/repository_impl/ptp_mom_master_data_entity_mapper.dart";
import "package:fos_collection/features/allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";

void main() {
  String jsonString = """{
  "status": "success",
  "errorCode":"",
  "errorMessages":{
    "code":"",
    "messages":[]
  },
  "data":{
  "disposition": [
    {
      "name": "Promise to Pay",
	  "actionCode":"",
	  "subDisposition": []
    },
    {
      "name": "Promise to Pay - Walk-in to branch",
	  "actionCode":"",
      "subDisposition": []
    },
    {
      "name": "Follow up",
	  "actionCode":"FOLLOW_UP",
      "subDisposition": []
    },
    {
      "name": "Customer Non Contactable",
      "actionCode":"",
      "subDisposition": [
        {
          "name": "Customer not answering call",
		  "actionCode":"CNC_NT_ANS_CALL",
          "contactMode": "Call"
        },
        {
          "name": "Mobile switched off",
		  "actionCode":"CNC_MOB_SW_OFF",
          "contactMode": "Call"
        },
        {
          "name": "Wrong number",
		  "actionCode":"CNC_WRONG_NUMBER",
          "contactMode": "Call"
        },
        {
          "name": "Address not found",
		  "actionCode":"CNC_ADDR_NT_FND",
          "contactMode": "Visit"
        },
        {
          "name": "Customer and Vehicle not traceable",
		  "actionCode":"CNC_CNT_VNT",
          "contactMode": "Visit"
        },
        {
          "name": "Customer is not available at address",
		  "actionCode":"CNC_NOT_AVL_ADDR",
          "contactMode": "Visit"
        },
        {
          "name": "Customer is out of station",
		  "actionCode":"CNC_OUT_STN",
          "contactMode": "Visit"
        },
        {
          "name": "Customer not trackable and vehicle traceable",
		  "actionCode":"CNC_CNT_VEH_AVL",
          "contactMode": "Visit"
        },
        {
          "name": "Customer shifted",
		  "actionCode":"CNC_CUST_SHIFTED",
          "contactMode": "Visit"
        },
        {
          "name": "Door locked",
		  "actionCode":"CNC_DOOR_LOCKED",
          "contactMode": "Visit"
        }
      ]
    },
    {
      "name": "Will not pay",
      "actionCode":"",
      "subDisposition": [
        {
          "name": "Awaiting payment from principal",
		  "actionCode":"WNP_AWAITINGPAY",
          "contactMode": "Both"
        },
        {
          "name": "Crop loss/Harvest loss",
		  "actionCode":"WNP_CROPLOSS",
          "contactMode": "Both"
        },
        {
          "name": "Customer critically ill",
		  "actionCode":"WNP_ILLNESS",
          "contactMode": "Both"
        },
        {
          "name": "Customer has sub leased the vehicle",
		  "actionCode":"WNP_SUBLEASE",
          "contactMode": "Both"
        },
        {
          "name": "Customer in Jail",
		  "actionCode":"WNP_JAILED",
          "contactMode": "Both"
        },
        {
          "name": "Customer wants to settle",
		  "actionCode":"WNP_SETTLEMENT",
          "contactMode": "Both"
        },
        {
          "name": "Dispute with Dealer/OEM",
		  "actionCode":"WNP_DEALERDISP",
          "contactMode": "Both"
        },
        {
          "name": "Dispute with MMFSL",
		  "actionCode":"WNP_DEALERMMFSL",
          "contactMode": "Both"
        },
        {
          "name": "Insurance claim pending",
		  "actionCode":"WNP_INSPEND",
          "contactMode": "Both"
        },
        {
          "name": "Insurance claim rejected",
		  "actionCode":"WNP_INSREJ",
          "contactMode": "Both"
        },
        {
          "name": "Job loss/Drop in Income/Business loss",
		  "actionCode":"WNP_FINANISS",
          "contactMode": "Both"
        },
        {
          "name": "Politically exposed profiles",
		  "actionCode":"WNP_POLITICAL",
          "contactMode": "Both"
        },
        {
          "name": "Start early repossession",
		  "actionCode":"WNP_INIREPO",
          "contactMode": "Both"
        },
        {
          "name": "Take legal action",
		  "actionCode":"WNP_INILEGAL",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle accident",
		  "actionCode":"WNP_ACCIDENT",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle seized by government authority",
		  "actionCode":"WNP_SEIZED",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle theft/Stole",
		  "actionCode":"WNP_THEFT",
          "contactMode": "Both"
        },
        {
          "name": "Working capital issue",
		  "actionCode":"WNP_WCISSUE",
          "contactMode": "Both"
        }
      ]
    },
    {
      "name": "Cannot pay",
      "actionCode":"",
      "subDisposition": [
        {
          "name": "Awaiting payment from others",
		  "actionCode":"CP_AWAITINGPAYO",
          "contactMode": "Both"
        },
        {
          "name": "Awaiting payment from principal",
		  "actionCode":"CP_AWAITINGPAY",
          "contactMode": "Both"
        },
        {
          "name": "Crop loss/Harvest loss",
		  "actionCode":"CP_CROPLOSS",
          "contactMode": "Both"
        },
        {
          "name": "Customer critically ill",
		  "actionCode":"CP_ILLNESS",
          "contactMode": "Both"
        },
        {
          "name": "Customer expired",
		  "actionCode":"CP_EXPIRED",
          "contactMode": "Both"
        },
        {
          "name": "Customer has sub leased the vehicle",
		  "actionCode":"",
          "contactMode": "Both"
        },
        {
          "name": "Customer in jail",
		  "actionCode":"CP_JAILED",
          "contactMode": "Both"
        },
        {
          "name": "Customer wants to settle",
		  "actionCode":"CP_SETTLEMENT",
          "contactMode": "Both"
        },
        {
          "name": "Insurance claim pending",
		  "actionCode":"CP_INSPEND",
          "contactMode": "Both"
        },
        {
          "name": "Insurance claim rejected",
		  "actionCode":"CP_INSREJ",
          "contactMode": "Both"
        },
        {
          "name": "Job loss/Drop in Income/Business loss",
		  "actionCode":"CP_FINANISS",
          "contactMode": "Both"
        },
        {
          "name": "Medical emergency in family",
		  "actionCode":"CP_MEDEMER",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle accident",
		  "actionCode":"CP_ACCIDENT",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle seized by government agency",
		  "actionCode":"CP_SEIZED",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle theft/stolen",
		  "actionCode":"CP_THEFT",
          "contactMode": "Both"
        },
        {
          "name": "Working capital issue",
		  "actionCode":"CP_WCISSUE",
          "contactMode": "Both"
        }
      ]
    },
    {
      "name": "Send payment link",
      "actionCode":"",
      "subDisposition": [
        {
          "name": "Quick pay",
		  "actionCode":"PAYLINK_QUICKPAY",
          "contactMode": "Both"
        }
      ]
    },
    {
      "name": "Collect payment",
      "actionCode":"",
      "subDisposition": [
        {
          "name": "Cash",
		  "actionCode":"PAY_Cash",
          "contactMode": "Visit"
        },
        {
          "name": "Cheque",
		  "actionCode":"PAY_Cheque",
          "contactMode": "Visit"
        },
        {
          "name": "DD",
		  "actionCode":"PAY_DD",
          "contactMode": "Visit"
        },
        {
          "name": "Dynamic QR",
		  "actionCode":"",
          "contactMode": "Visit"
        }
      ]
    },
    {
      "name": "Payment done by customer",
      "actionCode":"",
      "subDisposition": [
        {
          "name": "Branch",
		  "actionCode":"",
          "contactMode": "Both"
        },
        {
          "name": "Third party aggregator",
		  "actionCode":"",
          "contactMode": "Both"
        },
        {
          "name": "Quick pay",
		  "actionCode":"",
          "contactMode": "Both"
        }
      ]
    }
  ],
  "personContacted": [
    {
      "name": "Customer"
    },
    {
      "name": "Customer Relative / Friend/ Other"
    },
    {
      "name": "Office Staff"
    },
    {
      "name": "Neighbour"
    },
    {
      "name": "Co- Borrower"
    },
    {
      "name": "No Contact"
    }
  ],
  "vehicleWith": [
    {
      "name": "Customer"
    },
    {
      "name": "Customer Family/ Relative/ Friend/Other"
    },
    {
      "name": "RTO/ Police"
    },
    {
      "name": "Forest Department"
    },
    {
      "name": "Dealership/ Workshop"
    },
    {
      "name": "Co borrower"
    },
    {
      "name": "Guarantor"
    },
    {
      "name": "Abandon/ Road Side"
    }
  ],
  "proofOfVisit":[
      {
        "name":"Factory photo"
      },
      {
        "name":"House photo"
      },
      {
        "name":"Office photo"
      },
      {
        "name":"Shop photo"
      },
      {
        "name":"Warehouse photo"
      },
      {
        "name":"Other"
      }
    ]
}
  
}""";

  test("models mapping", () {
    Map<String, dynamic> jsonMap = json.decode(jsonString);
    PTPMOMMasterDataOfflineResp response =
        PTPMOMMasterDataOfflineResp.fromJson(jsonMap);

    List<DispositionDataOfflineModelResp> dispositionDataResponse =
        response.data?.dispositionData ?? [];
    List<PTPMOMCommonDataOfflineModelResp> personContactDataResponse =
        response.data?.personContactedData ?? [];
    List<PTPMOMCommonDataOfflineModelResp> vehicleWithDataResponse =
        response.data?.vehicleWithData ?? [];
    List<PTPMOMCommonDataOfflineModelResp> proofOfVisitDataResponse =
        response.data?.proofOfVisitData ?? [];

    List<DispositionDataOfflineModelEntity> dispositionDataEntities =
        PTPMOMMasterDataEntityMapper.mapToDispositionEntity(
            dispositionDataResponse);

    List<PTPMOMCommonDataOfflineModelEntity> personContactDataEntities =
        PTPMOMMasterDataEntityMapper.mapToPersonContactEntity(
            personContactDataResponse);

    List<PTPMOMCommonDataOfflineModelEntity> vehicleWithDataEntities =
        PTPMOMMasterDataEntityMapper.mapToVehicleWithEntity(
            vehicleWithDataResponse);

    List<PTPMOMCommonDataOfflineModelEntity> proofOfVisitDataEntities =
        PTPMOMMasterDataEntityMapper.mapToProofOfVisitEntity(
            proofOfVisitDataResponse);

    List<PTPMOMDispositionDataDB> dispositionDataDb =
        PTPMOMMasterDataEntityMapper.mapToDispositionDbModel(
            dispositionDataEntities);

    List<PersonContactDataDB> personContactDataDb =
        PTPMOMMasterDataEntityMapper.mapToPersonContactDbModel(
            personContactDataEntities);

    List<vehicleWithDataDB> vehicleWithDataDb =
        PTPMOMMasterDataEntityMapper.mapToVehicleWithDbModel(
            vehicleWithDataEntities);

    List<ProofOfVisitDataDB> proofOfVisitDataDb =
        PTPMOMMasterDataEntityMapper.mapToProofOfVisitDbModel(
            proofOfVisitDataEntities);

    expect(dispositionDataResponse.length, dispositionDataEntities.length);
    expect(dispositionDataResponse.length, dispositionDataDb.length);

    expect(personContactDataResponse.length, personContactDataEntities.length);
    expect(personContactDataResponse.length, personContactDataDb.length);

    expect(vehicleWithDataResponse.length, vehicleWithDataEntities.length);
    expect(vehicleWithDataResponse.length, vehicleWithDataDb.length);

    expect(proofOfVisitDataResponse.length, proofOfVisitDataEntities.length);
    expect(proofOfVisitDataResponse.length, proofOfVisitDataDb.length);

    expect(response.toJson()["status"], "success");
    expect(response.data?.dispositionData?.first.toJson()["name"],
        "Promise to Pay");
    expect(response.data?.dispositionData?.first.toJson()["actionCode"],
        "");
    expect(
        response.data?.dispositionData?.last.subDispositionData?.first
            .toJson()["name"],
        "Branch");
    expect(
        response.data?.dispositionData?.last.subDispositionData?.first
            .toJson()["actionCode"],
        "");
    expect(
        response.data?.personContactedData?.first.toJson()["name"], "Customer");
    expect(response.data?.vehicleWithData?.first.toJson()["name"], "Customer");
    expect(response.data?.proofOfVisitData?.first.toJson()["name"],
        "Factory photo");
  });

  String jsonStringFailure = """
    {
  "status": "failure",
  "errorMessages": {
     "code": "0",
     "messages": [] 
   }
    }
   """;

  test("models mapping: failure", () {
    // json string to models
    Map<String, dynamic> jsonMap = json.decode(jsonStringFailure);

    PTPMOMMasterDataOfflineResp response =
        PTPMOMMasterDataOfflineResp.fromJson(jsonMap);

    expect(response.status, "failure");
    expect(response.errorResponse?.code, "0");
    expect(response.errorResponse?.messages.length, 0);
  });
}

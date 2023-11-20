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
      "subDisposition": []
    },
    {
      "name": "Promise to Pay - Walk-in to branch",
      "subDisposition": []
    },
    {
      "name": "Follow up",
      "subDisposition": []
    },
    {
      "name": "Customer Non Contactable",
      "subDisposition": [
        {
          "name": "Customer not answering call",
          "contactMode": "Call"
        },
        {
          "name": "Mobile switched off",
          "contactMode": "Call"
        },
        {
          "name": "Wrong number",
          "contactMode": "Call"
        },
        {
          "name": "Address not found",
          "contactMode": "Visit"
        },
        {
          "name": "Customer and Vehicle not traceable",
          "contactMode": "Visit"
        },
        {
          "name": "Customer is not available at address",
          "contactMode": "Visit"
        },
        {
          "name": "Customer is out of station",
          "contactMode": "Visit"
        },
        {
          "name": "Customer not trackable and vehicle traceable",
          "contactMode": "Visit"
        },
        {
          "name": "Customer shifted",
          "contactMode": "Visit"
        },
        {
          "name": "Door locked",
          "contactMode": "Visit"
        }
      ]
    },
    {
      "name": "Will not pay",
      "subDisposition": [
        {
          "name": "Awaiting payment from principal",
          "contactMode": "Both"
        },
        {
          "name": "Crop loss/Harvest loss",
          "contactMode": "Both"
        },
        {
          "name": "Customer critically ill",
          "contactMode": "Both"
        },
        {
          "name": "Customer has sub leased the vehicle",
          "contactMode": "Both"
        },
        {
          "name": "Customer in Jail",
          "contactMode": "Both"
        },
        {
          "name": "Customer wants to settle",
          "contactMode": "Both"
        },
        {
          "name": "Dispute with Dealer/OEM",
          "contactMode": "Both"
        },
        {
          "name": "Dispute with MMFSL",
          "contactMode": "Both"
        },
        {
          "name": "Insurance claim pending",
          "contactMode": "Both"
        },
        {
          "name": "Insurance claim rejected",
          "contactMode": "Both"
        },
        {
          "name": "Job loss/Drop in Income/Business loss",
          "contactMode": "Both"
        },
        {
          "name": "Politically exposed profiles",
          "contactMode": "Both"
        },
        {
          "name": "Start early repossession",
          "contactMode": "Both"
        },
        {
          "name": "Take legal action",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle accident",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle seized by government authority",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle theft/Stole",
          "contactMode": "Both"
        },
        {
          "name": "Working capital issue",
          "contactMode": "Both"
        }
      ]
    },
    {
      "name": "Cannot pay",
      "subDisposition": [
        {
          "name": "Awaiting payment from others",
          "contactMode": "Both"
        },
        {
          "name": "Awaiting payment from principal",
          "contactMode": "Both"
        },
        {
          "name": "Crop loss/Harvest loss",
          "contactMode": "Both"
        },
        {
          "name": "Customer critically ill",
          "contactMode": "Both"
        },
        {
          "name": "Customer expired",
          "contactMode": "Both"
        },
        {
          "name": "Customer has sub leased the vehicle",
          "contactMode": "Both"
        },
        {
          "name": "Customer in jail",
          "contactMode": "Both"
        },
        {
          "name": "Customer wants to settle",
          "contactMode": "Both"
        },
        {
          "name": "Insurance claim pending",
          "contactMode": "Both"
        },
        {
          "name": "Insurance claim rejected",
          "contactMode": "Both"
        },
        {
          "name": "Job loss/Drop in Income/Business loss",
          "contactMode": "Both"
        },
        {
          "name": "Medical emergency in family",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle accident",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle seized by government agency",
          "contactMode": "Both"
        },
        {
          "name": "Vehicle theft/stolen",
          "contactMode": "Both"
        },
        {
          "name": "Working capital issue",
          "contactMode": "Both"
        }
      ]
    },
    {
      "name": "Send payment link",
      "subDisposition": [
        {
          "name": "Quick pay",
          "contactMode": "Both"
        }
      ]
    },
    {
      "name": "Collect payment",
      "subDisposition": [
        {
          "name": "Cash",
          "contactMode": "Visit"
        },
        {
          "name": "Cheque",
          "contactMode": "Visit"
        },
        {
          "name": "DD",
          "contactMode": "Visit"
        },
        {
          "name": "Dynamic QR",
          "contactMode": "Visit"
        }
      ]
    },
    {
      "name": "Payment done by customer",
      "subDisposition": [
        {
          "name": "Branch",
          "contactMode": "Both"
        },
        {
          "name": "Third party aggregator",
          "contactMode": "Both"
        },
        {
          "name": "Quick pay",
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
  "proofOfVisit": [
            {
                "name": "Aadhaar card"
            },
            {
                "name": "Pan card"
            },
            {
                "name": "Driving License"
            },
            {
                "name": "Other"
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
    expect(
        response.data?.dispositionData?.last.subDispositionData?.first
            .toJson()["name"],
        "Branch");
    expect(
        response.data?.personContactedData?.first.toJson()["name"], "Customer");
    expect(response.data?.vehicleWithData?.first.toJson()["name"], "Customer");
    expect(response.data?.proofOfVisitData?.first.toJson()["name"], "Aadhaar card");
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

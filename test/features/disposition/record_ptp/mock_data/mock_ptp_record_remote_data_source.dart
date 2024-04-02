import "dart:convert";

import "package:database/collection/undeposited_payments/tables/undeposited_payments_db.dart";
import "package:database/collection/undeposited_payments/undeposited_payments_db_source_impl.dart";
import "package:flutter/src/widgets/framework.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/ptp_mom_config_collections_data_response.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/ptp_mom_master_data_offline_resp.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/undeposited_payments_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/consumed_limit_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/cutsomer_traceable_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/media_upload_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/supervisor_visit_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/undeposited_payments_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/record_ptp_screen_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:retrofit/dio.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../../data_sync/outbound/mock_data/mock_outbound_sync_event.dart";

final dispositionMasterDataSuccessResponse = json.decode('''
   {
  "status": "success",
  "data": [
    {
      "name": "Promise to Pay",
      "actionCode": "PTP",
      "subDisposition": [
        {
          "enableSupervisorFlag": true,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false
        }
      ]
    },
    {
      "name": "Promise to Pay - Walk-in to branch",
      "actionCode": "PTP_WALKIN_BR",
      "subDisposition": [
        {
          "enableSupervisorFlag": true,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false
        }
      ]
    },
    {
      "name": "Follow up",
      "actionCode": "FOLLOW_UP",
      "subDisposition": [
        {
          "enableSupervisorFlag": true,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false
        }
      ]
    },
    {
      "name": "Cannot pay",
      "actionCode": "",
      "subDisposition": [
        {
          "actionCode": "CP_AWAITINGPAYO",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Awaiting payment from others"
        },
        {
          "actionCode": "CP_AWAITINGPAYO",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Awaiting payment from others"
        },
        {
          "actionCode": "CP_AWAITINGPAY",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Awaiting payment from principal"
        },
        {
          "actionCode": "CP_AWAITINGPAY",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Awaiting payment from principal"
        },
        {
          "actionCode": "CP_CROPLOSS",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Crop loss/Harvest loss"
        },
        {
          "actionCode": "CP_CROPLOSS",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Crop loss/Harvest loss"
        },
        {
          "actionCode": "CP_ILLNESS",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 15,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": false,
          "name": "Customer critically ill"
        },
        {
          "actionCode": "CP_ILLNESS",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 15,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": false,
          "name": "Customer critically ill"
        },
        {
          "actionCode": "CP_EXPIRED",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 30,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer expired"
        },
        {
          "actionCode": "CP_EXPIRED",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 30,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer expired"
        },
        {
          "actionCode": "CP_SUBLEASE",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer has sub leased the vehicle"
        },
        {
          "actionCode": "CP_SUBLEASE",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer has sub leased the vehicle"
        },
        {
          "actionCode": "CP_JAILED",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer in jail"
        },
        {
          "actionCode": "CP_JAILED",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer in jail"
        },
        {
          "actionCode": "CP_SETTLEMENT",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer wants to settle"
        },
        {
          "actionCode": "CP_SETTLEMENT",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer wants to settle"
        },
        {
          "actionCode": "CP_INSPEND",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Insurance claim pending"
        },
        {
          "actionCode": "CP_INSPEND",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Insurance claim pending"
        },
        {
          "actionCode": "CP_INSREJ",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Insurance claim rejected"
        },
        {
          "actionCode": "CP_INSREJ",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Insurance claim rejected"
        },
        {
          "actionCode": "CP_FINANISS",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Job loss/Drop in income/Business loss"
        },
        {
          "actionCode": "CP_FINANISS",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Job loss/Drop in income/Business loss"
        },
        {
          "actionCode": "CP_MEDEMER",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Medical emergency in family"
        },
        {
          "actionCode": "CP_MEDEMER",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Medical emergency in family"
        },
        {
          "actionCode": "CP_ACCIDENT",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle accident"
        },
        {
          "actionCode": "CP_ACCIDENT",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle accident"
        },
        {
          "actionCode": "CP_SEIZED",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle seized by government authority"
        },
        {
          "actionCode": "CP_SEIZED",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle seized by government authority"
        },
        {
          "actionCode": "CP_THEFT",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle theft/stolen"
        },
        {
          "actionCode": "CP_THEFT",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle theft/stolen"
        },
        {
          "actionCode": "CP_WCISSUE",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Working capital issue"
        },
        {
          "actionCode": "CP_WCISSUE",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Working capital issue"
        }
      ]
    },
    {
      "name": "Will not pay",
      "actionCode": "",
      "subDisposition": [
        {
          "actionCode": "WNP_AWAITINGPAY",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Awaiting payment from principal"
        },
        {
          "actionCode": "WNP_AWAITINGPAY",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Awaiting payment from principal"
        },
        {
          "actionCode": "WNP_CROPLOSS",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Crop loss/Harvest loss"
        },
        {
          "actionCode": "WNP_CROPLOSS",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Crop loss/Harvest loss"
        },
        {
          "actionCode": "WNP_ILLNESS",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 15,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer critically ill"
        },
        {
          "actionCode": "WNP_ILLNESS",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 15,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer critically ill"
        },
        {
          "actionCode": "WNP_SUBLEASE",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer has sub leased the vehicle"
        },
        {
          "actionCode": "WNP_SUBLEASE",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer has sub leased the vehicle"
        },
        {
          "actionCode": "WNP_JAILED",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer in Jail"
        },
        {
          "actionCode": "WNP_JAILED",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer in Jail"
        },
        {
          "actionCode": "WNP_SETTLEMENT",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer wants to settle"
        },
        {
          "actionCode": "WNP_SETTLEMENT",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Customer wants to settle"
        },
        {
          "actionCode": "WNP_DEALERDISP",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Dispute with Dealer/OEM"
        },
        {
          "actionCode": "WNP_DEALERDISP",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Dispute with Dealer/OEM"
        },
        {
          "actionCode": "WNP_DEALERMMFSL",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Dispute with MMFSL"
        },
        {
          "actionCode": "WNP_DEALERMMFSL",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Dispute with MMFSL"
        },
        {
          "actionCode": "WNP_INSPEND",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Insurance claim pending"
        },
        {
          "actionCode": "WNP_INSPEND",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Insurance claim pending"
        },
        {
          "actionCode": "WNP_INSREJ",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Insurance claim rejected"
        },
        {
          "actionCode": "WNP_INSREJ",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Insurance claim rejected"
        },
        {
          "actionCode": "WNP_FINANISS",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Job loss/Drop in Income/Business loss"
        },
        {
          "actionCode": "WNP_FINANISS",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Job loss/Drop in Income/Business loss"
        },
        {
          "actionCode": "WNP_POLITICAL",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Politically exposed profiles"
        },
        {
          "actionCode": "WNP_POLITICAL",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Politically exposed profiles"
        },
        {
          "actionCode": "WNP_INIREPO",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Start early repossession"
        },
        {
          "actionCode": "WNP_INIREPO",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Start early repossession"
        },
        {
          "actionCode": "WNP_INILEGAL",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Take legal action"
        },
        {
          "actionCode": "WNP_INILEGAL",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Take legal action"
        },
        {
          "actionCode": "WNP_ACCIDENT",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle accident"
        },
        {
          "actionCode": "WNP_ACCIDENT",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle accident"
        },
        {
          "actionCode": "WNP_SEIZED",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle seized by government authority"
        },
        {
          "actionCode": "WNP_SEIZED",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle seized by government authority"
        },
        {
          "actionCode": "WNP_THEFT",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle theft/Stolen"
        },
        {
          "actionCode": "WNP_THEFT",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Vehicle theft/Stolen"
        },
        {
          "actionCode": "WNP_WCISSUE",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Working capital issue"
        },
        {
          "actionCode": "WNP_WCISSUE",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 7,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Working capital issue"
        }
      ]
    },
    {
      "name": "Customer Non Contactable",
      "actionCode": "",
      "subDisposition": [
        {
          "actionCode": "CNC_NT_ANS_CAS",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer not answering call"
        },
        {
          "actionCode": "CNC_MOB_SW_OFF",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Mobile switched off"
        },
        {
          "actionCode": "CNC_WRONG_NO",
          "contactMode": "Call",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Wrong contact number"
        },
        {
          "actionCode": "CNC_ADDR_NT_FND",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Address not found"
        },
        {
          "actionCode": "CNC_CNT_VNT",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer and Vehicle not traceable"
        },
        {
          "actionCode": "CNC_NOT_AVL_ADDR",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer is not available at address"
        },
        {
          "actionCode": "CNC_OUT_STN",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer is out of station"
        },
        {
          "actionCode": "CNC_CNT_VEH_AVL",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer not traceable and vehicle traceable"
        },
        {
          "actionCode": "CNC_CUST_SHIFTED",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Customer shifted"
        },
        {
          "actionCode": "CNC_DOOR_LOCKED",
          "contactMode": "Visit",
          "enableSupervisorFlag": true,
          "autoFollowupDays": 3,
          "autoFollowupUnpaid": true,
          "autoFollowupMonthEnd": true,
          "name": "Door locked"
        }
      ]
    },
    {
      "name": "Send payment link",
      "actionCode": "",
      "subDisposition": [
        {
          "actionCode": "PAYLINK_QUICKPAY",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 1,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Quick pay"
        },
        {
          "actionCode": "PAYLINK_QUICKPAY",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 1,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Quick pay"
        }
      ]
    },
    {
      "name": "Collect payment",
      "actionCode": "",
      "subDisposition": [
        {
          "actionCode": "COLLPAY_CASH",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Cash"
        },
        {
          "actionCode": "COLLPAY_CHEQUE",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Cheque"
        },
        {
          "actionCode": "COLLPAY_DD",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "DD"
        },
        {
          "actionCode": "COLLPAY_QR",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Dynamic QR"
        }
      ]
    },
    {
      "name": "Payment done by customer",
      "actionCode": "PAYMENTDONE_BR",
      "subDisposition": [
        {
          "actionCode": "",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Branch"
        },
        {
          "actionCode": "",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Branch"
        },
        {
          "actionCode": "",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Third party aggregator"
        },
        {
          "actionCode": "",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Third party aggregator"
        },
        {
          "actionCode": "",
          "contactMode": "Visit",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Quick pay"
        },
        {
          "actionCode": "",
          "contactMode": "Call",
          "enableSupervisorFlag": false,
          "autoFollowupDays": 0,
          "autoFollowupUnpaid": false,
          "autoFollowupMonthEnd": false,
          "name": "Quick pay"
        }
      ]
    }
  ]
}
   ''');

final customerTraceableDetailsSuccessResponse = json.decode('''{
  "status": "success",
  "data": "CNC-NON-TRACEABLE-VIEW"
}
''');

final supervisorVisitSuccessResponse = json.decode('''{
  "status": "success",
  "data": "ENABLE_SR_FLAG"
}
''');

final totalConsumedLimitSuccessResponse = json.decode('''{
  "status": "success",
  "data": {
    "totalConsumedLimit": 0
  }
}
''');

final unDepositedPaymentSuccessResponse = json.decode('''{
  "status": "success",
  "data": {
    "unDepositedPaymentsList": [
      {
        "hpaNo": "5410777",
        "handOverStatus": "CREATED",
        "batchStatus": "UNBATCHED",
        "receiptDate": "2024-01-02",
        "receiptAmount": 2000,
        "receiptNo": "70000089151",
        "paymentMode": "CASH",
        "totalAmount": 10000
      },
      {
        "hpaNo": "5354540",
        "handOverStatus": "CREATED",
        "batchStatus": "UNBATCHED",
        "receiptDate": "2024-01-05",
        "receiptAmount": 2000,
        "receiptNo": "70000089151",
        "paymentMode": "DD",
        "totalAmount": 20000
      }
    ]
  }
}
''');

class MockRecordPtpApi extends Mock implements RecordPtpApi {
  @override
  Future<HttpResponse<RecordPtpIdempotentIdResponseModel>>
      createRecordPtpUniqueIdempotentId({required String? requestType}) {
    return Future.value(idempotentIdSuccessResponse);
  }

  @override
  Future<CustomerTraceableResponseModel> getCustomerTraceableDetails(
      {required String? hpaNumber,
      required String? dispositionType,
      required String? contactMode}) {
    CustomerTraceableResponseModel responseModel =
        CustomerTraceableResponseModel.fromJson(
            customerTraceableDetailsSuccessResponse);
    return Future.value(responseModel);
  }

  @override
  Future<SuperVisorVisitResponseModel> getSuperVisorVisitDetails(
      {required String? hpaNumber}) {
    SuperVisorVisitResponseModel responseModel =
        SuperVisorVisitResponseModel.fromJson(supervisorVisitSuccessResponse);
    return Future.value(responseModel);
  }

  @override
  Future<HttpResponse<RecordPtpResponseModel>> recordPtp(
      {required int idempotencyId,
      required Map<String, dynamic> requestValues}) {
    return Future.value(recordPtpSuccessResponse);
  }

  @override
  Future<HttpResponse<MediaUploadResponseModel>> uploadMediaFilesToS3(
      {required Map<String, dynamic> requestValues}) {
    return Future.value(mediaUploadSuccessResponse);
  }

  @override
  Future<ConsumedLimitResponseModel> getConsumedLimit(
      {required String clusterId,
      required String receiptDate,
      String? amount}) {
    ConsumedLimitResponseModel responseModel =
        ConsumedLimitResponseModel.fromJson(totalConsumedLimitSuccessResponse);
    return Future.value(responseModel);
  }
}

class MockRecordPtpFailureApi extends Mock implements RecordPtpApi {
  @override
  Future<HttpResponse<RecordPtpIdempotentIdResponseModel>>
      createRecordPtpUniqueIdempotentId({required String? requestType}) {
    return Future.value(idempotentIdFailureResponse);
  }

  @override
  Future<CustomerTraceableResponseModel> getCustomerTraceableDetails(
      {required String? hpaNumber,
      required String? dispositionType,
      required String? contactMode}) {
    // TODO: implement getCustomerTraceableDetails
    throw UnimplementedError();
  }

  @override
  Future<SuperVisorVisitResponseModel> getSuperVisorVisitDetails(
      {required String? hpaNumber}) {
    // TODO: implement getSuperVisorVisitDetails
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<RecordPtpResponseModel>> recordPtp(
      {required int idempotencyId,
      required Map<String, dynamic> requestValues}) {
    return Future.value(recordPtpFailureResponse);
  }

  @override
  Future<HttpResponse<MediaUploadResponseModel>> uploadMediaFilesToS3(
      {required Map<String, dynamic> requestValues}) {
    return Future.value(mediaUploadResponseFailure);
  }
}

class MockPTPMOMMasterDataApi extends Mock implements PTPMOMMasterDataApi {
  @override
  Future<PTPMOMConfigCollectionsDataResp> fetchPtpMomCollectionsData() {
    // TODO: implement fetchPtpMomCollectionsData
    throw UnimplementedError();
  }

  @override
  Future<PTPMOMMasterDataOfflineResp> fetchPtpMomMasterData() {
    return Future.value(PTPMOMMasterDataOfflineResp.fromJson(
        dispositionMasterDataSuccessResponse));
  }
}

class MockRecordPtpScreenActions extends Mock
    implements RecordPtpScreenActions {
  @override
  Future<void> viewSOANavigation(
      {required BuildContext context,
      required String hpaNumber,
      required String userID}) async {
    collectionGlobalNavigatorKey.currentState?.push(viewSOAScreenNavigator);
  }

  @override
  Future<void> paymentLinkANavigation(RecordPtpEntity recordPtpEntity) async {
    collectionGlobalNavigatorKey.currentState?.push(sendPaymentLinkNavigator);
  }

  @override
  Future<void> collectPaymentNavigation(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState?.push(collectPaymentNavigator);
  }
}

class MockUnDepositedPayments implements UnDepositedPaymentsApi {
  @override
  Future<UnDepositedPaymentsResponseModel> getUnDepositedPayments() async {
    UnDepositedPaymentsResponseModel responseModel =
        UnDepositedPaymentsResponseModel.fromJson(
            unDepositedPaymentSuccessResponse);
    return Future.value(responseModel);
  }
}

UnDepositedPaymentsResponseModel getUnDepositedPaymentsResponseModel() {
  UnDepositedPaymentsResponseModel unDepositedPaymentsResponseModel =
      UnDepositedPaymentsResponseModel(
    status: "success",
    data: UnDepositedPaymentsResponseData(
      unDepositedPaymentsList: [
        UnDepositedPayment(
            hpaNo: "5410777",
            handOverStatus: "CREATED",
            batchStatus: "UNBATCHED",
            receiptDate: "2024-01-02",
            receiptAmount: 2000,
            receiptNo: "70000089151",
            paymentMode: "CASH",
            totalAmount: 10000),
        UnDepositedPayment(
            hpaNo: "5354540",
            handOverStatus: "CREATED",
            batchStatus: "UNBATCHED",
            receiptDate: "2024-01-05",
            receiptAmount: 2000,
            receiptNo: "70000089151",
            paymentMode: "DD",
            totalAmount: 20000),
      ],
    ),
  );
  return unDepositedPaymentsResponseModel;
}

class MockUnDepositedPaymentsDB extends Mock
    implements UnDepositedPaymentsDbDataSource {
  @override
  bool saveUnDepositedPayments(
      List<UnDepositedPaymentsDB> unDepositedPayments) {
    return true;
  }
}

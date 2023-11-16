import "package:equatable/equatable.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/hpa_number_search_enity.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../account_details/domain/entities/account_details_entity.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";

enum PtpMomWhichForm {
  promiseToPayCall,
  promiseToPayWalkInBranchCall,
  followupCall,
  promiseToPayVisit,
  promiseToPayWalkInBranchVisit,
  followupVisit,
}

class RecordPtpMomEntity with EquatableMixin {
  HpaNumberSearchEntity? accountDetailsEntity;

  List<String> modeOfContact = [];
  String? selectModeOfContact;

  List<PersonContactedDataOfflineModelEntity> personContactedEntities = [];
  PersonContactedDataOfflineModelEntity? selectPersonContactedEntity;

  List<DispositionDataOfflineModelEntity> dispositionEntities = [];
  DispositionDataOfflineModelEntity? selectDispositionEntity;

  List<SubDispositionDataOfflineModelEntity> subDispositionEntities = [];
  SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;

  double? amount;
  DateTime? date;
  String? time;

  List<PersonContactedDataOfflineModelEntity> vehicleWithEntities = [];
  PersonContactedDataOfflineModelEntity? selectVehicleWithEntity;

  List<ContactAddressEntity> addressEntities = [];
  ContactAddressEntity? selectAddressEntity;

  List<ContactNumberEntity> contactEntities = [];
  ContactNumberEntity? selectContactEntity;

  String? comments;

  bool haveYouSeenVehicle = false;
  List<String> haveYouSeenVehicleOptions = [];
  String? selectedVehicleSeenOption;

  @override
  List<Object?> get props => [
        accountDetailsEntity,
        modeOfContact,
        selectModeOfContact,
        personContactedEntities,
        selectPersonContactedEntity,
        dispositionEntities,
        selectDispositionEntity,
        amount,
        date,
        time,
        vehicleWithEntities,
        selectVehicleWithEntity,
        addressEntities,
        selectAddressEntity,
        contactEntities,
        selectContactEntity,
        comments,
        haveYouSeenVehicleOptions,
        selectedVehicleSeenOption,
        subDispositionEntities,
        selectSubDispositionEntity,
      ];

  PtpMomWhichForm? whichFormCase() {
    if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPay) {
      return PtpMomWhichForm.promiseToPayCall;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPayBranch) {
      return PtpMomWhichForm.promiseToPayWalkInBranchCall;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kFollowUp) {
      return PtpMomWhichForm.followupCall;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPay) {
      return PtpMomWhichForm.promiseToPayVisit;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPayBranch) {
      return PtpMomWhichForm.promiseToPayWalkInBranchVisit;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kFollowUp) {
      return PtpMomWhichForm.followupVisit;
    }
    return null;
  }
}

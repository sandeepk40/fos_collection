import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/domain/repositories/account_details_repository.dart";
import "package:fos_collection/network/network_client.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../account_details/domain/entities/address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";

part 'record_ptp_mom_event.dart';

part 'record_ptp_mom_state.dart';

class RecordPtpMomBloc extends Bloc<RecordPtpMomEvent, RecordPtpMomState> {
  late AccountDetailsRepository accountDetailsRepository;

  AccountDetailsEntity? accountDetailsEntity;
  List<AddressEntity> listRecordPtpAddressEntity = [];
  AddressEntity? selectAddressEntity;
  List<ContactNumberEntity> listContacts = [];
  ContactNumberEntity? selectContactEntity;

  RecordPtpMomBloc({AccountDetailsRepository? accountDetailsRepo,AccountDetailsEntity? accountDetailsEntityObj})
      : super(RecordPtpMomInitial()) {
    accountDetailsEntity = accountDetailsEntityObj;
    accountDetailsRepository = accountDetailsRepo ??
        AccountDetailsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    on<OnSearchIconTapEvent>(_getAccountDetails);
    on<PtpMomFieldChangeEvent>(_getFields);
  }

  FutureOr<void> _getAccountDetails(
      OnSearchIconTapEvent event, Emitter<RecordPtpMomState> emit) async {
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel: event.accountDetailsRequestModel);
    if (result is Success<AccountDetailsEntity>) {
      handleAccountDetailsSuccess(emit, result.data);
    } else if (result is Fail) {
      handleAccountDetailsFailure(emit, result as Fail);
    }
  }

  void handleAccountDetailsFailure(
      Emitter<RecordPtpMomState> emit, Fail failure) {
    emit(RecordPtpAccountDetailsFailedState(failure.errorMessage ?? ""));
  }

  void handleAccountDetailsSuccess(
      Emitter<RecordPtpMomState> emit, AccountDetailsEntity accEntity) {
    AccountDetailsEntity entity = accEntity;
    var customerDetailsEntity = entity.customerDetailsEntity;
    customerDetailsEntity = customerDetailsEntity?.copyWith(
        contactActionItemModelList: customerDetailsEntity.getContactActionItems(
            isOffline: entity.isOffline ?? false));
    entity = entity.copyWith(
        customerDetailsEntity: customerDetailsEntity,
        accordionsEntity: entity.getAccordions(),
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs());
    accountDetailsEntity = entity;
    emit(PtpMomFieldChangeState(
      accountDetailsEntity: accountDetailsEntity,
      addresses: getAddressList(),
      contacts: getContactsList(),
    ));
  }

  FutureOr<void> _getFields(
      PtpMomFieldChangeEvent event, Emitter<RecordPtpMomState> emit) async {

    if (event.selectField == PtpMomFieldSelect.address) {
      selectAddressEntity = event?.addressEntity;
    }
    if (event.selectField == PtpMomFieldSelect.contact) {
      selectContactEntity = event?.contactEntity;
    }

    emit(PtpMomFieldChangeState(
      accountDetailsEntity: accountDetailsEntity,
      addresses: getAddressList(),
      selectedAddress: selectAddressEntity,
      contacts: getContactsList(),
      selectedContact: selectContactEntity,
    ));
  }

  // Samples

  List<AddressEntity> getAddressList() {
    if (listRecordPtpAddressEntity.isEmpty) {
      AddressEntity recordPtpMomAddressEntity;
      recordPtpMomAddressEntity = AddressEntity();
      recordPtpMomAddressEntity.type = "Permanent address";
      recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
      recordPtpMomAddressEntity.addressLine2 =
          "S.K Marg,Palghar, Maharashtra 401404";
      // recordPtpMomAddressEntity.isSelected = true;
      // recordPtpMomAddressEntity.isAddressValid = true;
      listRecordPtpAddressEntity.add(recordPtpMomAddressEntity);

      recordPtpMomAddressEntity = AddressEntity();
      recordPtpMomAddressEntity.type = "Current address";
      recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
      recordPtpMomAddressEntity.addressLine2 =
          "S.K Marg,Palghar, Maharashtra 401404";
      // recordPtpMomAddressEntity.isSelected = false;
      // recordPtpMomAddressEntity.isAddressValid = true;
      listRecordPtpAddressEntity.add(recordPtpMomAddressEntity);

      recordPtpMomAddressEntity = AddressEntity();
      recordPtpMomAddressEntity.type = "Office address";
      recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
      recordPtpMomAddressEntity.addressLine2 =
          "S.K Marg,Palghar, Maharashtra 401404";
      // recordPtpMomAddressEntity.isSelected = false;
      // recordPtpMomAddressEntity.isAddressValid = false;
      // recordPtpMomAddressEntity.showOptionMenu = true;
      listRecordPtpAddressEntity.add(recordPtpMomAddressEntity);

      recordPtpMomAddressEntity = AddressEntity();
      recordPtpMomAddressEntity.type = "Permanent address";
      recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
      recordPtpMomAddressEntity.addressLine2 =
          "S.K Marg,Palghar, Maharashtra 401404";
      // recordPtpMomAddressEntity.isSelected = false;
      // recordPtpMomAddressEntity.isAddressValid = true;
      listRecordPtpAddressEntity.add(recordPtpMomAddressEntity);
    }
    return listRecordPtpAddressEntity;
  }

  List<ContactNumberEntity> getContactsList() {
    if (listContacts.isEmpty) {
      ContactNumberEntity contactEntity;
      contactEntity = ContactNumberEntity();
      contactEntity.type = "Mobile number";
      contactEntity.phoneNumber = "9769576841";
      // contactEntity.isSelected = false;
      // contactEntity.isNumberValid = true;
      listContacts.add(contactEntity);

      contactEntity = ContactNumberEntity();
      contactEntity.type = "Alternate mobile no.";
      contactEntity.phoneNumber = "9769576841";
      // contactEntity.isSelected = false;
      // contactEntity.isNumberValid = true;
      listContacts.add(contactEntity);

      contactEntity = ContactNumberEntity();
      contactEntity.type = "Office landline";
      contactEntity.phoneNumber = "9769576841";
      // contactEntity.isSelected = false;
      // contactEntity.isNumberValid = false;
      listContacts.add(contactEntity);
    }
    return listContacts;
  }
}

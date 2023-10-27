import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/core/error/failures.dart';
import 'package:fos_collection/features/account_details/domain/entities/accordion_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/customer_details_entity.dart';
import 'package:meta/meta.dart';

part 'account_details_event.dart';
part 'account_details_state.dart';

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsState> {
  late AccountDetailsEntity accountDetailsEntity;

  AccountDetailsBloc() : super(AccountDetailsInitialState()) {
    on<GetAccountDetailsEvent>(_getAccountDetails);
    on<AccountAccordionExpandEvent>(_onExpansionChanged);
  }

  FutureOr<void> _getAccountDetails(
      GetAccountDetailsEvent event, Emitter<AccountDetailsState> emit) async {
    emit(AccountDetailsInitialState());
    //TODO: needs to Api call to get the account details
    accountDetailsEntity = AccountDetailsEntity(
        customerDetailsEntity: CustomerDetailsEntity(
            photo: '',
            firstName: 'Ashvinee',
            lastName: 'Sasamkar',
            clusterId: '12345'),
        borrowerDetailsEntity: BorrowerDetailsEntity(
            borrowerTitle: 'Basic Profile',
            entityType: 'Individual',
            permanentAddress: Address(
                addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
                addressLine2: 'S.K Marg',
                city: 'Palghar',
                state: 'Maharastra'),
            officeAddress: Address(
                addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
                addressLine2: 'S.K Marg',
                city: 'Palghar',
                state: 'Maharastra'),
            currentAddress: Address(
                addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
                addressLine2: 'S.K Marg',
                city: 'Palghar',
                state: 'Maharastra'),
            mobileNumber: 'xxxxxxxxxx',
            altMobileNumber: 'xxxxxxxxxx',
            firstName: 'Ashvinee',
            lastName: 'Sasamkar',
            clusterId: '12345',
            segment: 'Salaried',
            segmentSubType: 'Government',
            entityName: '',
            fatherName: '',
            constitution: '',
            middleName: '',
            officePhoneNo: 'xxxxxxxxxx',
            representativeDesignation: '',
            representativeEmailId: '',
            representativeMobileNo: '',
            representativeName: '',
            businessAddress: Address(
                addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
                addressLine2: 'S.K Marg',
                city: 'Palghar',
                state: 'Maharastra'),
            registeredAddress: Address(
                addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
                addressLine2: 'S.K Marg',
                city: 'Palghar',
                state: 'Maharastra')));
    accountDetailsEntity.copyWith(
        coBorrowerEntity: accountDetailsEntity.getCoBorrowerListEntity(),
        guarantorEntity: accountDetailsEntity.getGuarantorListEntity(),
        accordionsEntity: accountDetailsEntity.getAccordions(),
        borrowerCoBorrowerTabs:
            accountDetailsEntity.getBorrowerCoBorrowerTabs());

    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity));
  }

  void _onExpansionChanged(
      AccountAccordionExpandEvent event, Emitter<AccountDetailsState> emit) {
    List<AccordionEntity> accordions = [];
    accordions.addAll(accountDetailsEntity.accordionsEntity ?? []);
    accordions[event.accordionIndex].isExpanded = event.isExpanded;
    accountDetailsEntity =
        accountDetailsEntity.copyWith(accordionsEntity: accordions);
    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity));
  }
}

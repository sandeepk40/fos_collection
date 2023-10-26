import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/core/error/failures.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/customer_details_entity.dart';
import 'package:meta/meta.dart';

part 'account_details_event.dart';
part 'account_details_state.dart';

class AccountDetailsBloc
    extends Bloc<AccountDetailsEvent, AccountDetailsState> {
  late AccountDetailsEntity accountDetailsEntity;

  AccountDetailsBloc() : super(AccountDetailsInitialState()) {
    on<GetAccountDetailsEvent>(_getAccountDetails);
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
          clusterId: "12345"),
    );
    emit(AccountDetailsCompletedState(
        accountDetailsEntity: accountDetailsEntity));
  }
}

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../domain/entities/add_address_enums.dart";
import "../bloc/add_address_bloc.dart";

class AddAddressScreenActions {
  AddAddressScreenActions();

  Future<void> onBackButtonTap() async {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> openRaiseTicketScreen() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> updatePinCodeEvent({required String pinCode, required BuildContext context,
      required bool isPinCodeSelect, required bool isPincodeError}) async {
    BlocProvider.of<AddAddressBloc>(context).add(
      UpdatePinCodeEvent(
          pinCode: pinCode,
          isPinCodeSelected: isPinCodeSelect,
          pinCodeError: isPincodeError),
    );
  }

  Future<void> updateFieldValueEvent(String value, BuildContext context,
      AddAddressFields addAddressFields) async {
    BlocProvider.of<AddAddressBloc>(context).add(
      UpdateFieldDataEvent(addAddressFields: addAddressFields, value: value),
    );
  }
}

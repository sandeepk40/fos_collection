import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";

import "../../domain/entities/select_bank_account_entity.dart";

part "mandate_rectification_event.dart";

part "mandate_rectification_state.dart";

class MandateRectificationBloc
    extends Bloc<MandateRectificationEvent, MandateRectificationState> {
  MandateRectificationBloc() : super(MandateRectificationState()) {
    on<MandateRectificationInitialEvent>(_getBankAccountsList);
  }

  Future<void> _getBankAccountsList(MandateRectificationInitialEvent event,
      Emitter<MandateRectificationState> emit) async {
    emit(state.copyWith(
        bankAccountListEntity: SelectBankAccountListEntity(accountList: [
      SelectBankAccountEntity(
          customerType: "Co-borrower",
          ifscCode: "HDFC67543",
          bankName: "SBI",
          accountNumber: "1234567890123457",
          accountHolderName: "Bala",
          accountType: "Current",
          isRegistered: true,
          accountStatus: "Rejected",
          nameMatchedPercent: "",
          bankAccountDetailsId: 0,
          updatedAtContract: true)
    ])));
  }
}

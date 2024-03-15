import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../core/entity/contact_number_entity.dart";
import "../../../common/master_config.dart";
import "../../nach_constants.dart";
import "ach_mandate_event.dart";
import "ach_mandate_state.dart";

class ACHMandateBloc extends Bloc<ACHMandateEvent, ACHMandateState> {
  List<String> achMandateList = [
    NACHConstants.kEMandate,
    NACHConstants.kENach,
    NACHConstants.kScanNach,
    NACHConstants.kUpi
  ];
  List<ContactNumberEntity>? listContactNumber;

  ACHMandateBloc() : super(ACHMandateState(status: ACHMandateStatus.initial)) {
    on<ACHMandateInitialEvent>(_getAchMandateList);
    on<SelectACHValueEvent>(_getSelectedAchValue);
    on<SelectACHContactEvent>(_getSelectedAchContactValue);
  }

  Future<void> _getAchMandateList(
      ACHMandateInitialEvent event, Emitter<ACHMandateState> emit) async {
    emit(state.copyWith(status: ACHMandateStatus.loading));
    listContactNumber = event.listContactNumber;
    emit(state.copyWith(
        achMandateList: achMandateList,
        isUPIValid: (event.installmentAmount ?? 0.0) <
                MasterConfig.dataConfig.installmentAmountLimit
            ? true
            : false,
        status: ACHMandateStatus.success));
  }

  Future<void> _getSelectedAchValue(
      SelectACHValueEvent event, Emitter<ACHMandateState> emit) async {
    emit(state.copyWith(
        selectedContactNumber: event.selectedAchValue == NACHConstants.kScanNach
            ? ""
            : state.selectedContactNumber,
        selectedAchValue: event.selectedAchValue,
        achMandateList: state.achMandateList));
  }

  Future<void> _getSelectedAchContactValue(
      SelectACHContactEvent event, Emitter<ACHMandateState> emit) async {
    emit(state.copyWith(
        selectedContactNumber:
            _getSelectedContactText(event.selectContactIndex!),
        achMandateList: state.achMandateList));
  }

  String _getSelectedContactText(int selectedIndex) {
    return (selectedIndex != -1
            ? (listContactNumber?[selectedIndex].phoneNumber)
            : "") ??
        "";
  }
}

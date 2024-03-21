import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/entity/contact_number_entity.dart";
import "../../../common/master_config.dart";
import "../../data/repository_impl/ach_mandate_repository_impl.dart";
import "../../domain/entities/emandate_entity.dart";
import "../../domain/repository/ach_mandatory_repository.dart";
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
  late AchMandatoryRepository mandatoryRepository;

  ACHMandateBloc({AchMandatoryRepository? mandatoryRepository})
      : super(ACHMandateState(status: ACHMandateStatus.initial)) {
    this.mandatoryRepository = mandatoryRepository ??
        AchMandateRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    on<ACHMandateInitialEvent>(_getAchMandateList);
    on<SelectACHValueEvent>(_getSelectedAchValue);
    on<SelectACHContactEvent>(_getSelectedAchContactValue);
    on<ACHProceedButtonEvent>(_getEMandateStatusValue);
  }

  void handleFailure(
      Emitter<ACHMandateState> emit, Fail failure, ACHMandateStatus status) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "", status: status));
  }

  Future<void> _getEMandateStatusValue(
      ACHProceedButtonEvent event, Emitter<ACHMandateState> emit) async {
    emit(state.copyWith(status: ACHMandateStatus.loading));
    final Result<EMandateEntity> result =
        await mandatoryRepository.getEMandateStatus(state.selectedContactNumber);
    if (result is Success<EMandateEntity>) {
      emit(state.copyWith(
          eMandateStatus: result.data.eMandateStatus,
          status: ACHMandateStatus.eMandateSuccess));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail, ACHMandateStatus.eMandateFailure);
    }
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

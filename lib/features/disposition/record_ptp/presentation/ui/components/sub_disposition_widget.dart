import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../../../common/ptp_disposition_constants.dart";
import "../../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class SubDispositionWidget extends StatelessWidget {
  const SubDispositionWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return DropdownWidget(
      dropdownItems: _getSubDispositionList(),
      selectedItem: state.selectSubDispositionEntity?.name ?? "",
      labelText: kSubDisposition,
      jsonKey: "FC_SubDisposition",
      isEditable: (state.selectDispositionEntity?.name == kSendPaymentLink)
          ? false
          : true,
      isRemoveFloatingOverlay: true,
      helperText: (state.selectSubDispositionEntity?.name == kCash &&
              (state.allocatedAccountEntity?.currentDemand ?? 0) >=
                  DispositionConfig.kDailyCashCollectionLimit)
          ? DispositionConfig.kDailyCashLimitErrorMessage
          : "",
      isError: (state.selectSubDispositionEntity?.name == kCash &&
              (state.allocatedAccountEntity?.currentDemand ?? 0) >=
                  DispositionConfig.kDailyCashCollectionLimit)
          ? true
          : false,
      onDropDownSelection: (String? selection) {
        SubDispositionDataOfflineModelEntity? selectedValue;
        try {
          selectedValue = state.subDispositionEntities
              .firstWhere((element) => element.name == selection);
        } catch (_) {}
        context.read<RecordPtpBloc>().add(
              RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.subDisposition,
                selectSubDispositionEntity: selectedValue,
              ),
            );
      },
      isMandatory: true,
    );
  }

  List<String> _getSubDispositionList() {
    List<SubDispositionDataOfflineModelEntity> subDispositionList = state
        .dispositionEntities
        .where((element) => element.name == state.selectDispositionEntity?.name)
        .map((e) => e.subDispositionDataEntity)
        .expand((list) => list)
        .toList();
    List<String> nameList = subDispositionList
        .where((element) => element.contactMode == state.selectModeOfContact)
        .map((e) => e.name)
        .toList();
    if ((state.selectDispositionEntity?.name == kWillNotPay ||
            state.selectDispositionEntity?.name == kCanNotPay) &&
        (state.allocatedAccountEntity?.contractStatus == kDL)) {
      nameList.remove(kVehicleSeized);
      nameList.remove(kVehicleTheftStolen);
      nameList.remove(kVehicleAccident);
      nameList.remove(kInsuranceClaimPending);
      nameList.remove(kInsuranceClaimRejected);
      if (state.selectDispositionEntity?.name == kCanNotPay) {
        nameList.remove(kTakeLegalAction);
        nameList.remove(kStartEarlyRepossession);
      }
    }
    if (((state.selectDispositionEntity?.name == kWillNotPay ||
            state.selectDispositionEntity?.name == kCanNotPay) &&
        (state.allocatedAccountEntity?.repoStatus == "R"))) {
      nameList.remove(kTakeLegalAction);
      nameList.remove(kVehicleSeized);
      nameList.remove(kVehicleTheftStolen);
      nameList.remove(kVehicleAccident);
      nameList.remove(kInsuranceClaimPending);
      nameList.remove(kInsuranceClaimRejected);
      if (state.selectDispositionEntity?.name == kWillNotPay) {
        nameList.remove(kStartEarlyRepossession);
      }
    }

    if (state.selectDispositionEntity?.name == kWillNotPay &&
        state.allocatedAccountEntity?.legalInitiated == true) {
      nameList.remove(kTakeLegalAction);
    }

    /*if (state.allocatedAccountEntity?.isCustomerVehicleTracebleStatus == false &&
        state.selectDispositionEntity?.name == kCustomerNonContactble) {
      nameList.remove(kCustomerNotTrackableAndVehicleTraceable);
      nameList.remove(kCustomerAndVehicleNotTraceable);
    }*/
    nameList.sort();
    return nameList;
  }
}

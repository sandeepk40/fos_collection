import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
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
      selectedItem:
          state.recordPtpEntity?.selectSubDispositionEntity?.name ?? "",
      labelText: context.dispositionAndDepositionLocalization.subDispositionText,
      jsonKey: "FC_SubDisposition",
      isEditable: (state.recordPtpEntity?.selectDispositionEntity?.name ==
              kSendPaymentLink)
          ? false
          : true,
      isRemoveFloatingOverlay: true,
      helperText: (state.recordPtpEntity?.selectSubDispositionEntity?.name ==
                  kCash &&
              (state.recordPtpEntity?.allocatedAccountEntity?.currentDemand ??
                      0) >=
                  DispositionConfig.kDailyCashCollectionLimit)
          ? DispositionConfig.kDailyCashLimitErrorMessage
          : "",
      isError: (state.recordPtpEntity?.selectSubDispositionEntity?.name ==
                  kCash &&
              (state.recordPtpEntity?.allocatedAccountEntity?.currentDemand ??
                      0) >=
                  DispositionConfig.kDailyCashCollectionLimit)
          ? true
          : false,
      onDropDownSelection: (String? selection) {
        SubDispositionDataOfflineModelEntity? selectedValue;
        try {
          selectedValue = state.recordPtpEntity?.subDispositionEntities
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
    List<SubDispositionDataOfflineModelEntity>? subDispositionList = state
        .recordPtpEntity?.dispositionEntities
        .where((element) =>
            element.name ==
            state.recordPtpEntity?.selectDispositionEntity?.name)
        .map((e) => e.subDispositionDataEntity)
        .expand((list) => list)
        .toList();
    if (subDispositionList != null) {
      List<String> nameList = subDispositionList
          .where((element) =>
              element.contactMode == state.recordPtpEntity?.selectModeOfContact)
          .map((e) => e.name)
          .toList();
      if ((state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kWillNotPay ||
              state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kCanNotPay) &&
          (state.recordPtpEntity?.allocatedAccountEntity?.contractStatus ==
              kDL)) {
        nameList.remove(kVehicleSeized);
        nameList.remove(kVehicleSeizedAgency);
        nameList.remove(kVehicleTheftStolen);
        nameList.remove(kVehicleAccident);
        nameList.remove(kInsuranceClaimPending);
        nameList.remove(kInsuranceClaimRejected);
        if (state.recordPtpEntity?.selectDispositionEntity?.name ==
            kCanNotPay) {
          nameList.remove(kTakeLegalAction);
          nameList.remove(kStartEarlyRepossession);
        }
      }
      if (((state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kWillNotPay ||
              state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kCanNotPay) &&
          (state.recordPtpEntity?.allocatedAccountEntity?.repoStatus == "R"))) {
        nameList.remove(kTakeLegalAction);
        nameList.remove(kVehicleSeized);
        nameList.remove(kVehicleSeizedAgency);
        nameList.remove(kVehicleTheftStolen);
        nameList.remove(kVehicleAccident);
        nameList.remove(kInsuranceClaimPending);
        nameList.remove(kInsuranceClaimRejected);
        if (state.recordPtpEntity?.selectDispositionEntity?.name ==
            kWillNotPay) {
          nameList.remove(kStartEarlyRepossession);
        }
      }

      if (state.recordPtpEntity?.selectDispositionEntity?.name == kWillNotPay &&
          state.recordPtpEntity?.allocatedAccountEntity?.legalInitiated ==
              true) {
        nameList.remove(kTakeLegalAction);
      }

      if (state.recordPtpEntity?.customerTraceableStatusTypes ==
              CustomerTraceableStatusTypes.customerTraceable &&
          state.recordPtpEntity?.selectDispositionEntity?.name ==
              kCustomerNonContactble) {
        nameList.remove(kCustomerNotTrackableAndVehicleTraceable);
        nameList.remove(kCustomerNotTraceableAndVehicleTraceable);
        nameList.remove(kCustomerAndVehicleNotTraceable);
      }
      nameList.sort();
      return nameList;
    }
    return [];
  }
}

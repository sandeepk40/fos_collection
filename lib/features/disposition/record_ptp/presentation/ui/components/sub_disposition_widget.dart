import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/drop_down/drop_down_menu_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../common/user/user_info_imports.dart";
import "../../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../../disposition_widget_keys.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class SubDispositionWidget extends StatelessWidget {
  const SubDispositionWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding20),
      child: DropdownMenuWidget(
          key: RecordPTPWidgetKeys.subDispositionWidgetKey,
          hintText: "Sub-Disposition",
          isMandatory: true,
          enable: (state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kSendPaymentLink)
              ? false
              : true,
          selectedItem:
              state.recordPtpEntity?.selectSubDispositionEntity?.name ?? "",
          errorIcon: FOSIcons.error_icon,
          hasError: (state.recordPtpEntity?.selectSubDispositionEntity?.name ==
                          kCash &&
                      state.recordPtpEntity?.consumedLimitType !=
                          ConsumedLimitType.withInLimit) ||
                  (state.recordPtpEntity?.selectDispositionEntity?.name ==
                          kCollectPayment &&
                      state.recordPtpEntity?.allocatedAccountEntity
                              ?.isRepaymentAboveTwoLakh ==
                          true)
              ? true
              : false,
          errorText: _getSubDispositionErrorMessage(context),
          dropdownItems: _getSubDispositionList(),
          width: CommonUtils.getDropDownWidth(context),
          onSelected: (String value) {
            SubDispositionDataOfflineModelEntity? selectedValue = state
                .recordPtpEntity?.subDispositionEntities
                .firstWhere((element) => element.name == value);
            context.read<RecordPtpBloc>().add(
                  RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.subDisposition,
                    selectSubDispositionEntity: selectedValue,
                  ),
                );
          }),
    );
  }

  String _getSubDispositionErrorMessage(BuildContext context) {
    if (state.recordPtpEntity?.allocatedAccountEntity
                ?.isRepaymentAboveTwoLakh ==
            true &&
        state.recordPtpEntity?.selectDispositionEntity?.name ==
            kCollectPayment) {
      return context
          .dispositionAndDepositionLocalization.cashPaymentModeNotAllowed;
    }
    if (state.recordPtpEntity?.selectSubDispositionEntity?.name == kCash &&
        state.recordPtpEntity?.consumedLimitType !=
            ConsumedLimitType.withInLimit) {
      return state.recordPtpEntity?.consumedLimitType ==
              ConsumedLimitType.exceedLimit
          ? context.dispositionAndDepositionLocalization.consumedLimitErrorText
          : context
              .dispositionAndDepositionLocalization.consumedLimitAPIFailureText;
    }
    return kRequiredFieldMsg;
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
          if(state.recordPtpEntity?.isUserResigned??false){
            nameList.remove(kCash);
            nameList.remove(kDD);
            nameList.remove(kCheque);
          }
      if (state.userInfoEntity?.userType == UserType.ldl ||
          state.userInfoEntity?.userType == UserType.lgl ||
          (state.recordPtpEntity?.isAccountDisposalLoss ?? false)) {
        nameList.remove(kCash);
        nameList.remove(kDynamicQR);
      }
      if (state.recordPtpEntity?.allocatedAccountEntity
              ?.isRepaymentAboveTwoLakh ==
          true) {
        nameList.remove(kCash);
      }
      if ((state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kWillNotPay ||
              state.recordPtpEntity?.selectDispositionEntity?.name ==
                  kCanNotPay) &&
          (state.recordPtpEntity?.allocatedAccountEntity?.contractStatus ==
              kDL)) {
        nameList.remove(kVehicleSeizedByGovt);
        nameList.remove(kVehicleSeizedAgency);
        nameList.remove(kCanNotPayVehicleTheftStolen);
        nameList.remove(kWillNotPayVehicleTheftStolen);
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
        nameList.remove(kVehicleSeizedByGovt);
        nameList.remove(kVehicleSeizedAgency);
        nameList.remove(kCanNotPayVehicleTheftStolen);
        nameList.remove(kWillNotPayVehicleTheftStolen);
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
      return nameList;
    }
    return [];
  }
}

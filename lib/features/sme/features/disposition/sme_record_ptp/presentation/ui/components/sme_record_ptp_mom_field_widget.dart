import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/drop_down/drop_down_menu_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../../../../../disposition/disposition_widget_keys.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../utils/sme_disposition_utils.dart";
import "../../bloc/sme_record_ptp_bloc.dart";
import "sme_ptp_widget_list.dart";
import "sme_sub_disposition_widget.dart";

class SmeRecordPtpMomFieldWidget extends StatelessWidget {
  final SmeRecordPtpDataState state;
  final bool? isAllocatedUser;

  SmeRecordPtpMomFieldWidget(
      {Key? key, required this.state, this.isAllocatedUser = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: Constants.kPadding8,
      children: [
        if (state.recordPtpEntity?.selectModeOfContact == kVisit) ...[
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: Constants.kPadding20),
            child: DropdownMenuWidget(
                key: RecordPTPWidgetKeys.personContactedWidgetKey,
                hintText: "Person contacted",
                isMandatory: true,
                selectedItem:
                    state.recordPtpEntity?.selectPersonContactedEntity?.name ??
                        "",
                errorIcon: FOSIcons.error_icon,
                errorText: kRequiredFieldMsg,
                dropdownItems: _getPersonContactDropDownValues(),
                width: CommonUtils.getDropDownWidth(context),
                onSelected: (String value) {
                  ConfigurationsDataCommonEntity? selectedValue = state
                      .recordPtpEntity?.personContactedEntities
                      .firstWhere((element) => element.name == value);
                  context
                      .read<SmeRecordPtpBloc>()
                      .add(RecordPtpFieldChangeEvent(
                        selectField: RecordPtpFieldSelect.personContacted,
                        selectPersonContactedEntity: selectedValue,
                      ));
                }),
          ),
        ],
        // DropDownSummaryWidget
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding20),
          child: DropdownMenuWidget(
              key: RecordPTPWidgetKeys.dispositionWidgetKey,
              hintText: "Disposition",
              isMandatory: true,
              enable: ((state.recordPtpEntity?.selectModeOfContact == kVisit &&
                          state.recordPtpEntity?.selectPersonContactedEntity
                                  ?.name
                                  ?.toLowerCase() ==
                              "${kNoContact.toLowerCase()}") ||
                      (state.recordPtpEntity?.isSendPaymentLinkStatus ==
                          true) ||
                      (state.recordPtpEntity?.isCollectPaymentStatus == true))
                  ? false
                  : true,
              selectedItem:
                  state.recordPtpEntity?.selectDispositionEntity?.name ?? "",
              errorIcon: FOSIcons.error_icon,
              errorText: kRequiredFieldMsg,
              dropdownItems: _getDispositionDropDownValues(),
              width: CommonUtils.getDropDownWidth(context),
              onSelected: (String value) {
                DispositionDataOfflineModelEntity? selectedValue = state
                    .recordPtpEntity?.dispositionEntities
                    .firstWhere((element) => element.name == value);
                context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                      selectField: RecordPtpFieldSelect.disposition,
                      selectDispositionEntity: selectedValue,
                    ));
              }),
        ),
        if (state.recordPtpEntity?.selectDispositionEntity?.name != null &&
            state.recordPtpEntity?.selectDispositionEntity?.name !=
                kPromiseToPay &&
            state.recordPtpEntity?.selectDispositionEntity?.name !=
                kPromiseToPayBranch &&
            state.recordPtpEntity?.selectDispositionEntity?.name != kFollowUp &&
            state.recordPtpEntity?.selectDispositionEntity?.name !=
                kCustomerReadyToSettle) ...[
          SmeSubDispositionWidget(state: state),
        ],
        SmePTPWidgetList(
          isAllocatedUser: isAllocatedUser,
          listOfControls: (state
                          .recordPtpEntity?.selectSubDispositionEntity?.name ??
                      "")
                  .isNotEmpty
              ? SmeDispositionUtils.getControllerListWithSubDisposition(
                  handleDispositionChange(
                      state.recordPtpEntity?.selectDispositionEntity?.name ??
                          "",
                      state.recordPtpEntity?.selectModeOfContact ?? kCall),
                  state.recordPtpEntity?.selectSubDispositionEntity?.name ?? "",
                  state.recordPtpEntity?.selectProofOfVisitEntity?.name ?? "")
              : SmeDispositionUtils.getControlsList(
                  handleDispositionChange(
                      state.recordPtpEntity?.selectDispositionEntity?.name ??
                          "",
                      state.recordPtpEntity?.selectModeOfContact ?? kCall),
                  state),
          state: state,
        ),
      ],
    );
  }

  String handleDispositionChange(
      String selectedDisposition, String selectedContactMode) {
    return "$selectedDisposition${(selectedContactMode.contains(kCallText) ? kCallText : kVisitText)}";
  }

  List<String> _getPersonContactDropDownValues() {
    List<String> personContactNameList = state
            .recordPtpEntity?.personContactedEntities
            .map((e) => e.name ?? "")
            .toList() ??
        [];
    if (state.recordPtpEntity?.selectDispositionEntity?.name ==
        kCollectPayment) {
      personContactNameList.remove(kNoContact);
    }
    return personContactNameList;
  }

  List<String> _getDispositionDropDownValues() {
    List<String> dispositionNameList = state
            .recordPtpEntity?.dispositionEntities
            .map((e) => e.name)
            .toList() ??
        [];
    if (state.recordPtpEntity?.selectModeOfContact == kCall) {
      dispositionNameList.remove(kCollectPayment);
    }
    if (state.recordPtpEntity?.allocatedAccountEntity
                ?.preApprovedSettlementOffer ==
            false &&
        state.recordPtpEntity?.allocatedAccountEntity?.approvedSettlement ==
            false) {
      dispositionNameList.remove(kCustomerReadyToSettle);
    }
    if (state.recordPtpEntity?.isOffline ?? false) {
      dispositionNameList.remove(kPaymentDoneByCustomer);
    }
    if (state.recordPtpEntity?.selectModeOfContact == kVisit &&
        state.recordPtpEntity?.selectPersonContactedEntity?.name == kCustomer) {
      dispositionNameList.remove(kCustomerNonContactble);
    }
    return dispositionNameList;
  }
}

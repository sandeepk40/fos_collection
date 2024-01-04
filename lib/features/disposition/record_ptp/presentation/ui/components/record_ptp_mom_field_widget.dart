import "package:dls/assets/constants.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "../record_ptp_screen.dart";
import "ptp_widget_list.dart";
import "sub_disposition_widget.dart";

class RecordPtpMomFieldWidget extends StatelessWidget {
  final RecordPtpDataState state;
  RecordPtpMomFieldWidget({Key? key, required this.state}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: Constants.kPadding8,
      children: [
        if (state.recordPtpEntity?.selectModeOfContact == kVisit) ...[
          DropdownWidget(
            dropdownItems: _getPersonContactDropDownValues(),
            selectedItem:
                state.recordPtpEntity?.selectPersonContactedEntity?.name ?? "",
            labelText: "Person contacted",
            jsonKey: "FC_Person_contacted",
            isEditable: true,
            isRemoveFloatingOverlay: true,
            onDropDownSelection: (String? selection) {
              ConfigurationsDataCommonEntity? selectedValue;
              try {
                selectedValue = state.recordPtpEntity?.personContactedEntities
                    .firstWhere((element) => element.name == selection);
              } catch (_) {}
              context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.personContacted,
                    selectPersonContactedEntity: selectedValue,
                  ));
            },
            isMandatory: true,
          ),
        ],
        // DropDownSummaryWidget
        DropdownWidget(
          dropdownItems: _getDispositionDropDownValues(),
          selectedItem:
              state.recordPtpEntity?.selectDispositionEntity?.name ?? "",
          labelText: "Disposition",
          jsonKey: "FC_Disposition",
          isEditable: ((state.recordPtpEntity?.selectModeOfContact == kVisit &&
                      state.recordPtpEntity?.selectPersonContactedEntity
                              ?.name ==
                          kNoContact) ||
                  (state.recordPtpEntity?.isSendPaymentLinkStatus == true) ||
                  (state.recordPtpEntity?.isCollectPaymentStatus == true))
              ? false
              : true,
          isRemoveFloatingOverlay: true,
          onDropDownSelection: (String? selection) {
            DispositionDataOfflineModelEntity? selectedValue;
            try {
              selectedValue = state.recordPtpEntity?.dispositionEntities
                  .firstWhere((element) => element.name == selection);
            } catch (_) {}
            context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.disposition,
                  selectDispositionEntity: selectedValue,
                ));
          },
          isMandatory: true,
        ),
        if (state.recordPtpEntity?.selectDispositionEntity?.name != null &&
            state.recordPtpEntity?.selectDispositionEntity?.name !=
                kPromiseToPay &&
            state.recordPtpEntity?.selectDispositionEntity?.name !=
                kPromiseToPayBranch &&
            state.recordPtpEntity?.selectDispositionEntity?.name !=
                kFollowUp) ...[
          SubDispositionWidget(state: state),
        ],
        PTPWidgetList(
          listOfControls: (state
                          .recordPtpEntity?.selectSubDispositionEntity?.name ??
                      "")
                  .isNotEmpty
              ? CommonUtils.getControllerListWithSubDisposition(
                  handleDispositionChange(
                      state.recordPtpEntity?.selectDispositionEntity?.name ??
                          "",
                      state.recordPtpEntity?.selectModeOfContact ?? kCall),
                  state.recordPtpEntity?.selectSubDispositionEntity?.name ?? "",
                  state.recordPtpEntity?.selectProofOfVisitEntity?.name ?? "")
              : CommonUtils.getControlsList(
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
    if (state.recordPtpEntity?.isOffline ?? false) {
      dispositionNameList.remove(kPaymentDoneByCustomer);
    }
    return dispositionNameList;
  }
}

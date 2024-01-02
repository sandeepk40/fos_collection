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
        if (state.selectModeOfContact == kVisit) ...[
          DropdownWidget(
            dropdownItems: _getPersonContactDropDownValues(),
            selectedItem: state.selectPersonContactedEntity?.name ?? "",
            labelText: "Person contacted",
            jsonKey: "FC_Person_contacted",
            isEditable: true,
            isRemoveFloatingOverlay: true,
            onDropDownSelection: (String? selection) {
              ConfigurationsDataCommonEntity? selectedValue;
              try {
                selectedValue = state.personContactedEntities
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
          selectedItem: state.selectDispositionEntity?.name ?? "",
          labelText: "Disposition",
          jsonKey: "FC_Disposition",
          isEditable: ((state.selectModeOfContact == kVisit &&
                      state.selectPersonContactedEntity?.name == kNoContact) ||
                  (state.isSendPaymentLinkStatus != null &&
                      state.isSendPaymentLinkStatus!) ||
                  (state.isCollectPaymentStatus != null &&
                      state.isCollectPaymentStatus!))
              ? false
              : true,
          isRemoveFloatingOverlay: true,
          onDropDownSelection: (String? selection) {
            DispositionDataOfflineModelEntity? selectedValue;
            try {
              selectedValue = state.dispositionEntities
                  .firstWhere((element) => element.name == selection);
            } catch (_) {}
            context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.disposition,
                  selectDispositionEntity: selectedValue,
                ));
          },
          isMandatory: true,
        ),
        if (state.selectDispositionEntity?.name != null &&
            state.selectDispositionEntity?.name != kPromiseToPay &&
            state.selectDispositionEntity?.name != kPromiseToPayBranch &&
            state.selectDispositionEntity?.name != kFollowUp) ...[
          SubDispositionWidget(state: state),
        ],
        PTPWidgetList(
          listOfControls:
              (state.selectSubDispositionEntity?.name ?? "").isNotEmpty
                  ? CommonUtils.getControllerListWithSubDisposition(
                      handleDispositionChange(
                          state.selectDispositionEntity?.name ?? "",
                          state.selectModeOfContact ?? kCall),
                      state.selectSubDispositionEntity?.name ?? "",
                      state.selectProofOfVisitEntity?.name ?? "")
                  : CommonUtils.getControlsList(
                      handleDispositionChange(
                          state.selectDispositionEntity?.name ?? "",
                          state.selectModeOfContact ?? kCall),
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
    List<String> personContactNameList =
        state.personContactedEntities.map((e) => e.name ?? "").toList();
    if (state.selectDispositionEntity?.name == kCollectPayment) {
      personContactNameList.remove(kNoContact);
    }
    return personContactNameList;
  }

  List<String> _getDispositionDropDownValues() {
    List<String> dispositionNameList =
        state.dispositionEntities.map((e) => e.name).toList();
    if (state.selectModeOfContact == kCall) {
      dispositionNameList.remove(kCollectPayment);
    }
    if (state.isOffline ?? false) {
      dispositionNameList.remove(kPaymentDoneByCustomer);
    }
    return dispositionNameList;
  }
}

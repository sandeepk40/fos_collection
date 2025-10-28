import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/drop_down/drop_down_menu_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeCollateralWithWidget extends StatelessWidget {
  const SmeCollateralWithWidget({super.key, required this.state});

  final SmeRecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Constants.kPadding20),
      child: DropdownMenuWidget(
          hintText:
              context.dispositionAndDepositionLocalization.collateralWithText,
          isMandatory: true,
          selectedItem:
              state.recordPtpEntity?.selectVehicleWithEntity?.name ?? "",
          errorIcon: FOSIcons.error_icon,
          errorText: kRequiredFieldMsg,
          dropdownItems: state.recordPtpEntity?.vehicleWithEntities
                  .map((e) => e.name ?? "")
                  .toList() ??
              [""],
          width: CommonUtils.getDropDownWidth(context),
          onSelected: (String value) {
            ConfigurationsDataCommonEntity? selectedValue = state
                .recordPtpEntity?.vehicleWithEntities
                .firstWhere((element) => element.name == value);
            context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.vehicleWith,
                  selectVehicleEntity: selectedValue,
                ));
          }),
    );
  }
}

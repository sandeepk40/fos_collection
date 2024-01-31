import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/components/drodown_menu_widget.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class VehicleWithWidget extends StatelessWidget {
  const VehicleWithWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Constants.kPadding20),
      child: DropdownMenuWidget(
          hintText:
              context.dispositionAndDepositionLocalization.vehicleWithText,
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
            context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.vehicleWith,
                  selectVehicleEntity: selectedValue,
                ));
          }),
    );
  }
}

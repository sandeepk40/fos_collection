import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class VehicleWithWidget extends StatelessWidget {
  const VehicleWithWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return DropdownWidget(
      dropdownItems: state.recordPtpEntity?.vehicleWithEntities
              .map((e) => e.name ?? "")
              .toList() ??
          [],
      selectedItem: state.recordPtpEntity?.selectVehicleWithEntity?.name ?? "",
      labelText: context.dispositionAndDepositionLocalization.vehicleWithText,
      jsonKey: "FC_VehicleWith",
      isEditable: true,
      isRemoveFloatingOverlay: true,
      onDropDownSelection: (String? selection) {
        ConfigurationsDataCommonEntity? selectedValue;
        try {
          selectedValue = state.recordPtpEntity?.vehicleWithEntities
              .firstWhere((element) => element.name == selection);
        } catch (_) {}
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.vehicleWith,
              selectVehicleEntity: selectedValue,
            ));
      },
      isMandatory: true,
    );
  }
}

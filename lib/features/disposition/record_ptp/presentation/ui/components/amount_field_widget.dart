import "package:dls/widgets/text_field/outlined_text_field_currency_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class AmountFieldWidget extends StatelessWidget {
  const AmountFieldWidget({super.key, required this.state});
  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return OutlinedTextFieldCurrencyWidget(
      prefixText: " ₹ ",
      title: kAmount,
      subtitle: kSubtitleText,
      isMandatory: true,
      isEditable: true,
      fieldLength: 12,
      keyBoardType: TextInputType.number,
      value: state.amount != null ? "${state.amount}" : "",
      jsonKey: "FC_Amount",
      labelText: "Currency",
      // isError: true,
      // helperText: state.fieldError?.amount ?? "",
      onChanged: (value, isError, helperText) {
        double? selectedValue = double.tryParse(value.replaceAll(",", ""));
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.amount,
              amount: selectedValue,
            ));
      },
    );
  }
}

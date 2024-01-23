import "package:dls/widgets/text_field/outlined_text_field_currency_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class AmountFieldWidget extends StatelessWidget {
  const AmountFieldWidget({super.key, required this.amount});
  final double? amount;

  @override
  Widget build(BuildContext context) {
    return OutlinedTextFieldCurrencyWidget(
      prefixText: " ₹ ",
      title: context.collectionCommonLocalization.amountText,
      subtitle: context.dispositionAndDepositionLocalization.subtitleText,
      isMandatory: true,
      isEditable: true,
      fieldLength: 12,
      keyBoardType: TextInputType.number,
      value: amount != null ? "$amount" : "",
      jsonKey: "FC_Amount",
      labelText: "Currency",
      message: context.dispositionAndDepositionLocalization.errorMessagePTPAmountText,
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

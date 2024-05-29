import "package:dls/widgets/text_field/outlined_text_field_currency_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:dls/widgets/utilities/keyboard_type.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class AmountFieldWidget extends StatelessWidget {
  AmountFieldWidget({super.key, required this.amount, required this.isError});
  final double? amount;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    return OutlinedTextFieldWidgetV2(
      keyBoardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      hintText: "",
      prefixText: kRupees,
      labelText: context.collectionCommonLocalization.amountText,
      textEditingController: TextEditingController(
          text: amount != null ? "${amount?.toInt()}" : ""),
      isMandatory: true,
      // isError: amount != null ? false : true,
      isError: isError,
      maxChars: 12,
      // inputText: amount != null ? "$amount" : "",
      // helperText: amount == null
      //     ? context
      //         .dispositionAndDepositionLocalization.errorMessagePTPAmountText
      //     : "",
      helperText: isError
          ? context
              .dispositionAndDepositionLocalization.errorMessagePTPAmountText
          : "",
      onChanged: (value) {
        double? selectedValue = double.tryParse(value.replaceAll(",", ""));
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.amount,
              amount: selectedValue,
            ));
      },
    );
  }
}

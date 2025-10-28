import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeAmountFieldWidget extends StatelessWidget {
  SmeAmountFieldWidget(
      {super.key, required this.amount, required this.isError});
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
      isError: isError,
      maxChars: 12,
      helperText: isError
          ? context
              .dispositionAndDepositionLocalization.errorMessagePTPAmountText
          : "",
      onChanged: (value) {
        double? selectedValue = double.tryParse(value.replaceAll(",", ""));
        context.read<SmeRecordPtpBloc>().add(
              RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.amount,
                amount: selectedValue,
              ),
            );
      },
    );
  }
}

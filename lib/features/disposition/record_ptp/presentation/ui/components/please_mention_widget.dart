import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "textarea_with_character_count.dart";

class PleaseMentionWidget extends StatelessWidget {
  final String? mentionText;

  PleaseMentionWidget({super.key, this.mentionText});

  @override
  Widget build(BuildContext context) {
    return TextAreaWithCharacterCountWidget(
      inputFormat: [
        FilteringTextInputFormatter.allow(
            RegExp(AllocatedAccountsConstants.kAlphaNumericRegXText))
      ],
      maxLength: kPleaseMentionedMaxLength,
      maxLines: kAddMentionTextMinLength,
      isMandatory: true,
      labelText: context.dispositionAndDepositionLocalization.pleaseMentionText,
      textValue: mentionText ?? "",
      // set more than 1 if textarea is required
      onSelected: (selectedValue) {
        context.read<RecordPtpBloc>().add(
              RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.mentionText,
                mentionText: selectedValue,
              ),
            );
      },
    );
  }
}

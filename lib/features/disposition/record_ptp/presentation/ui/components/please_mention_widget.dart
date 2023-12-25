import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "textarea_with_character_count.dart";

class PleaseMentionWidget extends StatelessWidget {
  PleaseMentionWidget({super.key, required this.state});
  final RecordPtpDataState state;

  final TextEditingController pleaseMentionTextController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    pleaseMentionTextController.text = state.mentionText ?? "";
    return TextAreaWithCharacterCountWidget(
      inputFormat: [
        FilteringTextInputFormatter.allow(
            RegExp(AllocatedAccountsConstants.kAlphaNumericRegXText))
      ],
      textEditingController: pleaseMentionTextController,
      maxLength: kPleaseMentionedMaxLength,
      maxLines: kAddMentionTextMinLength,
      isMandatory: true,
      labelText: kPleaseMention,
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

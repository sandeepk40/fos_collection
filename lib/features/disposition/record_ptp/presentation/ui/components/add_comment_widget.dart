import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "textarea_with_character_count.dart";

class AddCommentWidget extends StatelessWidget {
  AddCommentWidget({super.key, required this.state});

  final RecordPtpDataState state;
  //TODO - BALA WHY you are initializing TextEditingController its not getting dispose
  // final TextEditingController addCommentTextController =
  //     TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextAreaWithCharacterCountWidget(
      maxLength: kAddCommentsMaxLength,
      maxLines: kAddCommentsMinLength,
       labelText: kAddComments,
      textValue: state.comments ?? "",
      onSelected: (selectedValue) {
        context.read<RecordPtpBloc>().add(
              RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.comments,
                comments: selectedValue,
              ),
            );
      },
    );
  }
}

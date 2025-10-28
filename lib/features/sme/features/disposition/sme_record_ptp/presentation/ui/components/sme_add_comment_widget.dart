import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../common/master_config.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/textarea_with_character_count.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeAddCommentWidget extends StatelessWidget {
  SmeAddCommentWidget({super.key, this.comments});
  final String? comments;

  @override
  Widget build(BuildContext context) {
    return TextAreaWithCharacterCountWidget(
      maxLength: MasterConfig.dataConfig.kAddCommentsMaxLength,
      maxLines: kAddCommentsMinLength,
      labelText: kAddComments,
      textValue: comments ?? "",
      onSelected: (selectedValue) {
        context.read<SmeRecordPtpBloc>().add(
              RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.comments,
                comments: selectedValue,
              ),
            );
      },
    );
  }
}

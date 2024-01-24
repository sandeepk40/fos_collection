import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../accounts/account_details/data/model/account_details_request_model.dart";
import "../../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../bloc/record_ptp_bloc.dart";

class HpaNumberWidget extends StatefulWidget {
  final bool isFromLandingPage;
  final String hpaNumber;
  bool isSearchHpaNumber;

  HpaNumberWidget({
    Key? key,
    required this.isFromLandingPage,
    required this.hpaNumber,
    required this.isSearchHpaNumber,
  }) : super(key: key);

  @override
  State<HpaNumberWidget> createState() => _HpaNumberWidgetState();
}

class _HpaNumberWidgetState extends State<HpaNumberWidget> {
  late TextEditingController searchHpaNumberController;
  bool isHpaNumberCleared = true;

  @override
  void initState() {
    super.initState();
    searchHpaNumberController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isFromLandingPage) {
      searchHpaNumberController.text = widget.hpaNumber;
    }
    return OutlinedTextFieldWidget(
      maxChars: kMaxLength15,
      isMandatory: true,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(kSearchRegXText))
      ],
      labelText: context.collectionCommonLocalization.hpaText,
      hintText: context.dispositionAndDepositionLocalization.selectHPAText,
      onChanged: (value) {
        if (value.isEmpty) {
          setState(() {
            isHpaNumberCleared = true;
            widget.isSearchHpaNumber = false;
          });
        }
      },
      editEnabled: widget.isFromLandingPage ? true : false,
      textEditingController: searchHpaNumberController,
      trailingIcon: widget.isFromLandingPage
          ? Row(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.isSearchHpaNumber) ...[
                  Container(
                      width: Constants.kSize20,
                      height: Constants.kSize20,
                      child: CircularProgressIndicator())
                ],
                IconButton(
                  icon: Icon(
                    isHpaNumberCleared ? FOSIcons.search_icon : FOSIcons.close,
                    size: Constants.kSize16,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
                  ),
                  onPressed: () {
                    if (isHpaNumberCleared &&
                        searchHpaNumberController.text.isNotEmpty) {
                      //TODO - BALA Remove set state refer core/component searchwidget
                      setState(() {
                        isHpaNumberCleared = false;
                        widget.isSearchHpaNumber = true;
                      });
                      context.read<RecordPtpBloc>().add(RecordPtpHpaSearchEvent(
                            accountDetailsRequestModel:
                                AccountDetailsRequestModel(
                              hpaNumber: searchHpaNumberController.text,
                            ),
                          ));
                    } else {
                      //TODO - BALA Remove set state
                      setState(() {
                        isHpaNumberCleared = true;
                        widget.isSearchHpaNumber = false;
                        searchHpaNumberController.clear();
                      });
                    }
                  },
                ),
              ],
            )
          : Icon(
              FOSIcons.close,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
            ),
    );
  }

  @override
  void dispose() {
    searchHpaNumberController.dispose();
    super.dispose();
  }
}

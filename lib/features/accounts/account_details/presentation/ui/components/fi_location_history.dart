import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../data/model/account_details_response_model.dart";

class FILocationHistoryWidget extends StatelessWidget {
  FILocationHistoryWidget({
    super.key,
    required this.fILocationHistory,
  });

  final List<FILocationHistory>? fILocationHistory;

  @override
  Widget build(BuildContext context) {
    return fILocationHistory?.isNotEmpty ?? false
        ? SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(Constants.kPadding10),
              child: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: fILocationHistory?.length ?? 0,
                itemBuilder: (context, index) {
                  return FiLocationHistoryDetail(
                    index: index,
                    fILocationHistory: fILocationHistory?[index],
                  );
                },
              ),
            ),
          )
        : Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              decoration: BoxDecoration(),
              child: Padding(
                padding: const EdgeInsets.only(
                    top: Constants.kPadding20,
                    left: Constants.kPadding8,
                    right: Constants.kPadding8),
                child: Text.rich(
                  TextSpan(
                    text:
                        context.collectionCommonLocalization.noRecordFoundText,
                    style: AppFonts.georamaRegular16,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
  }
}

class FiLocationHistoryDetail extends StatefulWidget {
  final int index;
  final FILocationHistory? fILocationHistory;
  const FiLocationHistoryDetail(
      {super.key, required this.index, this.fILocationHistory});

  @override
  State<FiLocationHistoryDetail> createState() =>
      _FiLocationHistoryDetailState();
}

class _FiLocationHistoryDetailState extends State<FiLocationHistoryDetail> {
  int getIndex(int value) {
    return widget.index + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Constants.kBorderRadius4),
          boxShadow: [
            BoxShadow(
              color: context
                  .getColor(AppColor.primary_background_white)
                  .withOpacity(0.1),
              blurRadius: Constants.kBorderRadius10,
            ),
          ],
          border: Border.all(
              color: context.getColor(
            AppColor.primary_light_grey1,
          )),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Constants.kPadding10),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text("$kFILocationHistory ${getIndex(widget.index)}",
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: context.getColor(AppColor.primary_black),
                            )),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        CommonUtils.openMap(
                            context,
                            widget.fILocationHistory?.latitude ?? 0,
                            widget.fILocationHistory?.longitude ?? 0);
                      },
                      child: Text(
                        kViewMap,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              color: context.getColor(AppColor.secondary_blue),
                            ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
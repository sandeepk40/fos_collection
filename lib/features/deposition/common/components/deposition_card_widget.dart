import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/buttons/text_buttons/text_icon_button_widget.dart";
import "package:flutter/material.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../../../../core/extensions/enum_extensions.dart";

enum TagType { paymentMode, status }

class DepositionCardWidget extends StatelessWidget {
  final ReceiptDataEntity? receiptDataEntity;
  final bool isTag;
  final Color? tagColor;
  final TextStyle? tagTextStyle;
  final TagType? tagType;
  final Function onViewReceiptClick;
  const DepositionCardWidget(
      {Key? key,
      this.receiptDataEntity,
      this.isTag = false,
      this.tagColor,
      this.tagTextStyle,
      required this.onViewReceiptClick,
      this.tagType})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.getColor(AppColor.primary_white),
        borderRadius: BorderRadius.circular(Constants.kSize10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.13),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(Constants.kSize16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${context.dispositionAndDepositionLocalization.receiptNumberText} ${receiptDataEntity?.receiptNo}",
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryBlack),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: Constants.kSize2),
                  child: Text(
                      "${context.collectionCommonLocalization.hpaText}: ${receiptDataEntity?.hpaNo}",
                      style: Theme.of(context).textTheme.bodySmall),
                ),
                Divider(thickness: 1, color: AppColors.primaryLightGrey1),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              context.dispositionAndDepositionLocalization
                                  .receiptAmountText,
                              style: Theme.of(context).textTheme.bodySmall),
                          Padding(
                            padding:
                                const EdgeInsets.only(top: Constants.kSize2),
                            child: Text(
                              "${CommonUtils.formatAmountWithCommas(receiptDataEntity?.receiptAmount ?? 0)}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryBlack),
                            ),
                          ),
                          SizedBox(
                            height: Constants.kPadding16,
                          ),
                          Text(
                              context.dispositionAndDepositionLocalization
                                  .customerNameText,
                              style: Theme.of(context).textTheme.bodySmall),
                          Padding(
                            padding:
                                const EdgeInsets.only(top: Constants.kSize2),
                            child: Text(
                              "${receiptDataEntity?.customerName}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryBlack),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              context.dispositionAndDepositionLocalization
                                  .receiptDateText,
                              style: Theme.of(context).textTheme.bodySmall),
                          Padding(
                            padding:
                                const EdgeInsets.only(top: Constants.kSize2),
                            child: Text(
                              "${DateTimeHelper.changeDateFormat(receiptDataEntity?.receiptDate)}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryBlack),
                            ),
                          ),
                          SizedBox(
                            height: Constants.kPadding16,
                          ),
                          Text(
                              context.dispositionAndDepositionLocalization
                                  .branchText,
                              style: Theme.of(context).textTheme.bodySmall),
                          Padding(
                            padding:
                                const EdgeInsets.only(top: Constants.kSize2),
                            child: Text(
                              "${receiptDataEntity?.branch}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryBlack),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                Visibility(
                  visible: (receiptDataEntity?.receiptNo?.length == 12 ||
                      receiptDataEntity?.receiptNo?.length == 13),
                  child: Padding(
                    padding: const EdgeInsets.only(top: Constants.kPadding16),
                    child: SizedBox(
                        width: double.infinity,
                        child: TextIconButtonWidget(
                          onButtonPress: () {
                            onViewReceiptClick(receiptDataEntity);
                          },
                          iconName: Icons.remove_red_eye_outlined,
                          height: Constants.kSize28,
                          title: context
                              .allocatedAccountLocalization.viewReceiptText,
                        )),
                  ),
                )
              ],
            ),
          ),
          if (isTag)
            Positioned(
              top: Constants.kSize16,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                    color: tagColor ??
                        context.getColor(AppColor.primary_light_grey2),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(Constants.kSize4),
                      bottomLeft: Radius.circular(Constants.kSize4),
                    )),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Constants.kSize10,
                      vertical: Constants.kSize4),
                  child: Text(
                    "${getTagLabel()}",
                    style:
                        tagTextStyle ?? Theme.of(context).textTheme.labelMedium,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String? getTagLabel() {
    switch (tagType) {
      case TagType.paymentMode:
        return receiptDataEntity?.paymentMode?.toUpperCase();
      case TagType.status:
        return receiptDataEntity?.status?.capitalizeWithLowercase();
      default:
        return "";
    }
  }
}

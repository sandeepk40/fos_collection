import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/fe_tracking_entity.dart";
import "../../../fe_tracking_constants.dart";
import "../../bloc/fe_tracking_bloc.dart";
import "../../bloc/fe_tracking_event.dart";

class FETrackingBottomSheet extends StatelessWidget {
  final bool isSwipeUp;
  final FETrackingEntity? selectedTrackingEntity;
  final Function(String number)? onTapCallIcon;

  FETrackingBottomSheet(
      {super.key,
      this.isSwipeUp = false,
      this.selectedTrackingEntity,
      this.onTapCallIcon});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return AnimatedPositioned(
      curve: Curves.decelerate,
      duration: const Duration(milliseconds: FETrackingConstants.duration400),
      top: !isSwipeUp
          ? size.height * FETrackingConstants.swipeDownHeightRatio
          : size.height * FETrackingConstants.swipeUpHeightRatio,
      child: GestureDetector(
        onPanEnd: (details) {
          final isSwipeUp = details.velocity.pixelsPerSecond.dy >
              -FETrackingConstants.isSwipeUpCondition;
          context
              .read<FETrackingBloc>()
              .add(OnFETrackingBottomSheetSwipeEvent(isSwipeUp: isSwipeUp));
        },
        child: SafeArea(
          child: Container(
            height: !isSwipeUp
                ? size.height * FETrackingConstants.swipeDownHeightRatio
                : size.height * FETrackingConstants.swipeUpHeightRatio,
            width: size.width,
            decoration: BoxDecoration(
                color: context.getColor(AppColor.primary_white),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(Constants.kSize20),
                    topRight: Radius.circular(Constants.kSize20))),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: Constants.kSize12,
                      horizontal: Constants.kSize80),
                  child: Container(
                    width: Constants.kSize88,
                    height: Constants.kSize4,
                    color: context.getColor(AppColor.primary_light_grey1),
                  ),
                ),
                if (!isSwipeUp)
                  Padding(
                    padding: const EdgeInsets.only(
                        left: Constants.kPadding16,
                        right: Constants.kPadding16,
                        bottom: Constants.kPadding16),
                    child: SingleChildScrollView(
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  selectedTrackingEntity?.name ?? "",
                                  maxLines: FETrackingConstants.maxTextLines,
                                  style: TextStyle(
                                      fontSize: Constants.kSize16,
                                      fontWeight: FontWeight.w600),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: Constants.kSize12),
                                  child: Text(
                                    "${"${context.collectionCommonLocalization.updatedAsOn} ${_formatDate(selectedTrackingEntity?.updatedDate)}"}",
                                    style: TextStyle(
                                        fontSize: Constants.kSize12,
                                        fontWeight: FontWeight.w400),
                                  ),
                                )
                              ],
                            ),
                          ),
                          RawMaterialButton(
                            shape: const CircleBorder(),
                            fillColor: context.getColor(AppColor.primary_white),
                            constraints: const BoxConstraints.tightFor(
                              width: Constants.kSize36,
                              height: Constants.kSize36,
                            ),
                            child: Icon(
                              FOSIcons.phone_icon,
                              color: context.getColor(AppColor.secondary_blue),
                              size: Constants.kSize18,
                            ),
                            onPressed: () {
                              onTapCallIcon?.call(
                                  selectedTrackingEntity?.mobileNo ?? "");
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime? dateTime) {
    return DateTimeHelper.getCollectionsLastSyncedDate(dateTime);
  }
}

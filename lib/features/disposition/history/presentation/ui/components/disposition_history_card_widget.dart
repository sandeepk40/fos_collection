import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/disposition_history_entity.dart";

class DispositionHistoryCardWidget extends StatelessWidget {
  final DispositionHistoryEntity ptpMomHistoryEntity;
  final Function(int)? onTapCard;
  final int? index;

  const DispositionHistoryCardWidget(
      {Key? key, required this.ptpMomHistoryEntity, this.onTapCard, this.index})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTapCard?.call(index ?? 0);
      },
      child: Container(
        decoration: BoxDecoration(
          color: context.getColor(AppColor.primary_white),
          borderRadius: BorderRadius.circular(Constants.kSize10),
          boxShadow: [
            BoxShadow(
              color: context.getColor(AppColor.primary_grey).withOpacity(0.13),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(Constants.kSize16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "${context.dispositionAndDepositionLocalization.ref}${ptpMomHistoryEntity.referenceNumber}",
                      style: AppFonts.georamaSemiBold14.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.getColor(AppColor.primary_dark_grey)),
                    ),
                  ),
                  Icon(
                    FOSIcons.arrow_icon,
                    color: context.getColor(AppColor.secondary_blue),
                    size: Constants.kSize18,
                  )
                ],
              ),
              SizedBox(
                height: Constants.kSize24,
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${context.dispositionAndDepositionLocalization.modeOfContactText}:",
                              style: AppFonts.georamaRegular12.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: context
                                      .getColor(AppColor.primary_dark_grey)),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.only(left: Constants.kSize3),
                              child: Text(
                                "${ptpMomHistoryEntity.modeOfContact ?? ""}",
                                style: AppFonts.georamaMedium12.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: context
                                        .getColor(AppColor.primary_dark_grey)),
                              ),
                            ),
                          ],
                        ),
                        Visibility(
                          visible: ptpMomHistoryEntity.disposition.isNotEmpty
                              ? true
                              : false,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${context.dispositionAndDepositionLocalization.disposition}:",
                                style: AppFonts.georamaRegular12.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: context
                                        .getColor(AppColor.primary_dark_grey)),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: Constants.kSize3),
                                child: Text(
                                  "${ptpMomHistoryEntity.disposition ?? ""}",
                                  style: AppFonts.georamaMedium12.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: context.getColor(
                                          AppColor.primary_dark_grey)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Visibility(
                          visible: ptpMomHistoryEntity.subDisposition.isNotEmpty
                              ? true
                              : false,
                          child: Row(
                            children: [
                              Text(
                                "${context.dispositionAndDepositionLocalization.subDispositionText}:",
                                style: AppFonts.georamaRegular12.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: context
                                        .getColor(AppColor.primary_dark_grey)),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: Constants.kSize3),
                                child: Text(
                                  "${ptpMomHistoryEntity.subDisposition ?? ""}",
                                  style: AppFonts.georamaMedium12.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: context.getColor(
                                          AppColor.primary_dark_grey)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    DateTimeHelper.changeDateFormatPtpMomHistory(
                        ptpMomHistoryEntity.creationDate),
                    style: AppFonts.georamaRegular12.copyWith(
                        fontSize: Constants.kSize10,
                        fontWeight: FontWeight.w400,
                        color: context.getColor(AppColor.primary_dark_grey)),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

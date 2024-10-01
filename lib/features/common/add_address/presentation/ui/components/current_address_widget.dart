import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";

class CurrentAddressWidget extends StatelessWidget {
  final Function(double?, double?) locateOnMap;
  final bool isLocationSelected;
  final String? address;
  final double? latitude;
  final double? longitude;

  CurrentAddressWidget(
      {Key? key,
      required this.locateOnMap,
      this.address,
      this.latitude,
      this.longitude,
      required this.isLocationSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        left: Constants.kPadding20,
        right: Constants.kPadding20,
        top: Constants.kPadding26,
      ),
      decoration: BoxDecoration(
        color: context.getColor(AppColor.secondary_light_blue1),
        borderRadius: BorderRadius.circular(Constants.kSize10),
      ),
      child: !isLocationSelected
          ? Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Constants.kSize18, vertical: Constants.kSize20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.collectionCommonLocalization.captureYourLocation,
                    style: AppFonts.georamaMedium12.copyWith(
                        color: context.getColor(AppColor.primary_dark_grey)),
                  ),
                  InkWell(
                    onTap: () {
                      locateOnMap.call(latitude, longitude);
                    },
                    child: Text(
                      context.collectionCommonLocalization.locateOnMap,
                      style: AppFonts.georamaSemiBold14.copyWith(
                          color: context.getColor(AppColor.secondary_blue)),
                    ),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.only(
                  top: Constants.kSize8,
                  left: Constants.kSize20,
                  right: Constants.kSize20,
                  bottom: Constants.kSize16),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: () {
                        locateOnMap.call(latitude, longitude);
                      },
                      child: Text(
                        context.collectionCommonLocalization.edit,
                        style: AppFonts.georamaSemiBold12.copyWith(
                            color: context.getColor(AppColor.secondary_blue)),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.collectionCommonLocalization.currentAddress,
                        style: AppFonts.georamaSemiBold12.copyWith(
                            color:
                                context.getColor(AppColor.primary_dark_grey)),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: Constants.kSize6),
                        child: Text(
                          address ?? "",
                          style: AppFonts.georamaRegular12.copyWith(
                              color:
                                  context.getColor(AppColor.primary_dark_grey)),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
    );
  }
}

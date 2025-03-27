import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../data/model/vehicle_location_history_response_model.dart";
import "../../../domain/entities/vehicle_location_entity.dart";

class VehicleLocationHistoryWidget extends StatelessWidget {
  VehicleLocationHistoryWidget({
    super.key,
    required this.vehicleLocationEntity,
  });

  final VehicleLocationEntity? vehicleLocationEntity;

  @override
  Widget build(BuildContext context) {
    return (vehicleLocationEntity?.isLoading ?? false)
        ? Center(
            child: CircularProgressIndicator(),
          )
        : vehicleLocationEntity?.vehicleLocationDetails.isNotEmpty ?? false
            ? SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(Constants.kPadding10),
                  child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount:
                        vehicleLocationEntity?.vehicleLocationDetails.length ??
                            0,
                    itemBuilder: (context, index) {
                      return FiLocationHistoryDetail(
                        index: index,
                        vehicleLocationHistory: vehicleLocationEntity
                            ?.vehicleLocationDetails[index],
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
                        text: context
                            .collectionCommonLocalization.noRecordFoundText,
                        style: AppFonts.georamaRegular16,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
  }
}

class FiLocationHistoryDetail extends StatelessWidget {
  final int index;
  final VehicleLocationDetails? vehicleLocationHistory;
  const FiLocationHistoryDetail(
      {super.key, required this.index, this.vehicleLocationHistory});

  int getIndex(int value) {
    return index + 1;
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
                    child: Text("$kFILocationLabelAndCount${getIndex(index)}",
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
                          double.parse(vehicleLocationHistory?.latitude ?? ""),
                          double.parse(vehicleLocationHistory?.longitude ?? ""),
                        );
                      },
                      child: Text(
                        kViewOnMap,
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

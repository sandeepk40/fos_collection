import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/utils/common_utils.dart";

class ChipFilterListWidget extends StatelessWidget {
  const ChipFilterListWidget({this.chipFilterList, this.chipFilterTapped});

  final List<DepositionChipFilterType>? chipFilterList;
  final Function(DepositionChipFilterType)? chipFilterTapped;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: chipFilterList?.length,
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        var item = CommonUtils.getDepositionFilterChipType(
            chipFilterList?[index] ?? DepositionChipFilterType.cash);
        return Row(
          children: [
            FilterChip(
              label: Text(
                item,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: context.getColor(AppColor.secondary_blue),
                    ),
              ),
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: context.getColor(AppColor.secondary_blue),
                ),
                borderRadius: BorderRadius.all(
                  Radius.circular(Constants.kSize4),
                ),
              ),
              selectedColor: context.getColor(AppColor.secondary_blue),
              onSelected: (bool value) {
                if (kDebugMode) {
                  print("****");
                }
              },
            ),
            SizedBox(
              width: Constants.kSize8,
            )
          ],
        );
      },
    );
  }
}

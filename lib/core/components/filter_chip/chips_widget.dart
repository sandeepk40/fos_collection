
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../filter/domain/category_entity.dart";

class ChipsWidget extends StatelessWidget {
  const ChipsWidget({this.chipsList, this.onTapSelectChip});

  final List<SubCategoryEntity>? chipsList;
  final Function(SubCategoryEntity)? onTapSelectChip;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: chipsList?.length,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          var item = chipsList?[index];
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: Constants.kPadding8),
              child: GestureDetector(
                onTap: () {
                  onTapSelectChip!(item);
                },
                child: Container(
                  height: Constants.kSize40,
                  decoration: ShapeDecoration(
                      color: item!.isApplied == true
                          ? context.getColor(AppColor.secondary_blue)
                          : context.getColor(AppColor.primary_white),
                      shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(Constants.kBorderRadius4),
                          side: BorderSide(
                              width: 1.2,
                              color:
                              context.getColor(AppColor.secondary_blue)))),
                  child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: Constants.kPadding8, right: Constants.kPadding8),
                        child: Text(
                          item.name,
                          style: TextStyle(
                              color: item.isApplied == true
                                  ? context.getColor(AppColor.primary_white)
                                  : context.getColor(AppColor.secondary_blue)),
                        ),
                      )),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

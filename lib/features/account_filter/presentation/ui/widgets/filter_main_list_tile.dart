import 'package:flutter/material.dart';
import 'package:dls/fonts/app_fonts.dart';
import 'package:dls/colors/app_colors.dart';
import '../../../domain/entities/mainfiltercategory.dart';

class FilterMainTileItem extends StatelessWidget {
  final MainFilterCategory? filterItem;
  final bool isSelected;
  final Function onSelect;

  const FilterMainTileItem(
      {Key? key,
      this.filterItem,
      required this.onSelect,
      required this.isSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: AppColors.secondaryBlue,
                width: isSelected
                    ? 5.0
                    : 0.0, // Adjust the width of the blue line as needed
              ),
            ) ,
          ),
          child: ListTile(
            title: Text(filterItem?.name ?? "",
                style: isSelected
                    ? AppFonts.georamaSemiBold14
                    : AppFonts.georamaRegular14),
            onTap: () {
              onSelect();
            },
            trailing: Visibility(
                visible: (filterItem?.filterSelectedCount ?? 0) > 0,
                child: Text("${filterItem?.filterSelectedCount}",

                    style: isSelected ?
                    const TextStyle(
                      color: AppColors.secondaryBlue,
                      fontFamily: "Georama",
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    )
                    : AppFonts.georamaRegular14
                )),
            splashColor: Colors.transparent,
            selected: isSelected,
            selectedTileColor: Colors.white,
            tileColor: AppColors.primaryBackgroundGrey,
          )),
    );
  }
}

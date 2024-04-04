import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/colors/app_colors.dart";

import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../features/accounts/account_filter/domain/entities/category_entity.dart";

class FilterMainTileItem extends StatelessWidget {
  final CategoryEntity? filterItem;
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
                    ? Constants.kSize5
                    : Constants
                        .kPadding0, // Adjust the width of the blue line as needed
              ),
            ),
          ),
          child: ListTile(
            key: AllocatedAccountsWidgetKeys.mainFilterKey,
            title: Text(filterItem?.name ?? "",
                style: isSelected
                    ? AppFonts.georamaSemiBold14
                    : AppFonts.georamaRegular14),
            onTap: () {
              onSelect();
            },
            trailing: Visibility(
                visible: ((filterItem?.filterSelectedCount ?? 0) > 0),
                child: Text("${filterItem?.filterSelectedCount}",
                    style: isSelected
                        ? AppFonts.georamaRegular14
                            .copyWith(color: AppColors.secondaryBlue)
                        : AppFonts.georamaRegular14)),
            splashColor: Colors.transparent,
            selected: isSelected,
            selectedTileColor: Colors.white,
            tileColor: AppColors.primaryBackgroundGrey,
          )),
    );
  }
}

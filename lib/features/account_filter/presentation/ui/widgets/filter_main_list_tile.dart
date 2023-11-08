import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/colors/app_colors.dart";
import "../../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../domain/entities/category_entity.dart";

class FilterMainTileItem extends StatefulWidget {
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
  State<FilterMainTileItem> createState() => _FilterMainTileItemState();
}

class _FilterMainTileItemState extends State<FilterMainTileItem> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: AppColors.secondaryBlue,
                width: widget.isSelected
                    ? Constants.kSize5
                    : Constants.kPadding0, // Adjust the width of the blue line as needed
              ),
            ) ,
          ),
          child: ListTile(
            title: Text(widget.filterItem?.name ?? "",
                style: widget.isSelected
                    ? AppFonts.georamaSemiBold14
                    : AppFonts.georamaRegular14),
            onTap: () {
              widget.onSelect();
            },
            trailing: Visibility(
                visible: ((widget.filterItem?.filterSelectedCount ?? 0) > 0 && widget.filterItem?.name != AllocatedAccountsConstants.kSortBy),
                child: Text("${widget.filterItem?.filterSelectedCount}",
                    style: widget.isSelected ?  AppFonts.georamaRegular14.copyWith(
                      color: AppColors.secondaryBlue
                    ): AppFonts.georamaRegular14
                )),
            splashColor: Colors.transparent,
            selected: widget.isSelected,
            selectedTileColor: Colors.white,
            tileColor: AppColors.primaryBackgroundGrey,
          )),
    );
  }
}

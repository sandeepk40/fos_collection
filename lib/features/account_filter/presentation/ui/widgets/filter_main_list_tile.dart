import 'package:flutter/material.dart';
import 'package:dls/fonts/app_fonts.dart';
import 'package:dls/colors/app_colors.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';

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
                    ? 5.0
                    : 0.0, // Adjust the width of the blue line as needed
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
                visible: (widget.filterItem?.filterSelectedCount ?? 0) > 0,
                child: Text("${widget.filterItem?.filterSelectedCount}",

                    style: widget.isSelected ?
                    const TextStyle(
                      color: AppColors.secondaryBlue,
                      fontFamily: "Georama",
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    )
                    : AppFonts.georamaRegular14
                )),
            splashColor: Colors.transparent,
            selected: widget.isSelected,
            selectedTileColor: Colors.white,
            tileColor: AppColors.primaryBackgroundGrey,
          )),
    );
  }
}

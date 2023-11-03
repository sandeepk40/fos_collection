import 'package:dls/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:dls/fonts/app_fonts.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';


class CheckBoxItem extends StatefulWidget {
  final List<SubCategoryEntity>? subFilterCategory;
  final Function onCheckedItem;

  const CheckBoxItem(this.subFilterCategory,this.onCheckedItem,{Key? key}) : super(key: key);

  @override
  State<CheckBoxItem> createState() => _CheckBoxItemState();
}

class _CheckBoxItemState extends State<CheckBoxItem> {

  @override
  Widget build(BuildContext context) {
    List<SubCategoryEntity>? subFilterItems = widget.subFilterCategory;
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: subFilterItems?.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              subFilterItems?[index].name ?? "",
              style: AppFonts.georamaRegular14,
            ),
            trailing: Checkbox(
              value: subFilterItems?[index].isSelected,
              activeColor: AppColors.secondaryBlue,

              onChanged: (value) {
                setState(() {
                  widget.onCheckedItem(index);
                });
              },
            ),
          );
        },
      ),
    );
  }
}

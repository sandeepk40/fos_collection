import 'package:dls/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:dls/fonts/app_fonts.dart';
import '../../../domain/entities/mainfiltercategory.dart';


class CheckBoxItem extends StatefulWidget {
  List<SubFilterCategory>? subFilterCategory;
  Function onCheckedItem;

  CheckBoxItem(this.subFilterCategory,this.onCheckedItem,{Key? key}) : super(key: key);

  @override
  State<CheckBoxItem> createState() => _CheckBoxItemState();
}

class _CheckBoxItemState extends State<CheckBoxItem> {

  @override
  Widget build(BuildContext context) {
    List<SubFilterCategory>? subFilterItems = widget.subFilterCategory;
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

import "package:flutter/material.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/colors/app_colors.dart";
import "../../../domain/entities/category_entity.dart";

class RadioButtonView extends StatelessWidget {
  final List<SubCategoryEntity>? subFilterCategory;
  final Function(List<SubCategoryEntity> ) onRadioSelected;

  RadioButtonView(this.subFilterCategory, this.onRadioSelected,
      {Key? key})
      : super(key: key);

  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: this.subFilterCategory?.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              this.subFilterCategory?[index].name ?? "",
              style: AppFonts.georamaRegular14,
            ),
            trailing: Radio<int>(
              value: index,
              activeColor: AppColors.secondaryBlue,
              groupValue: this.subFilterCategory
                  ?.indexWhere((item) => item.isOptionSelected),
              onChanged: (value) {
                _handleItemSelection(
                  index,
                );
              },
            ),
            onTap: () {
              //handleItemSelection(index);
            },
          );
        },
      ),
    );
  }

  void _handleItemSelection(int index) {
    for (int i = 0; i < this.subFilterCategory!.length; i++) {
      this.subFilterCategory?[i].isOptionSelected = (i == index);
    }
    onRadioSelected(this.subFilterCategory!);
  }
}

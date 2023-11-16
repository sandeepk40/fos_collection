import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "../../../../../core/constants/app_strings.dart";
import "sub_filter_screen.dart";
import "../../../domain/entities/category_entity.dart";
import "../screens/filter_screen.dart";
import "filter_main_list_tile.dart";

class MainFilterView extends StatefulWidget {
  final Function(List<CategoryEntity>,int) updateData;
  final List<CategoryEntity> listOfFilterData;
   int currentSelectedMainIndex;

   MainFilterView(this.listOfFilterData,this.updateData,this.currentSelectedMainIndex, {super.key});

  @override
  State<MainFilterView> createState() => _MainFilterViewState();
}

class _MainFilterViewState extends State<MainFilterView> {
  SubFilterTypeEnum viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          //left main filter container
          color: AppColors.primaryBackgroundGrey,
          width: Constants.kSize152,
          child: ListView.builder(
            itemCount: widget.listOfFilterData.length,
            itemBuilder: (context, index) {
              return FilterMainTileItem(
                filterItem: widget.listOfFilterData[index],
                isSelected: widget.currentSelectedMainIndex == index,
                onSelect: () {
                  setState(() {
                    widget.listOfFilterData[widget.currentSelectedMainIndex]
                        .filterSelectedCount = widget
                        .listOfFilterData[widget.currentSelectedMainIndex]
                        .subCategories
                        ?.where((item) => item.isApplied)
                        .length ??
                        0;
                    widget.currentSelectedMainIndex = index;
                    switch (widget.listOfFilterData[widget.currentSelectedMainIndex].viewType) {
                      case 0:
                        viewTypeEnum =
                            SubFilterTypeEnum.checkBoxMultiSelectView;
                        break;
                      case 1:
                        viewTypeEnum =
                            SubFilterTypeEnum.checkBoxMultiSelectView;
                        break;
                      case 2:
                        viewTypeEnum =
                            SubFilterTypeEnum.radioSingleSelectView;
                    }
                  });
                },
              );
            },
          ),
        ),
        const SizedBox(
          width: Constants.kSize1_2,
          height: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Colors.grey),
          ),
        ),
        Expanded(
          // Right sublist container
          child: SubFilterWidget(
              viewTypeEnum,
              widget.listOfFilterData[widget.currentSelectedMainIndex].subCategories,
              _onSubFilterUpdated

          ),
        )
      ],
    );
  }
  void _onSubFilterUpdated(List<SubCategoryEntity> list){
    setState(() {
      widget.listOfFilterData[widget.currentSelectedMainIndex].subCategories = list;
     // widget.updateData.call(widget.listOfFilterData, widget.currentSelectedMainIndex);
      for (var element in widget.listOfFilterData) {
        element.filterSelectedCount = 0;
        element.subCategories?.forEach((element2) {
           if(element.type.toLowerCase() != kSortByKey ){
            if (element2.isOptionSelected) {
              element.filterSelectedCount = element.filterSelectedCount + 1;
            }
           }
        });
      }
      widget.updateData.call(widget.listOfFilterData, widget.currentSelectedMainIndex);
    });

  }
}

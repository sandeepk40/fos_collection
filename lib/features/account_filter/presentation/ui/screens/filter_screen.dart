import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/mainfiltercategory.dart';
import 'package:dls/colors/app_colors.dart';
import 'package:dls/fonts/app_fonts.dart';
import 'package:dls/assets/constants.dart';


enum SubFilterTypeEnum {
  checkBoxMultiSelectView,
  rangeView,
  radioSingleSelectView,
}

class FilterScreen extends StatefulWidget {
  List<MainFilterCategory>? listOfFilterData;

  FilterScreen({super.key});

  @override
  _FilterScreenState createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  int _currentSelectedMainIndex = 0;
  SubFilterTypeEnum viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;
  late Future<List<MainFilterCategory>> futureListOfFilterData;

  @override
   void initState() {
  //   futureListOfFilterData = _addDummyData();
  //   futureListOfFilterData.then((value) {
  //     setState(() {
  //       debugPrint("data Added to list ");
  //       widget.listOfFilterData = value;
  //     });
  //   });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("Build called");
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: Row(
              children: [
                Expanded(
                    child: Center(
                  child: Text(AppStrings.filterSortText,
                      style: AppFonts.georamaSemiBold16 ,
                )),
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.close))
              ],
            ),
          ),
          const SizedBox(
            height: 0.5,
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(color: Colors.grey),
            ),
          ),
          BlocBuilder<FilterBloc , FilterState>(
              builder: (context, state) {
                if (state is FetchedFilterDataState){
                  widget.listOfFilterData = state.filterData;
                  return _buildExpanded();
                }
                return const Expanded(
                    child: Align(
                        alignment: FractionalOffset.center,
                        child: CircularProgressIndicator(color: AppColors.secondaryColor,)));
              }),
          _buildBottomContainerForButtons()
        ],
      ),
    );
  }

  Container _buildBottomContainerForButtons() {
    return Container(
      // Bottom view buttons container
      color: AppColors.tertiaryColor,
      width: double.infinity,
      height: 70,
      padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: UCOutlinedButton(
              onPressed: () {
                _clearAll(_currentSelectedMainIndex);
              },
              buttonTextStyle:
                  AppStyles.semiBoldTextStyle(fSize: AppSizes.size16),
              text: AppStrings.clearAll,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: UCFilledButton(
              text: AppStrings.apply,
              color: AppColors.primaryColor,
              onPressed: () {
                _applyFilter();
              },
              buttonTextStyle:
                  AppStyles.semiBoldTextStyle(fSize: AppSizes.size16),
            ),
          ),
        ],
      ),
    );
  }

  Expanded _buildExpanded() {
    return Expanded(
      flex: 1,
      child: Row(
        children: [
          Container(
            //left main filter container
            color: AppColors.colorBackgroundPrimary,
            width: 150,
            child: ListView.builder(
              itemCount: widget.listOfFilterData?.length ?? 0,
              itemBuilder: (context, index) {
                return FilterMainTileItem(
                  filterItem: widget.listOfFilterData?[index],
                  isSelected: _currentSelectedMainIndex == index,
                  onSelect: () {
                    widget.listOfFilterData?[_currentSelectedMainIndex]
                        .filterSelectedCount = widget
                            .listOfFilterData?[_currentSelectedMainIndex]
                            .subCategories
                            ?.where((item) => item.isSelected)
                            .length ?? 0;
                    setState(() {
                      _currentSelectedMainIndex = index;
                      switch (_currentSelectedMainIndex) {
                        case 0:
                          viewTypeEnum =
                              SubFilterTypeEnum.checkBoxMultiSelectView;
                        case 1:
                          viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;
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
          Expanded(
            // Right sublist container
            child: SubFilterWidget(
              viewTypeEnum,
              widget.listOfFilterData?[_currentSelectedMainIndex].subCategories,
              widget.listOfFilterData?[_currentSelectedMainIndex].priceObj,
              // (List<SubFilterCategory> updatedData) {
              //   //onFilterModified
              //   //on Each selection and changes in filter the data gets updated in the modifiedFilterData.
              //  // widget.listOfFilterData?[_currentSelectedMainIndex]?.subCategories = updatedData;
              // },
            ),
          )
        ],
      ),
    );
  }

  void _clearAll(int currentSelectedMainIndex) {
    //call the api to get to refresh complete screen
    BlocProvider.of<FilterBloc>(context).add(FetchFilterDataEvent());
  }

  void _applyFilter() {
    debugPrint(widget.listOfFilterData.toString());
    Navigator.pop(context, widget.listOfFilterData);
  }

}
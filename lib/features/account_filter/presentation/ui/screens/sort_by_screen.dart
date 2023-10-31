import 'package:dls/assets/constants.dart';
import 'package:dls/colors/app_colors.dart';
import 'package:dls/fonts/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/features/account_filter/presentation/bloc/sort_bloc.dart';
import 'package:localization/localization.dart';
import '../../../../account_filter/domain/entities/mainfiltercategory.dart';
import '../widgets/filter_bottom_view.dart';
import '../widgets/radio_button_view.dart';
import '../widgets/sub_filter_screen.dart';
import 'filter_screen.dart';

class SortByScreen extends StatefulWidget {
  Function(int index) onOptionSelected;

  SortByScreen({super.key, required this.onOptionSelected});

  @override
  State<SortByScreen> createState() => _SortByScreenState();
}

class _SortByScreenState extends State<SortByScreen> {
  List<SubFilterCategory>? sortList;
  late SortBloc sortBloc;
  @override
  void initState() {
     sortBloc = BlocProvider.of<SortBloc>(context);
    sortBloc.add(FetchSortDataEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        const SizedBox(
            height: Constants.kPadding26,
            child: Expanded(
                child: Center(
                    child: SizedBox(
                        height: 3,
                        width: 80,
                        child: DecoratedBox(
                          decoration: BoxDecoration(color: AppColors.primaryBackgroundGrey),
                        ))))

        ),
        SizedBox(
          height: Constants.kPadding48,
          child: Row(
            children: [
              Expanded(
                  child: Center(
                      child: Text(
                        getTranslated(context, "sort_by"),
                        style: AppFonts.georamaSemiBold16,
                      ))),
              IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.close,
                    color: AppColors.primaryBlack,
                  ))
            ],
          ),
        ),
        const SizedBox(
          height: Constants.kSize1_2,
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Colors.grey),
          ),
        ),
        BlocBuilder(
            bloc: sortBloc,
            builder: (context, state) {
              if (state is FetchedSortDataState) {
                sortList = state.sortData;
                return Expanded(
                  child: SubFilterWidget(
                    SubFilterTypeEnum.radioSingleSelectView,
                    sortList,
                    // widget.listOfFilterDataistOfFilterData?[_currentSelectedMainIndex].priceObj,
                    // (List<SubFilterCategory> updatedData) {
                    //   //onFilterModified
                    //   //on Each selection and changes in filter the data gets updated in the modifiedFilterData.
                    //  // widget.listOfFilterData?[_currentSelectedMainIndex]?.subCategories = updatedData;
                    // },
                  ),
                );
              } else {
                return const Expanded(
                    child: Align(
                        alignment: FractionalOffset.center,
                        child: CircularProgressIndicator(
                          color: AppColors.secondaryBlue,
                        )));
              }
            }),
        FilterBottomView(applyFilters: () {Navigator.pop(context,sortList);}, clearAll: () {Navigator.pop(context,null);},
          strApply: getTranslated(context, "apply") , strClearAll: getTranslated(context, "clear_all"),)

      ],
    ));
  }
}
